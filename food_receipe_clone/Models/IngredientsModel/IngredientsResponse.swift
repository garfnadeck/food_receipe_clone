//
//  IngredientsResponse.swift
//  food_receipe_clone
//
//  Created by Thiago Serrão Braule Pinto on 9/23/25.
//

import Foundation

struct IngredientsResponse: Identifiable{
    var id = UUID()
    var imagesUrls: [String]
    var keyValure: [String: String]
}
