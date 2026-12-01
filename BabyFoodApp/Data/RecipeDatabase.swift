import Foundation

enum RecipeDatabase {
    static let allRecipes: [Recipe] =
        stage1To3Recipes +
        stage4To6Recipes +
        extra6To8mRecipes +
        extra8To10mRecipes +
        extra11To36mRecipes
}
