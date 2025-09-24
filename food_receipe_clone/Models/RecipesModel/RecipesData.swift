//
//  RecipesData.swift
//  food_receipe_clone
//
//  Created by Thiago Serrão Braule Pinto on 9/23/25.
//

import Foundation

import Foundation

let recipesData: [RecipesResponse] = [
    RecipesResponse(
        name: "Seared Salmon & Pesto Vegetables",
        shortTitle: "Pesto Veggies with Salmon",
        images: "https://media.blueapron.com/culinary/recipe/46150/square_image/76a173218592c9283fdf326c478522e1.jpg?format=pjpg&quality=80&width=1300", // now a single string
        badge: "NUTRITIONIST'S PICK",
        duration: "25 MIN",
        capacity: "2 Servings",
        description: "Seared salmon with zucchini, tomatoes, and a fragrant basil pesto.",
        calories: "620 Cal",
        ingredients: IngredientsResponse(
            imagesUrls: [
               "https://www.sidechef.com/ingredient/049bf564-7465-4973-bd93-13c47e3fe416.jpeg?d=60x60", "https://www.sidechef.com/ingredient/f9b6dc89-d546-4a95-857c-ad09b41a9bc4.jpg?d=60x60", "https://www.sidechef.com/ingredient/aef8fc67-1fe4-497f-914f-04a7004c10c9.jpeg?d=60x60",
                "https://www.sidechef.com/ingredient/1d5f5a2e-f640-4e59-a763-d9a2af165620.jpeg?d=60x60",
                "https://www.sidechef.com/ingredient/702f7daf-abfb-4673-9b44-49553d20e8d9.jpeg?d=60x60", "https://www.sidechef.com/ingredient/0285a895-d4b7-446b-b42c-3bdd00ab9ff3.jpeg?d=60x60"
            ],
            keyValue: [
                "6 oz": "Salmon Fillets",
                "2 tbsp": "Basil Pesto",
                "1": "Zucchini",
                "1/2 cup": "Cherry Tomatoes",
                "2 cloves": "Garlic",
                "1 tsp": "Salt"
            ]
        )
    ),
    RecipesResponse(
        name: "Creamy Chicken & Mushroom Risotto",
        shortTitle: "Chicken Mushroom Risotto",
        images: "https://media.blueapron.com/culinary/recipe/46646/square_image/2b02a59c34c6a372994903109167ef8f.jpg?format=pjpg&quality=80&width=1300",
        badge: "CHEF'S FAVORITE",
        duration: "35 MIN",
        capacity: "2 Servings",
        description: "Creamy risotto with sautéed chicken, mushrooms, and parmesan.",
        calories: "690 Cal",
        ingredients: IngredientsResponse(
            imagesUrls: [
                "https://www.sidechef.com/ingredient/57f0bd05-23b1-44d2-8364-37e719476b31.jpeg?d=60x60",
                "https://www.sidechef.com/ingredient/ab68c154-0f62-467d-8b7a-0615077b0e7b.jpg?d=60x60",
                "https://www.sidechef.com/ingredient/55e0aa42-1ee0-4cbe-8231-e9994d7aa5d8.jpeg?d=60x60",
                "https://www.sidechef.com/ingredient/34083f18-8ce9-4b2d-8687-67ff88aa4d5d.jpg?d=60x60",
                "https://www.sidechef.com/ingredient/f85bccb1-93ec-4e88-8ab7-0d0de86f48ed.jpg?d=60x60",
                "https://www.sidechef.com/ingredient/5c49b970-7b44-4ff6-8125-ec534ac4caa6.jpg?d=60x60",
                "https://www.sidechef.com/ingredient/5f7a83c4-15b6-4a68-aa9d-73565caf5685.jpg?d=60x60",
                "https://www.sidechef.com/ingredient/4acf584e-f4a6-417b-9a3c-66931f811a8c.jpg?d=60x60",
                "https://www.sidechef.com/ingredient/702f7daf-abfb-4673-9b44-49553d20e8d9.jpeg?d=60x60"
            ],
            keyValue: [
                "10 oz": "Boneless Chicken Breast Pieces",
                "3/4 cup": "Arborio Rice",
                "1/2 cup": "Mushrooms",
                "1/4 cup": "Parmesan",
                "1/2": "Onion",
                "2 cloves": "Garlic",
                "1 cup": "Chicken Broth",
                "1 tbsp": "Butter",
                "1 tsp": "Salt"
            ]
        )
    ),
    RecipesResponse(
        name: "Spicy Shrimp Tacos with Slaw",
        shortTitle: "Shrimp Tacos",
        images: "https://media.blueapron.com/culinary/recipe/47148/wide_image/b83bed4278b1ba285c1dce7b404c408e.jpg?quality=80&width=744",
        badge: "QUICK & EASY",
        duration: "20 MIN",
        capacity: "2 Servings",
        description: "Spicy shrimp tacos served with crunchy slaw and tangy lime crema.",
        calories: "480 Cal",
        ingredients: IngredientsResponse(
            imagesUrls: [
                "https://www.sidechef.com/ingredient/31fc7ad5-c15b-4bbb-a556-c6fca1263ba4.jpeg?d=60x60",
                "https://www.sidechef.com/ingredient/df2bd4d3-86c1-400e-a88d-21f50fc15512.jpg?d=60x60",
                "https://www.sidechef.com/ingredient/ff3702d7-3e3a-4e3f-8002-161527dd8d8a.jpeg?d=60x60",
                "https://www.sidechef.com/ingredient/4acf584e-f4a6-417b-9a3c-66931f811a8c.jpg?d=60x60",
                "https://www.sidechef.com/ingredient/461717bf-2055-443b-8ef8-bb081d54ecf8.jpg?d=60x60",
                "https://www.sidechef.com/ingredient/0b5fa138-4543-4fb5-96c1-24d16a8d8862.jpg?d=60x60"
            ],
            keyValue: [
                "200g": "Shrimp",
                "4": "Tortillas",
                "1 cup": "Cabbage Slaw",
                "2 tbsp": "Lime Crema",
                "1/2 cup": "Shredded Cabbage",
                "1.5": "Jalapeno (sliced)",
                "3 tbsp": "Chopped Cilantro",
                "1.7": "Lime (sliced)",
                "1": "Avocado (sliced)"
            ]
        )
    ),
    RecipesResponse(
        name: "Beef & Broccoli Stir Fry",
        shortTitle: "Beef Broccoli",
        images: "https://media.blueapron.com/culinary/recipe/46366/wide_image/b381ddd70f9aae1e79eb0f3ccb3b66b0.jpg?quality=80&width=744",
        badge: "LOW CALORIE",
        duration: "30 MIN",
        capacity: "2 Servings",
        description: "Savory beef and fresh broccoli stir fry with soy garlic sauce.",
        calories: "540 Cal",
        ingredients: IngredientsResponse(
            imagesUrls: [
                "https://www.sidechef.com/ingredient/abdf5c06-e7f9-4b1a-8492-22bf30d6c0b1.jpeg?d=60x60",
                "https://www.sidechef.com/ingredient/0ad2bc9f-87f8-4585-a2de-579d0248d034.jpg?d=60x60",
                "https://www.sidechef.com/ingredient/a71397b3-6bf2-477a-8e66-caa721e3171b.jpeg?d=60x60",
                "https://www.sidechef.com/ingredient/793fc407-b5db-479e-af6a-0034e6a90e75.jpeg?d=60x60",
                "https://www.sidechef.com/ingredient/6add75ac-14d1-4dc8-9bd0-6c5a891014a2.jpg?d=60x60",
                "https://www.sidechef.com/ingredient/ea555ff2-6b87-4bf5-a234-5b2fd0216c18.jpg?d=60x60",
                "https://www.sidechef.com/ingredient/27e318cb-6ac7-45d0-b024-7d4d6299bd8a.jpg?d=60x60",
                "https://www.sidechef.com/ingredient/0113fcf5-e0e1-474f-8762-79f98609f461.jpeg?d=60x60",
                "https://www.sidechef.com/ingredient/dfb81c38-b3fe-4edd-a1f7-9080ca8ab248.jpeg?d=60x60"
            ],
            keyValue: [
                "200g": "Beef Strips",
                "1 cup": "Broccoli",
                "3 tbsp": "Soy Sauce",
                "2 cloves": "Garlic",
                "2 tbsp": "Ginger (grated)",
                "1 tbsp": "Sesame Oil",
                "1 tsp": "Cornstarch",
                "1/3 tsp": "Sugar",
                "1/2 tsp": "Pepper"
            ]
        )
    ),
    RecipesResponse(
        name: "Vegetarian Pesto Pasta",
        shortTitle: "Pesto Pasta",
        images: "https://media.blueapron.com/culinary/recipe/46229/wide_image/e835316e8cf9ea76f097d8d1e59e62b6.jpg?quality=80&width=744",
        badge: "VEGETARIAN FRIENDLY",
        duration: "20 MIN",
        capacity: "2 Servings",
        description: "Fresh pasta tossed with zucchini, tomatoes, and basil pesto.",
        calories: "480 Cal",
        ingredients: IngredientsResponse(
            imagesUrls: [
                "https://www.sidechef.com/ingredient/6add75ac-14d1-4dc8-9bd0-6c5a891014a2.jpg?d=60x60",
                "https://www.sidechef.com/ingredient/0113fcf5-e0e1-474f-8762-79f98609f461.jpeg?d=60x60",
                "https://www.sidechef.com/ingredient/feaa8503-a30f-462b-b3c5-8606b9acdd43.jpg?d=60x60",
                "https://www.sidechef.com/ingredient/04d4335b-e402-46fa-a569-0930a6af5bf2.jpg?d=60x60",
                "https://www.sidechef.com/ingredient/5b9428b4-130c-42d2-b8c5-e4a1c594185f.jpg?d=60x60",
                "https://www.sidechef.com/ingredient/57b893f4-de5c-4b08-a511-295a59129dc1.jpg?d=60x60",
                "https://www.sidechef.com/ingredient/b1dadbc6-838e-4076-abc3-bc67f74a5528.jpeg?d=60x60",
                "https://www.sidechef.com/ingredient/e4edfed0-7126-4842-b24e-7f879b771c1e.jpeg?d=60x60",
                "https://www.sidechef.com/ingredient/ad2c3667-fa24-4524-937f-908f3ae1ef5c.jpg?d=60x60"
            ],
            keyValue: [
                "150g": "Pasta",
                "3 tbsp": "Basil Pesto",
                "1/2": "Zucchini",
                "1/2 cup": "Cherry Tomatoes",
                "1/4 cup": "Parmesan",
                "2 cloves": "Garlic",
                "1 tbsp": "Olive Oil",
                "1 tsp": "Salt",
                "1/2 tsp": "Pepper"
            ]
        )
    ),
    RecipesResponse(
        name: "BBQ Chicken Flatbread",
        shortTitle: "BBQ Flatbread",
        images: "https://media.blueapron.com/culinary/recipe/45866/wide_image/77b06c09f3f7fe45f027422235b699d3.jpg?quality=80&width=744",
        badge: "FAMILY FAVORITE",
        duration: "25 MIN",
        capacity: "2 Servings",
        description: "Crispy flatbread topped with tangy BBQ chicken and melted cheese.",
        calories: "610 Cal",
        ingredients: IngredientsResponse(
            imagesUrls: [
                "https://www.sidechef.com/ingredient/55e0aa42-1ee0-4cbe-8231-e9994d7aa5d8.jpeg?d=60x60",
                "https://www.sidechef.com/ingredient/504efe6f-89f4-431d-acec-5a2c3f3a7fad.jpeg?d=60x60",
                "https://www.sidechef.com/ingredient/ffb1cc27-4ed2-40b3-a73b-76766c33935b.jpeg?d=60x60",
                "https://www.sidechef.com/ingredient/6add75ac-14d1-4dc8-9bd0-6c5a891014a2.jpg?d=60x60",
                "https://www.sidechef.com/ingredient/7af18d3d-18ef-4143-80ae-c056536e4b2a.jpeg?d=60x60",
                "https://www.sidechef.com/ingredient/1352d187-c750-427e-b1fc-bf476712d3a7.jpg?d=60x60",
                "https://www.sidechef.com/ingredient/b27cd963-e84c-4a6a-8b12-fe202424a95b.jpg?d=60x60",
                "https://www.sidechef.com/ingredient/86e01d50-4789-421e-a6c7-5890a0ecaf2a.jpeg?d=60x60",
                "https://www.sidechef.com/ingredient/5f7a83c4-15b6-4a68-aa9d-73565caf5685.jpg?d=60x60"
            ],
            keyValue: [
                "2": "Flatbread",
                "3 tbsp": "BBQ Sauce",
                "150g": "Shredded Chicken",
                "1/2 cup": "Mozzarella Cheese",
                "1/2": "Red Onion (sliced)",
                "1.3 tbsp": "Chopped Parsley",
                "1 tbsp": "Olive Oil",
                "1 tsp": "Salt",
                "1/2 tsp": "Pepper"
            ]
        )
    )
]
