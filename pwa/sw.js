const CACHE_NAME = 'baby-food-pwa-v2';

const EXTRA_IMAGE_IDS = [31, 32, 33, 34, 55, 56, 57, 58, 63, 64, 65, 66];

const APP_SHELL = [
  './',
  './index.html',
  './styles.css',
  './app.js',
  './data/recipes.js',
  './manifest.webmanifest',
  './assets/apple-touch-icon.png',
  './assets/empty_bowl.jpg',
  ...Array.from({ length: 30 }, (_, i) => `./assets/r${String(i + 1).padStart(2, '0')}.jpg`),
  ...EXTRA_IMAGE_IDS.map((n) => `./assets/r${n}.jpg`)
];

self.addEventListener('install', (event) => {
  event.waitUntil(
    caches.open(CACHE_NAME).then((cache) => cache.addAll(APP_SHELL))
  );
  self.skipWaiting();
});

self.addEventListener('activate', (event) => {
  event.waitUntil(
    caches.keys().then((keys) =>
      Promise.all(
        keys.filter((k) => k !== CACHE_NAME).map((k) => caches.delete(k))
      )
    )
  );
  self.clients.claim();
});

self.addEventListener('fetch', (event) => {
  if (event.request.method !== 'GET') return;
  event.respondWith(
    caches.match(event.request).then((cached) => {
      if (cached) return cached;
      return fetch(event.request).then((resp) => {
        if (resp && resp.status === 200 && resp.type === 'basic') {
          const clone = resp.clone();
          caches.open(CACHE_NAME).then((cache) => cache.put(event.request, clone));
        }
        return resp;
      }).catch(() => caches.match('./index.html'));
    })
  );
});
