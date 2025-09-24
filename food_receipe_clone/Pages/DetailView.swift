//
//  DetailView.swift
//  food_receipe_clone
//
//  Created by Thiago Serrão Braule Pinto on 9/23/25.
//

import SwiftUI
import Kingfisher

struct DetailView: View {
    var recipe: RecipesResponse
    //back button trigger
    @Environment(\.dismiss) var dismiss
    var body: some View {
        NavigationStack{
            ZStack(alignment: .bottomTrailing){
                // content
                ScrollView{
                    VStack(spacing: 20){
                        //image, badge
                        ImageBadgeView(recipe:recipe)
//                        content info
                        ContentInfoView(recipe:recipe)
//                        divider and description
                        DividerAndDescriptionView(recipe: recipe)
//                        nutrition and calories
                        NutritionAndCaloriesView(recipe:recipe)
//                        ingredient menu
                        IngredientsMenuView(recipe:recipe)
                        
                        
                    }
                    .padding(.bottom,60)
                }
                // floating bottom trailing button
                Button{
                    
                }label:{
                    HStack{
                        Text("START COOKING")
                            .font(.headline)
                        Image(systemName: "text.badge.checkmark")
                    }
                        .fontWeight(.semibold)
                        .frame(width: 220)
                        .frame(height: 50)
                        .background(Color.primaryColor)
                        .foregroundStyle(.white)
                        .clipShape(Capsule())
                    
                }
                .padding(.horizontal)
                
            }
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarBackButtonHidden(true)
            .toolbar{
                ToolbarItem(placement: .topBarLeading){
                    Button{
                        dismiss()
                    }label:{
                        Image(systemName: "xmark")
                            .font(.headline)
                            .foregroundStyle(Color.primaryColor)
                    }
                }
            }
        }
    }
}

#Preview {
    DetailView(recipe: recipesData[0])
}

struct ImageBadgeView:View {
    var recipe: RecipesResponse
    var body: some View {
        ZStack(alignment: .bottomLeading){
            // image, badge
            KFImage(URL(string:recipe.images))
                .resizable()
                .scaledToFill()
                .frame(maxWidth: UIScreen.main.bounds.width,maxHeight: 360)
                .clipped()
            
            Text(recipe.badge)
                .padding(.vertical,10)
                .padding(.horizontal,20)
                .font(.headline)
                .foregroundColor(.white)
                .background(Color.primaryColor)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.bottom, 16)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 360)
        
    }
}

struct ContentInfoView: View {
    var recipe: RecipesResponse
    var body: some View {
        VStack(spacing: 8){
            Text(recipe.name)
                .font(.title2)
                .fontWeight(.semibold)
                .foregroundStyle(Color.primaryColor)
                .frame(maxWidth: .infinity, alignment: .leading)
            Text(recipe.shortTitle)
                .font(.title3)
                .frame(maxWidth: .infinity, alignment: .leading)
            HStack{
                Image(systemName: "clock")
                    .font(.title3)
                    .foregroundStyle(Color.secondaryColor)
                Text(recipe.duration)
                    .font(.headline)
                    .fontWeight(.regular)
                
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            
      
            Text(recipe.capacity)
                .font(.headline)
                .fontWeight(.regular)
                .foregroundStyle(Color.black.opacity(0.6))
                .frame(maxWidth: .infinity, alignment: .leading)
            
            Divider()
                .padding(.vertical,10)
                .frame(height: 1)
                .background(Color.gray.opacity(0.5))
            
//            Save, share button
            HStack(spacing: 16){
                Button{
                    
                }label:{
                    ZStack{
                        Capsule()
                            .fill(Color.clear)
                            .frame(width: 110, height: 45)
                            .overlay(
                                Capsule()
                                    .stroke(.black.opacity(0.36))
                                    .background(Color.gray.opacity(0.3))
                            )
                        HStack{
                            Image(systemName: recipe.isFavorite ? "bookmark.fill": "bookmark")
                                .foregroundStyle(recipe.isFavorite ? Color.favouriteColor: Color.primaryColor)
                                .fontWeight(.semibold)
                            Text("Save")
                                .font(.headline)
                        }
                        .foregroundStyle(Color.primaryColor)
                        
                    }
                }
                Button{
                    
                }label:{
                    ZStack{
                        Capsule()
                            .fill(Color.clear)
                            .frame(width: 110, height: 45)
                            .overlay(
                                Capsule()
                                    .stroke(.black.opacity(0.36))
                                    .background(Color.gray.opacity(0.3))
                            )
                        HStack{
                            Text("Share")
                                .font(.headline)
                        }
                        .foregroundStyle(Color.primaryColor)
                        
                    }
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.horizontal)
    }
}

struct DividerAndDescriptionView:View {
    var recipe: RecipesResponse
    var body: some View {
        VStack{
            //divider
            Rectangle()
                .fill(Color.secondary.opacity(0.3))
                .frame(height: 14)
            //description
            Text("From the kitchen")
                .font(.title2)
                .fontWeight(.semibold)
                .frame(maxWidth: .infinity, alignment: .leading)
            Text(recipe.description)
                .font(.headline)
                .fontWeight(.regular)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.horizontal)
    }
}

struct NutritionAndCaloriesView:View {
    var recipe:RecipesResponse
    var body: some View {
        VStack(spacing: 12){
            //divider
            Rectangle()
                .fill(Color.secondary.opacity(0.2))
                .frame(height: 14)
            // nutrition
            HStack{
                Text("Nutrition")
                    .font(.headline)
                    .fontWeight(.semibold)
                Spacer()
                Text("PER SERVING")
                    .font(.headline)
                    .fontWeight(.regular)
                    .foregroundStyle(.black.opacity(0.5))
                
            }
            .padding(.horizontal)
            Divider()
            HStack{
                Text("Calories")
                    .font(.headline)
                    .fontWeight(.semibold)
                Spacer()
                Text(recipe.calories)
                    .font(.headline)
                    .fontWeight(.regular)
                    .foregroundStyle(.black.opacity(0.5))
            }
            .padding(.horizontal)
        }
    }
}

struct IngredientsMenuView:View {
    var recipe:RecipesResponse
    let columns = [
        GridItem(.flexible(), spacing: 10),
        GridItem(.flexible(), spacing: 10),
        GridItem(.flexible(), spacing: 10),
    ]
    var body: some View {
        //title
        Text("Ingredients")
            .font(.title2)
            .fontWeight(.semibold)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal)
        //image
        LazyVGrid(columns: columns){
            ForEach(recipe.ingredients.imagesUrls, id:\.self){
                index in KFImage(URL(string: index))
                    .resizable()
                    .scaledToFill()
                    .frame(width: 110, height: 110)
                    .clipShape(Circle())
            }
        }
        .padding(.horizontal)
        
        //content text
        VStack(alignment: .leading){
            ForEach(recipe.ingredients.keyValue.sorted(by: {$0.key <  $1.key}),
                    id:\.key){key, value in HStack(alignment: .top){
                Text(key)
                    .font(.subheadline)
                    .frame(width: 110, alignment: .leading)
                Text(value)
                    .font(.subheadline)
                    .fontWeight(.regular)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            }
                    .padding(.vertical)
                    .padding(.horizontal)
        }
    }
}

