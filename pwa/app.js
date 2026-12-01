(() => {
  const RECIPES = window.BABY_FOOD_RECIPES || [];
  const ALLERGENS = window.BABY_FOOD_ALLERGENS || [];
  const CATEGORIES = [
    { id: 'all', label: '✨ 全部推荐' },
    { id: 'puree', label: '🥄 泥糊果蔬' },
    { id: 'staple', label: '🥣 粥饭面条' },
    { id: 'fingerFood', label: '🖐 手指蒸糕' },
    { id: 'ironProtein', label: '🥩 补铁肉蛋' },
  ];
  const SYMPTOMS = ['口周发红', '湿疹/红疹', '荨麻疹风团', '腹泻/便稀', '呕吐反胃', '哭闹拒食'];

  const STORAGE_KEYS = {
    profile: 'bf_pwa_profile_v1',
    day: 'bf_pwa_day_v1',
    passed: 'bf_pwa_passed_v1',
    picked: 'bf_pwa_picked_v1',
    favs: 'bf_pwa_favs_v1',
    a2hsDismissed: 'bf_pwa_a2hs_v1',
  };

  function todayStr() {
    const d = new Date();
    return `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-${String(d.getDate()).padStart(2, '0')}`;
  }

  function defaultBirthDate() {
    const d = new Date();
    d.setMonth(d.getMonth() - 8);
    return `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-${String(d.getDate()).padStart(2, '0')}`;
  }

  function loadJSON(key, fallback) {
    try {
      const raw = localStorage.getItem(key);
      return raw ? JSON.parse(raw) : fallback;
    } catch {
      return fallback;
    }
  }

  const state = {
    profile: loadJSON(STORAGE_KEYS.profile, {
      useBirthDate: false,
      birthDate: defaultBirthDate(),
      manualMonths: 8,
      presetAllergens: [],
      customAllergens: [],
      hasCompletedInitialSetup: false,
    }),
    selectedCategory: 'all',
    passedToday: [],
    pickedToday: [],
    favorites: loadJSON(STORAGE_KEYS.favs, []),
    swipeHistory: [],
    menuTab: 'today',
    videoTimer: null,
  };

  if (localStorage.getItem(STORAGE_KEYS.day) === todayStr()) {
    state.passedToday = loadJSON(STORAGE_KEYS.passed, []);
    state.pickedToday = loadJSON(STORAGE_KEYS.picked, []);
  } else {
    localStorage.setItem(STORAGE_KEYS.day, todayStr());
    localStorage.setItem(STORAGE_KEYS.passed, '[]');
    localStorage.setItem(STORAGE_KEYS.picked, '[]');
  }

  function saveProfile() {
    localStorage.setItem(STORAGE_KEYS.profile, JSON.stringify(state.profile));
  }

  function saveToday() {
    localStorage.setItem(STORAGE_KEYS.day, todayStr());
    localStorage.setItem(STORAGE_KEYS.passed, JSON.stringify(state.passedToday));
    localStorage.setItem(STORAGE_KEYS.picked, JSON.stringify(state.pickedToday));
  }

  function saveFavs() {
    localStorage.setItem(STORAGE_KEYS.favs, JSON.stringify(state.favorites));
  }

  function getCurrentMonths() {
    if (state.profile.useBirthDate && state.profile.birthDate) {
      const birth = new Date(state.profile.birthDate);
      const now = new Date();
      let months = (now.getFullYear() - birth.getFullYear()) * 12 + (now.getMonth() - birth.getMonth());
      if (now.getDate() < birth.getDate()) months -= 1;
      return Math.max(6, Math.min(36, months || 6));
    }
    return Math.max(6, Math.min(36, Number(state.profile.manualMonths) || 8));
  }

  function getFeedingStage(m) {
    if (m < 7) {
      return {
        title: '6月龄 · 泥糊初尝期',
        texture: '细腻顺滑泥糊状（勺舀不即滴落）',
        freq: '每日 1-2 次辅食 · 奶量 600-800ml',
        salt: '严禁加盐、糖及任何调味品，优先补充高铁米粉与红肉泥',
      };
    }
    if (m <= 8) {
      return {
        title: `${m}月龄 · 末状乳嚼期`,
        texture: '舌头可碾碎的细茸状、软烂碎末状',
        freq: '每日 2 次辅食 · 奶量 600-800ml',
        salt: '1岁内不加盐糖，每次引入1种新食材连续观察3天排敏',
      };
    }
    if (m <= 10) {
      return {
        title: `${m}月龄 · 碎末与手指食物期`,
        texture: '牙床可咀嚼的小颗粒、软糯条块手指食物',
        freq: '每日 2-3 次辅食 + 1次点心 · 奶量约 600ml',
        salt: '1岁内不加盐糖，鼓励手抓自主进食锻炼手眼协调',
      };
    }
    if (m <= 12) {
      return {
        title: `${m}月龄 · 小块膳食过渡期`,
        texture: '0.5-1cm 软烂小丁、小馄饨、软饭、小软饼',
        freq: '一日三餐辅食 + 点心 · 奶量 500-600ml',
        salt: '满1岁前坚持零盐零糖，利用番茄、虾皮、海苔天然提鲜',
      };
    }
    if (m <= 18) {
      return {
        title: `${m}月龄 · 幼儿自主进食期`,
        texture: '软烂家常小块、饭团、小丸子、焖面焖饭',
        freq: '一日三餐正餐 + 1-2次健康加餐 · 奶量 400-500ml',
        salt: '清淡少油，尽量保持原味或仅极微量低钠调味',
      };
    }
    return {
      title: `${m}月龄 · 丰富幼儿均衡餐`,
      texture: '多样化软熟块状食物，锻炼独立使用勺叉',
      freq: '规律三餐两点 · 每日奶制品 350-500ml',
      salt: '低盐低油无重口调料，食材种类每日力求达 12 种以上',
    };
  }

  function expandSynonyms(keyword) {
    const list = [keyword];
    if (keyword.includes('鸡蛋') || keyword === '蛋') list.push('蛋黄', '蛋清', '鸡蛋', '全蛋');
    if (keyword.includes('西红柿') || keyword.includes('番茄')) list.push('番茄', '西红柿');
    if (keyword.includes('虾')) list.push('虾仁', '鲜虾', '虾皮');
    if (keyword.includes('牛奶') || keyword.includes('奶')) list.push('牛奶', '奶酪', '黄油', '酸奶');
    if (keyword.includes('面') || keyword.includes('小麦')) list.push('面粉', '面条', '馄饨皮', '蝴蝶面');
    if (keyword.includes('猪')) list.push('猪肉', '猪里脊', '猪肝', '猪血');
    if (keyword.includes('鸡') && !keyword.includes('鸡蛋')) list.push('鸡胸肉', '鸡腿肉', '鸡肉', '鸡肝');
    return list;
  }

  function matchedAllergens(recipe) {
    const hits = [];
    const haystacks = [recipe.title, ...recipe.ingredients.map((i) => i.name)];
    for (const tagId of state.profile.presetAllergens) {
      const def = ALLERGENS.find((a) => a.id === tagId);
      if (!def) continue;
      if (recipe.allergenTags.includes(tagId) || def.keywords.some((kw) => haystacks.some((h) => h.includes(kw)))) {
        hits.push(def.shortName);
      }
    }
    for (const rec of state.profile.customAllergens) {
      const kw = (rec.foodName || '').trim();
      if (!kw) continue;
      const terms = expandSynonyms(kw);
      if (terms.some((t) => haystacks.some((h) => h.includes(t)))) {
        hits.push(kw);
      }
    }
    return [...new Set(hits)];
  }

  function getFilteredOutCount() {
    return RECIPES.filter((r) => matchedAllergens(r).length > 0).length;
  }

  function getSafeRecipesForAge() {
    const m = getCurrentMonths();
    const d = new Date();
    const seed = d.getFullYear() * 10000 + (d.getMonth() + 1) * 100 + d.getDate();

    const list = RECIPES.filter((r) => m >= r.minMonth && m <= r.maxMonth && matchedAllergens(r).length === 0);
    return list.sort((a, b) => {
      const score = (r) => {
        const recency = Math.max(0, 20 - Math.abs(m - r.minMonth) * 3);
        let hash = seed;
        for (let i = 0; i < r.id.length; i++) hash = (hash * 31 + r.id.charCodeAt(i)) % 997;
        return recency + (hash % 15);
      };
      return score(b) - score(a);
    });
  }

  function getDeckRecipes() {
    const excluded = new Set([...state.passedToday, ...state.pickedToday]);
    return getSafeRecipesForAge().filter((r) => {
      if (excluded.has(r.id)) return false;
      if (state.selectedCategory === 'all') return true;
      return r.category === state.selectedCategory;
    });
  }

  function idealMonthBadge(r) {
    return r.maxMonth >= 36 ? `${r.minMonth}月龄+` : `${r.minMonth}-${r.maxMonth}月龄`;
  }

  function shortLabel(str) {
    const idx = str.indexOf('（');
    return idx > 0 ? str.slice(0, idx) : str;
  }

  function esc(str) {
    return String(str || '').replace(/[&<>"']/g, (m) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[m]));
  }

  let toastTimer = null;
  function showToast(msg) {
    const el = document.getElementById('toast');
    el.textContent = `✓ ${msg}`;
    el.classList.remove('hidden');
    clearTimeout(toastTimer);
    toastTimer = setTimeout(() => el.classList.add('hidden'), 1800);
  }

  function passRecipe(recipe) {
    if (!state.passedToday.includes(recipe.id)) state.passedToday.push(recipe.id);
    state.swipeHistory.push({ id: recipe.id, liked: false });
    saveToday();
    renderAll();
  }

  function pickRecipe(recipe) {
    if (!state.pickedToday.includes(recipe.id)) state.pickedToday.push(recipe.id);
    state.passedToday = state.passedToday.filter((id) => id !== recipe.id);
    state.swipeHistory.push({ id: recipe.id, liked: true });
    saveToday();
    renderAll();
    showToast(`已加入今日辅食菜单：${recipe.title}`);
  }

  function undoSwipe() {
    const last = state.swipeHistory.pop();
    if (!last) return;
    if (last.liked) {
      state.pickedToday = state.pickedToday.filter((id) => id !== last.id);
    } else {
      state.passedToday = state.passedToday.filter((id) => id !== last.id);
    }
    saveToday();
    renderAll();
  }

  function sanitizePicked() {
    state.pickedToday = state.pickedToday.filter((id) => {
      const r = RECIPES.find((x) => x.id === id);
      return r && matchedAllergens(r).length === 0;
    });
    saveToday();
  }

  // ===== 渲染主界面 =====
  function renderHeader() {
    const months = getCurrentMonths();
    const totalAllergens = state.profile.presetAllergens.length + state.profile.customAllergens.length;
    const sub = document.getElementById('headerSubtitle');
    if (totalAllergens > 0) {
      sub.innerHTML = `<span class="age-hl">${months}个月宝宝</span> · <span class="safe-hl">已避开 ${totalAllergens} 种过敏食物</span>`;
    } else {
      sub.innerHTML = `<span class="age-hl">${months}个月宝宝</span> · 点此设置月龄与过敏源`;
    }

    const badge = document.getElementById('todayCountBadge');
    if (state.pickedToday.length > 0) {
      badge.textContent = String(state.pickedToday.length);
      badge.classList.remove('hidden');
    } else {
      badge.classList.add('hidden');
    }
  }

  function renderCategories() {
    const strip = document.getElementById('categoryStrip');
    strip.innerHTML = CATEGORIES.map(
      (c) => `<button type="button" class="cat-chip ${state.selectedCategory === c.id ? 'active' : ''}" data-cat="${c.id}">${c.label}</button>`
    ).join('');
    strip.querySelectorAll('.cat-chip').forEach((btn) => {
      btn.addEventListener('click', () => {
        state.selectedCategory = btn.dataset.cat;
        renderAll();
      });
    });
  }

  function renderDeck() {
    const stage = document.getElementById('deckStage');
    const deck = getDeckRecipes();
    const undoBtn = document.getElementById('undoBtn');
    const passBtn = document.getElementById('passBtn');
    const likeBtn = document.getElementById('likeBtn');

    undoBtn.disabled = state.swipeHistory.length === 0;
    passBtn.disabled = deck.length === 0;
    likeBtn.disabled = deck.length === 0;

    if (deck.length === 0) {
      const safeAll = getSafeRecipesForAge();
      stage.innerHTML = `
        <div class="empty-deck">
          <img src="./assets/empty_bowl.jpg" alt="温馨辅食碗" />
          <h3>${safeAll.length === 0 ? '当前筛选下暂无匹配菜谱' : '本轮适合宝宝的辅食已逛完啦'}</h3>
          <p>${safeAll.length === 0
            ? '您设置了较多过敏限制，可在设置中调整宝宝月龄或检查过敏食材记录。'
            : '您可以重新洗牌再挑一轮，或打开「今日已选」跟着详细步骤开始做辅食！'}</p>
          <div class="empty-actions">
            ${safeAll.length > 0 ? '<button type="button" class="primary-full-btn" id="reshuffleBtn" style="padding:0 20px;width:auto;">↻ 重新推荐一轮</button>' : ''}
            <button type="button" class="secondary-pill-btn" id="emptyAltBtn">${state.pickedToday.length > 0 ? `看今日已选 (${state.pickedToday.length})` : '设置月龄与过敏'}</button>
          </div>
        </div>`;

      const reshuffleBtn = document.getElementById('reshuffleBtn');
      if (reshuffleBtn) {
        reshuffleBtn.addEventListener('click', () => {
          if (state.selectedCategory === 'all') {
            state.passedToday = [];
          } else {
            const catIds = new Set(RECIPES.filter((r) => r.category === state.selectedCategory).map((r) => r.id));
            state.passedToday = state.passedToday.filter((id) => !catIds.has(id));
          }
          state.swipeHistory = [];
          saveToday();
          renderAll();
        });
      }
      document.getElementById('emptyAltBtn').addEventListener('click', () => {
        if (state.pickedToday.length > 0) openTodayMenu();
        else openSettings();
      });
      return;
    }

    const visible = deck.slice(0, 3);
    stage.innerHTML = '';

    for (let i = visible.length - 1; i >= 0; i--) {
      const r = visible[i];
      const card = document.createElement('article');
      card.className = `recipe-card ${i === 1 ? 'depth-1' : i === 2 ? 'depth-2' : ''}`;
      card.innerHTML = `
        <div class="card-photo-wrap">
          <img class="card-photo" src="${esc(r.image)}" alt="${esc(r.title)}" draggable="false" />
          <div class="card-photo-gradient"></div>
          <div class="card-top-badges">
            <span class="badge-glass">😊 适合 ${esc(idealMonthBadge(r))}</span>
            ${r.videoTutorial ? '<span class="badge-video">▶ 含视频教程</span>' : ''}
          </div>
          <div class="swipe-stamp like">♥ 今天吃这个</div>
          <div class="swipe-stamp pass">✕ 换下一个</div>
        </div>
        <div class="card-body">
          <div class="card-title-row">
            <h2 class="card-title">${esc(r.title)}</h2>
            <span class="card-cat-pill">${esc(r.categoryLabel)}</span>
          </div>
          <p class="card-subtitle">${esc(r.subtitle)}</p>
          <div class="card-meta-row">
            <span class="meta-pill">⏱ ${r.prepMinutes}分钟</span>
            <span class="meta-pill">${esc(shortLabel(r.textureDescription))}</span>
            ${r.nutritionHighlights[0] ? `<span class="meta-pill green">✨ ${esc(r.nutritionHighlights[0])}</span>` : ''}
          </div>
          <div class="card-footer">
            <span class="safe-hint">🛡 已通过宝宝过敏源筛查</span>
            <span class="detail-hint">点卡片看详细做法 ›</span>
          </div>
        </div>`;

      if (i === 0) attachSwipeHandlers(card, r);
      stage.appendChild(card);
    }
  }

  function attachSwipeHandlers(card, recipe) {
    let startX = 0;
    let startY = 0;
    let dx = 0;
    let dy = 0;
    let dragging = false;
    let moved = false;

    const likeStamp = card.querySelector('.swipe-stamp.like');
    const passStamp = card.querySelector('.swipe-stamp.pass');

    card.addEventListener('pointerdown', (e) => {
      dragging = true;
      moved = false;
      startX = e.clientX;
      startY = e.clientY;
      dx = 0;
      dy = 0;
      card.classList.add('dragging');
      card.setPointerCapture(e.pointerId);
    });

    card.addEventListener('pointermove', (e) => {
      if (!dragging) return;
      dx = e.clientX - startX;
      dy = e.clientY - startY;
      if (Math.abs(dx) > 6 || Math.abs(dy) > 6) moved = true;
      const rot = dx / 22;
      card.style.transform = `translate3d(${dx}px, ${dy * 0.22}px, 0) rotate(${rot}deg)`;
      const ratio = dx / 95;
      likeStamp.style.opacity = ratio > 0.15 ? Math.min(1, ratio) : 0;
      passStamp.style.opacity = ratio < -0.15 ? Math.min(1, -ratio) : 0;
    });

    const finishDrag = () => {
      if (!dragging) return;
      dragging = false;
      card.classList.remove('dragging');
      if (!moved) {
        card.style.transform = '';
        openDetail(recipe, true);
        return;
      }
      if (dx < -95) {
        flyOut(card, false, () => passRecipe(recipe));
      } else if (dx > 95) {
        flyOut(card, true, () => pickRecipe(recipe));
      } else {
        card.style.transform = '';
        likeStamp.style.opacity = 0;
        passStamp.style.opacity = 0;
      }
    };

    card.addEventListener('pointerup', finishDrag);
    card.addEventListener('pointercancel', finishDrag);
  }

  function flyOut(card, toRight, callback) {
    card.style.transition = 'transform 0.24s ease-in, opacity 0.22s ease';
    card.style.transform = `translate3d(${toRight ? 520 : -520}px, 24px, 0) rotate(${toRight ? 18 : -18}deg)`;
    card.style.opacity = '0';
    setTimeout(callback, 210);
  }

  function renderAll() {
    renderHeader();
    renderCategories();
    renderDeck();
  }

  // ===== 菜谱详情页 =====
  function stopVideoPlayer() {
    if (state.videoTimer) {
      clearInterval(state.videoTimer);
      state.videoTimer = null;
    }
  }

  function openDetail(recipe, fromDeck = false) {
    stopVideoPlayer();
    const modal = document.getElementById('detailModal');
    const container = document.getElementById('detailSheetContent');
    const isFav = state.favorites.includes(recipe.id);
    const isPicked = state.pickedToday.includes(recipe.id);
    const allergenNames = recipe.allergenTags
      .map((id) => ALLERGENS.find((a) => a.id === id)?.displayName)
      .filter(Boolean)
      .join('、');

    const totalSec = Math.max(12, (recipe.steps.length + 1) * 4);
    let elapsed = 0;
    let playing = false;

    container.innerHTML = `
      <div class="sheet-scroll" id="detailScroll">
        <div class="detail-hero">
          <img src="${esc(recipe.image)}" alt="${esc(recipe.title)}" />
          <div class="hero-overlay-bar">
            <button type="button" class="hero-btn round" id="closeDetailBtn" aria-label="关闭">✕</button>
            <button type="button" class="hero-btn" id="favDetailBtn">${isFav ? '★ 已收藏' : '☆ 收藏菜谱'}</button>
          </div>
        </div>

        <div class="tag-flow" style="margin-bottom:8px;">
          <span class="badge-video" style="background:var(--coral);">适合 ${esc(idealMonthBadge(recipe))}</span>
          <span class="card-cat-pill">${esc(recipe.categoryLabel)}</span>
        </div>

        <h1 style="margin:0 0 6px;font-size:24px;font-weight:900;">${esc(recipe.title)}</h1>
        <p style="margin:0 0 8px;font-size:14.5px;color:var(--ink-2);line-height:1.45;">${esc(recipe.subtitle)}</p>

        <div class="metrics-grid">
          <div class="metric-box"><div class="lbl">⏱ 制作耗时</div><div class="val">约 ${recipe.prepMinutes} 分钟</div></div>
          <div class="metric-box"><div class="lbl">👄 性状质地</div><div class="val">${esc(shortLabel(recipe.textureDescription))}</div></div>
          <div class="metric-box"><div class="lbl">☀ 推荐餐次</div><div class="val">${esc(shortLabel(recipe.mealTimeSuggestion))}</div></div>
        </div>

        <div class="tag-flow">
          ${recipe.nutritionHighlights.map((t) => `<span class="meta-pill green">✨ ${esc(t)}</span>`).join('')}
        </div>

        <div class="safe-box">
          <div class="head">🛡 已核对宝宝过敏记录 · 不含已标记致敏物</div>
          <div class="desc">${
            allergenNames
              ? `排敏提示：本道辅食含有「${esc(allergenNames)}」。若宝宝是第一次尝试该食材，建议上午少量喂食并连续观察 3 天。`
              : '低敏友好：本道辅食不含蛋、奶、小麦、鱼虾坚果等常见高敏食材，适合安心制作。'
          }</div>
        </div>

        ${recipe.videoTutorial ? `
          <div class="section-card">
            <div class="section-title-row">
              <h3 class="section-title">🎬 视频跟做教程</h3>
              <span class="card-cat-pill">${esc(recipe.videoTutorial.durationText)}</span>
            </div>
            <div class="video-stage">
              <div class="video-bg-blur" style="background-image:url('${esc(recipe.image)}')"></div>
              <div class="video-content">
                <div class="video-segments" id="videoSegs"></div>
                <div class="video-scene" id="videoScene"></div>
                <div class="video-controls">
                  <button type="button" class="video-play-btn" id="videoPlayBtn">▶</button>
                  <input type="range" class="video-slider" id="videoSlider" min="0" max="${totalSec}" step="0.2" value="0" />
                  <span class="video-time" id="videoTime">00:00/00:${String(totalSec).padStart(2, '0')}</span>
                </div>
              </div>
            </div>
            <div style="font-size:12.5px;color:var(--ink-2);">${esc(recipe.videoTutorial.summaryTitle)}</div>
            <div class="ext-video-links">
              <a class="ext-link-btn bili" target="_blank" rel="noopener noreferrer" href="https://m.bilibili.com/search?keyword=${encodeURIComponent(recipe.videoTutorial.bilibiliSearchKeyword)}">📺 哔哩哔哩看真人实拍</a>
              <a class="ext-link-btn xcf" target="_blank" rel="noopener noreferrer" href="https://m.xiachufang.com/search/?keyword=${encodeURIComponent(recipe.videoTutorial.xiachufangSearchKeyword)}">🍳 下厨房同款实拍</a>
            </div>
          </div>` : ''}

        <div class="section-card">
          <div class="section-title-row">
            <h3 class="section-title">⚖ 食材准备与精确克数</h3>
            <span style="font-size:12px;color:var(--ink-2);">轻触打钩备菜</span>
          </div>
          ${recipe.ingredients.map((ing, idx) => `
            <div class="ing-row" data-ing-idx="${idx}">
              <span class="ing-check">✓</span>
              <div class="ing-main">
                <div class="ing-top">
                  <span class="ing-name">${esc(ing.name)} ${ing.isMain ? '<span class="card-cat-pill" style="font-size:10px;padding:2px 6px;">主料</span>' : ''}</span>
                  <span class="ing-amt">${esc(ing.amount)}</span>
                </div>
                ${ing.prepNote ? `<div class="ing-note">${esc(ing.prepNote)}</div>` : ''}
              </div>
            </div>`).join('')}
        </div>

        <div style="margin-bottom:14px;">
          <div style="font-size:14.5px;font-weight:800;margin-bottom:8px;">🍳 所需厨具</div>
          <div class="tag-flow">
            ${recipe.toolsNeeded.map((t) => `<span class="meta-pill">${esc(t)}</span>`).join('')}
          </div>
        </div>

        <div style="margin-bottom:14px;">
          <div class="section-title-row">
            <h3 class="section-title">📋 详细制作步骤</h3>
            <span style="font-size:12px;color:var(--ink-2);">共 ${recipe.steps.length} 步 · 点按标记完成</span>
          </div>
          ${recipe.steps.map((st) => `
            <div class="step-card" data-step="${st.stepNumber}">
              <div class="step-head">
                <span class="step-num">${st.stepNumber}</span>
                <span class="step-title">${esc(st.title)}</span>
                ${st.durationMinutes ? `<span class="step-dur">约${st.durationMinutes}分钟</span>` : ''}
              </div>
              <p class="step-detail">${esc(st.detail)}</p>
              ${st.keyTip ? `<div class="step-tip">💡 ${esc(st.keyTip)}</div>` : ''}
            </div>`).join('')}
        </div>

        <div class="section-card">
          <div style="font-size:14px;font-weight:800;margin-bottom:5px;">📈 分月龄性状调整建议</div>
          <p style="margin:0 0 12px;font-size:13.5px;color:var(--ink-2);line-height:1.55;">${esc(recipe.ageAdaptationTip)}</p>
          <div style="border-top:1px solid var(--line);padding-top:12px;font-size:14px;font-weight:800;margin-bottom:5px;">🧊 保存方式与喂养安全</div>
          <p style="margin:0;font-size:13.5px;color:var(--ink-2);line-height:1.55;">${esc(recipe.storageAndSafetyTip)}</p>
          ${getCurrentMonths() < 12 ? `<div style="margin-top:12px;padding:10px 12px;border-radius:12px;background:var(--coral-soft);color:var(--coral);font-size:12.5px;font-weight:700;">您的宝宝当前 ${getCurrentMonths()} 个月（未满1周岁），制作时请全程不加盐、糖、酱油及味精。</div>` : ''}
        </div>
      </div>

      <div class="sheet-sticky-footer">
        ${fromDeck && !isPicked ? '<button type="button" class="secondary-pill-btn" id="detailPassBtn">✕ 换下一个</button>' : ''}
        <button type="button" class="primary-full-btn" id="detailPickBtn" style="${isPicked ? 'background:var(--green);' : ''}">
          ${isPicked ? '✓ 已在今日菜单（返回）' : '♥ 今天吃这个'}
        </button>
      </div>`;

    // Bind detail events
    const closeDetail = () => {
      stopVideoPlayer();
      modal.classList.add('hidden');
    };

    document.getElementById('closeDetailBtn').addEventListener('click', closeDetail);

    const favBtn = document.getElementById('favDetailBtn');
    favBtn.addEventListener('click', () => {
      if (state.favorites.includes(recipe.id)) {
        state.favorites = state.favorites.filter((id) => id !== recipe.id);
        favBtn.textContent = '☆ 收藏菜谱';
      } else {
        state.favorites.push(recipe.id);
        favBtn.textContent = '★ 已收藏';
      }
      saveFavs();
    });

    container.querySelectorAll('.ing-row').forEach((row) => {
      row.addEventListener('click', () => row.classList.toggle('checked'));
    });

    container.querySelectorAll('.step-card').forEach((card) => {
      card.addEventListener('click', () => card.classList.toggle('done'));
    });

    const detailPassBtn = document.getElementById('detailPassBtn');
    if (detailPassBtn) {
      detailPassBtn.addEventListener('click', () => {
        closeDetail();
        passRecipe(recipe);
      });
    }

    document.getElementById('detailPickBtn').addEventListener('click', () => {
      if (!isPicked) pickRecipe(recipe);
      closeDetail();
    });

    // Interactive video player
    if (recipe.videoTutorial) {
      const segsEl = document.getElementById('videoSegs');
      const sceneEl = document.getElementById('videoScene');
      const playBtn = document.getElementById('videoPlayBtn');
      const slider = document.getElementById('videoSlider');
      const timeEl = document.getElementById('videoTime');

      const totalScenes = recipe.steps.length + 1;

      const renderVideoFrame = () => {
        const sceneIdx = Math.min(totalScenes - 1, Math.floor((elapsed / totalSec) * totalScenes));
        segsEl.innerHTML = Array.from({ length: totalScenes }, (_, idx) =>
          `<div class="video-seg ${idx <= sceneIdx ? 'active' : ''}"></div>`
        ).join('');

        if (sceneIdx === 0) {
          const ings = recipe.ingredients.slice(0, 3).map((x) => `${x.name}${x.amount}`).join(' · ');
          sceneEl.innerHTML = `
            <img class="video-thumb" src="${esc(recipe.image)}" alt="" />
            <div class="video-text">
              <div style="font-size:11px;color:var(--coral-soft);font-weight:700;margin-bottom:3px;">适合 ${esc(idealMonthBadge(recipe))} · 约${recipe.prepMinutes}分钟</div>
              <h4>${esc(recipe.title)}</h4>
              <p>${esc(ings)}</p>
            </div>`;
        } else {
          const st = recipe.steps[sceneIdx - 1];
          sceneEl.innerHTML = `
            <img class="video-thumb" src="${esc(recipe.image)}" alt="" />
            <div class="video-text">
              <h4>第 ${st.stepNumber}/${recipe.steps.length} 步 · ${esc(st.title)}</h4>
              <p>${esc(st.detail.slice(0, 62))}${st.detail.length > 62 ? '…' : ''}</p>
              ${st.keyTip ? `<div class="v-tip">💡 ${esc(st.keyTip)}</div>` : ''}
            </div>`;
        }

        slider.value = String(elapsed);
        const s = Math.round(elapsed);
        timeEl.textContent = `00:${String(s).padStart(2, '0')}/00:${String(totalSec).padStart(2, '0')}`;
        playBtn.textContent = playing ? '❚❚' : (elapsed >= totalSec ? '↻' : '▶');
      };

      renderVideoFrame();

      playBtn.addEventListener('click', () => {
        if (elapsed >= totalSec) elapsed = 0;
        playing = !playing;
        if (playing) {
          stopVideoPlayer();
          state.videoTimer = setInterval(() => {
            elapsed += 0.2;
            if (elapsed >= totalSec) {
              elapsed = totalSec;
              playing = false;
              stopVideoPlayer();
            }
            renderVideoFrame();
          }, 200);
        } else {
          stopVideoPlayer();
        }
        renderVideoFrame();
      });

      slider.addEventListener('input', () => {
        elapsed = Number(slider.value);
        renderVideoFrame();
      });
    }

    modal.classList.remove('hidden');
  }

  // ===== 设置页（宝宝月龄与过敏记录） =====
  function openSettings() {
    const modal = document.getElementById('settingsModal');
    const container = document.getElementById('settingsSheetContent');
    let selectedSymptoms = new Set();

    const renderSettingsBody = () => {
      const months = getCurrentMonths();
      const stage = getFeedingStage(months);
      const safeCount = getSafeRecipesForAge().length;
      const blockedCount = getFilteredOutCount();
      const isFirst = !state.profile.hasCompletedInitialSetup;
      const ageSub = months >= 12
        ? (months % 12 === 0 ? `满 ${Math.floor(months / 12)} 周岁` : `${Math.floor(months / 12)} 岁 ${months % 12} 个月`)
        : '';

      container.innerHTML = `
        <div class="sheet-header">
          <div style="width:36px;"></div>
          <h2>${isFirst ? '初始化宝宝档案' : '月龄与过敏记录'}</h2>
          <button type="button" class="sheet-close-text" id="closeSettingsTop">完成</button>
        </div>

        <div class="sheet-scroll">
          ${isFirst ? `
            <div style="padding:14px;border-radius:16px;background:var(--coral-soft);margin-bottom:14px;font-size:13px;line-height:1.5;">
              <div style="font-weight:800;font-size:14.5px;margin-bottom:3px;">✨ 只需两步：设好月龄 + 勾选过敏食材</div>
              之后每次打开都会直接进入卡片页，精准推荐当天适合宝宝的安全辅食。
            </div>` : ''}

          <div class="section-card">
            <div class="section-title-row">
              <h3 class="section-title">📅 当前宝宝月龄</h3>
              <div class="seg-control">
                <button type="button" class="seg-btn ${!state.profile.useBirthDate ? 'active' : ''}" id="modeManualBtn">直接选</button>
                <button type="button" class="seg-btn ${state.profile.useBirthDate ? 'active' : ''}" id="modeBirthBtn">按生日算</button>
              </div>
            </div>

            ${state.profile.useBirthDate ? `
              <div style="margin:8px 0;">
                <label style="font-size:13px;color:var(--ink-2);display:block;margin-bottom:6px;">选择宝宝出生日期</label>
                <input type="date" class="text-input" id="birthDateInput" value="${esc(state.profile.birthDate)}" />
                <div style="font-size:13.5px;color:var(--ink-2);">自动折算当前月龄：<strong style="font-size:20px;color:var(--coral);">${months} 个月</strong></div>
              </div>
            ` : `
              <div class="month-stepper">
                <button type="button" class="step-round-btn" id="minusMonthBtn">−</button>
                <div class="month-big">
                  <div><span class="num">${months}</span><span class="unit">个月</span></div>
                  ${ageSub ? `<div style="font-size:12px;color:var(--ink-2);">${ageSub}</div>` : ''}
                </div>
                <button type="button" class="step-round-btn" id="plusMonthBtn">+</button>
              </div>
              <input type="range" class="month-slider" id="monthSlider" min="6" max="36" step="1" value="${months}" />
            `}

            <div class="stage-box">
              <div style="font-weight:800;color:var(--coral);margin-bottom:4px;">${esc(stage.title)}</div>
              <div>性状重点：${esc(stage.texture)}</div>
              <div style="color:var(--ink-2);">喂养参考：${esc(stage.freq)}</div>
              <div style="color:var(--green);font-weight:600;">调味原则：${esc(stage.salt)}</div>
            </div>
          </div>

          <div class="section-card">
            <div class="section-title-row">
              <h3 class="section-title">🛡 宝宝过敏食物记录</h3>
              ${blockedCount > 0 ? `<span style="font-size:11.5px;font-weight:800;color:var(--red);background:var(--red-soft);padding:4px 9px;border-radius:999px;">已屏蔽 ${blockedCount} 道含敏菜谱</span>` : ''}
            </div>
            <p style="margin:0;font-size:12.5px;color:var(--ink-2);line-height:1.45;">点选宝宝过敏或尚未排敏的食物，含相关食材的菜谱将从每日卡片推荐中严格过滤。</p>
            <div class="allergen-grid">
              ${ALLERGENS.map((a) => {
                const sel = state.profile.presetAllergens.includes(a.id);
                return `<button type="button" class="allergen-btn ${sel ? 'selected' : ''}" data-allergen="${a.id}">
                  <span>${a.emoji} ${esc(a.displayName)}</span>
                  <span>${sel ? '✕' : '○'}</span>
                </button>`;
              }).join('')}
            </div>
          </div>

          <div class="section-card">
            <h3 class="section-title" style="margin-bottom:6px;">📝 记录其他过敏食物与症状</h3>
            <p style="margin:0 0 10px;font-size:12.5px;color:var(--ink-2);line-height:1.45;">如对特定果蔬肉类（如草莓、胡萝卜、鸡肉等）有不良反应，可在此输入记录并自动屏蔽。</p>
            <input type="text" class="text-input" id="customFoodInput" placeholder="输入过敏食物名称（如：草莓、胡萝卜）" />
            <div style="font-size:12px;color:var(--ink-2);margin-bottom:6px;">记录当时出现的反应（可多选，选填）：</div>
            <div class="tag-flow" style="margin-bottom:10px;">
              ${SYMPTOMS.map((s) => `<button type="button" class="symptom-chip ${selectedSymptoms.has(s) ? 'active' : ''}" data-symptom="${s}">${s}</button>`).join('')}
            </div>
            <input type="text" class="text-input" id="customNoteInput" placeholder="补充备注（选填，如：吃两勺后嘴周起红点）" />
            <button type="button" class="primary-full-btn" id="addCustomBtn" style="background:var(--red);height:44px;font-size:14px;">＋ 添加记录并自动屏蔽该食材</button>

            ${state.profile.customAllergens.length > 0 ? `
              <div style="margin-top:14px;padding-top:12px;border-top:1px solid var(--line);">
                <div style="font-size:12.5px;font-weight:700;color:var(--ink-2);margin-bottom:6px;">已记录的自定义过敏档案</div>
                ${state.profile.customAllergens.map((rec, idx) => `
                  <div class="custom-record-item">
                    <div>
                      <div style="font-size:14.5px;font-weight:800;">${esc(rec.foodName)} <span style="font-size:11px;font-weight:500;color:var(--ink-2);">${esc(rec.date || '')}</span></div>
                      ${rec.symptoms && rec.symptoms.length ? `<div style="font-size:12px;color:var(--red);margin-top:2px;">反应：${esc(rec.symptoms.join('、'))}</div>` : ''}
                      ${rec.note ? `<div style="font-size:12px;color:var(--ink-2);margin-top:2px;">备注：${esc(rec.note)}</div>` : ''}
                    </div>
                    <button type="button" class="remove-btn" data-remove-custom="${idx}">已脱敏移除</button>
                  </div>`).join('')}
              </div>` : ''}
          </div>
        </div>

        <div class="sheet-sticky-footer">
          <button type="button" class="primary-full-btn" id="saveSettingsBottom">
            ${isFirst ? '保存设置，开始推荐今日辅食' : `保存并返回推荐卡片（当前匹配 ${safeCount} 道）`}
          </button>
        </div>`;

      const closeSettings = () => {
        state.profile.hasCompletedInitialSetup = true;
        saveProfile();
        modal.classList.add('hidden');
        renderAll();
      };

      document.getElementById('closeSettingsTop').addEventListener('click', closeSettings);
      document.getElementById('saveSettingsBottom').addEventListener('click', closeSettings);

      document.getElementById('modeManualBtn').addEventListener('click', () => {
        state.profile.useBirthDate = false;
        saveProfile();
        renderSettingsBody();
      });
      document.getElementById('modeBirthBtn').addEventListener('click', () => {
        state.profile.useBirthDate = true;
        saveProfile();
        renderSettingsBody();
      });

      const minusBtn = document.getElementById('minusMonthBtn');
      const plusBtn = document.getElementById('plusMonthBtn');
      const slider = document.getElementById('monthSlider');
      const birthInput = document.getElementById('birthDateInput');

      if (minusBtn) {
        minusBtn.addEventListener('click', () => {
          if (state.profile.manualMonths > 6) {
            state.profile.manualMonths -= 1;
            saveProfile();
            renderSettingsBody();
          }
        });
      }
      if (plusBtn) {
        plusBtn.addEventListener('click', () => {
          if (state.profile.manualMonths < 36) {
            state.profile.manualMonths += 1;
            saveProfile();
            renderSettingsBody();
          }
        });
      }
      if (slider) {
        slider.addEventListener('input', () => {
          state.profile.manualMonths = Number(slider.value);
          saveProfile();
          renderSettingsBody();
        });
      }
      if (birthInput) {
        birthInput.addEventListener('change', () => {
          state.profile.birthDate = birthInput.value;
          saveProfile();
          renderSettingsBody();
        });
      }

      container.querySelectorAll('.allergen-btn').forEach((btn) => {
        btn.addEventListener('click', () => {
          const id = btn.dataset.allergen;
          if (state.profile.presetAllergens.includes(id)) {
            state.profile.presetAllergens = state.profile.presetAllergens.filter((x) => x !== id);
          } else {
            state.profile.presetAllergens.push(id);
          }
          saveProfile();
          sanitizePicked();
          renderSettingsBody();
        });
      });

      container.querySelectorAll('.symptom-chip').forEach((chip) => {
        chip.addEventListener('click', () => {
          const s = chip.dataset.symptom;
          if (selectedSymptoms.has(s)) selectedSymptoms.delete(s);
          else selectedSymptoms.add(s);
          chip.classList.toggle('active');
        });
      });

      document.getElementById('addCustomBtn').addEventListener('click', () => {
        const foodInput = document.getElementById('customFoodInput');
        const noteInput = document.getElementById('customNoteInput');
        const foodName = foodInput.value.trim();
        if (!foodName) {
          foodInput.focus();
          return;
        }
        state.profile.customAllergens.unshift({
          foodName,
          symptoms: Array.from(selectedSymptoms),
          note: noteInput.value.trim(),
          date: todayStr().replace(/-/g, '.') + ' 记录',
        });
        selectedSymptoms.clear();
        saveProfile();
        sanitizePicked();
        renderSettingsBody();
      });

      container.querySelectorAll('[data-remove-custom]').forEach((btn) => {
        btn.addEventListener('click', () => {
          const idx = Number(btn.dataset.removeCustom);
          state.profile.customAllergens.splice(idx, 1);
          saveProfile();
          renderSettingsBody();
        });
      });
    };

    renderSettingsBody();
    modal.classList.remove('hidden');
  }

  // ===== 今日已选与收藏页 =====
  function openTodayMenu() {
    const modal = document.getElementById('menuModal');
    const container = document.getElementById('menuSheetContent');

    const renderMenuBody = () => {
      const pickedList = state.pickedToday.map((id) => RECIPES.find((r) => r.id === id)).filter(Boolean);
      const favList = RECIPES.filter((r) => state.favorites.includes(r.id) && matchedAllergens(r).length === 0);
      const list = state.menuTab === 'today' ? pickedList : favList;

      container.innerHTML = `
        <div class="sheet-header">
          <div style="width:36px;"></div>
          <h2>今日辅食与收藏</h2>
          <button type="button" class="sheet-close-text" id="closeMenuBtn">关闭</button>
        </div>
        <div style="padding:12px 18px 4px;display:flex;justify-content:center;">
          <div class="seg-control" style="width:100%;">
            <button type="button" class="seg-btn ${state.menuTab === 'today' ? 'active' : ''}" id="tabTodayBtn" style="flex:1;">今日菜单 (${pickedList.length})</button>
            <button type="button" class="seg-btn ${state.menuTab === 'fav' ? 'active' : ''}" id="tabFavBtn" style="flex:1;">收藏菜谱 (${favList.length})</button>
          </div>
        </div>
        <div class="sheet-scroll">
          ${list.length === 0 ? `
            <div style="text-align:center;padding:56px 20px;color:var(--ink-2);">
              <div style="font-size:40px;margin-bottom:10px;">${state.menuTab === 'today' ? '🍽' : '🔖'}</div>
              <div style="font-size:16px;font-weight:800;color:var(--ink);margin-bottom:6px;">${state.menuTab === 'today' ? '今天还没有选定辅食哦' : '暂未收藏辅食菜谱'}</div>
              <div style="font-size:13px;line-height:1.5;">${state.menuTab === 'today' ? '在首页看到心仪的卡片向右划或点「今天吃这个」，就会出现在这里方便做饭时随时查看。' : '在菜谱详情页右上角点击「收藏菜谱」，方便常做菜式快速查找。'}</div>
            </div>
          ` : list.map((r) => `
            <div class="menu-item" data-open-id="${r.id}">
              <img src="${esc(r.image)}" alt="${esc(r.title)}" />
              <div class="menu-info">
                <h4>${esc(r.title)} ${r.videoTutorial ? '🎬' : ''}</h4>
                <div class="meta">${esc(idealMonthBadge(r))} · 约${r.prepMinutes}分钟 · ${esc(r.categoryLabel)}</div>
                <div class="sub">${esc(r.subtitle)}</div>
              </div>
              ${state.menuTab === 'today'
                ? `<button type="button" class="remove-btn" data-del-today="${r.id}">移除</button>`
                : '<span style="color:var(--ink-2);font-weight:700;">›</span>'}
            </div>`).join('')}
        </div>`;

      document.getElementById('closeMenuBtn').addEventListener('click', () => modal.classList.add('hidden'));
      document.getElementById('tabTodayBtn').addEventListener('click', () => { state.menuTab = 'today'; renderMenuBody(); });
      document.getElementById('tabFavBtn').addEventListener('click', () => { state.menuTab = 'fav'; renderMenuBody(); });

      container.querySelectorAll('[data-del-today]').forEach((btn) => {
        btn.addEventListener('click', (e) => {
          e.stopPropagation();
          state.pickedToday = state.pickedToday.filter((id) => id !== btn.dataset.delToday);
          saveToday();
          renderMenuBody();
          renderAll();
        });
      });

      container.querySelectorAll('[data-open-id]').forEach((el) => {
        el.addEventListener('click', () => {
          const r = RECIPES.find((x) => x.id === el.dataset.openId);
          if (r) {
            modal.classList.add('hidden');
            openDetail(r, false);
          }
        });
      });
    };

    renderMenuBody();
    modal.classList.remove('hidden');
  }

  // ===== 顶栏与底栏事件绑定 =====
  document.getElementById('openSettingsFromHeader').addEventListener('click', openSettings);
  document.getElementById('openSettingsBtn').addEventListener('click', openSettings);
  document.getElementById('openTodayMenuBtn').addEventListener('click', openTodayMenu);

  document.getElementById('undoBtn').addEventListener('click', undoSwipe);
  document.getElementById('passBtn').addEventListener('click', () => {
    const top = getDeckRecipes()[0];
    const topCard = document.querySelector('#deckStage .recipe-card:last-child');
    if (!top) return;
    if (topCard) flyOut(topCard, false, () => passRecipe(top));
    else passRecipe(top);
  });
  document.getElementById('likeBtn').addEventListener('click', () => {
    const top = getDeckRecipes()[0];
    const topCard = document.querySelector('#deckStage .recipe-card:last-child');
    if (!top) return;
    if (topCard) flyOut(topCard, true, () => pickRecipe(top));
    else pickRecipe(top);
  });

  // 点击遮罩关闭抽屉
  ['detailModal', 'settingsModal', 'menuModal'].forEach((id) => {
    const m = document.getElementById(id);
    m.addEventListener('click', (e) => {
      if (e.target === m) {
        if (id === 'detailModal') stopVideoPlayer();
        if (id === 'settingsModal') {
          state.profile.hasCompletedInitialSetup = true;
          saveProfile();
          renderAll();
        }
        m.classList.add('hidden');
      }
    });
  });

  // iOS Safari 添加到主屏幕提示
  const isStandalone = window.matchMedia('(display-mode: standalone)').matches || window.navigator.standalone === true;
  if (!isStandalone && !localStorage.getItem(STORAGE_KEYS.a2hsDismissed)) {
    document.getElementById('a2hsBanner').classList.remove('hidden');
  }
  document.getElementById('closeA2hsBtn').addEventListener('click', () => {
    document.getElementById('a2hsBanner').classList.add('hidden');
    localStorage.setItem(STORAGE_KEYS.a2hsDismissed, '1');
  });

  // 注册离线缓存 Service Worker
  if ('serviceWorker' in navigator && (location.protocol === 'https:' || location.hostname === 'localhost' || location.hostname === '127.0.0.1')) {
    navigator.serviceWorker.register('./sw.js').catch(() => {});
  }

  // 初始化渲染
  renderAll();
  if (!state.profile.hasCompletedInitialSetup) {
    openSettings();
  }
})();
