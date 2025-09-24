//
//  Colors.swift
//  food_receipe_clone
//
//  Created by Thiago Serrão Braule Pinto on 9/23/25.
//
import SwiftUI

extension Color{
    init(hex:String, opacity: Double = 1.0){
        let hexSanitized = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var rgb: UInt64 = 0
        Scanner(string:hexSanitized).scanHexInt64(&rgb)
        
        let red = Double((rgb & 0xFF0000)>>16) / 255.0
        let green = Double((rgb & 0x00FF00)>>8) / 255.0
        let blue = Double(rgb & 0x0000FF) / 255.0

        self.init(.sRGB, red:red, green:green, blue:blue, opacity: opacity)
    }
    
    static let primaryColor = Color(hex: "#012684")
    static let secondaryColor = Color(hex: "#1BA6DD")
    static let favouriteColor = Color(hex: "#FF306F")
}
