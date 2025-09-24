//
//  RecipesResponse.swift
//  food_receipe_clone
//
//  Created by Thiago Serrão Braule Pinto on 9/23/25.
//

import Foundation

struct RecipesResponse: Identifiable{
    var id = UUID()
    var name: String
    var shortTitle: String
    var images: String
    var badge: String
    var duration: String
    var capacity: String
    var isFavorite: Bool = false
    var description: String
    var calories: String
    var ingredients: IngredientsResponse
}
