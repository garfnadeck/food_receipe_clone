//
//  HomeView.swift
//  food_receipe_clone
//
//  Created by Thiago Serrão Braule Pinto on 9/23/25.
//

import SwiftUI
import Kingfisher

struct HomeView: View {
    @State var weekOf: String = scheduleData.first!.name
    var recipesDatas:[RecipesResponse] = recipesData
    var body: some View {
        NavigationStack{
            ZStack(alignment: .bottom){
                // Content, header
                ZStack(alignment: .top){
                    // scrollable content
                
                    ScrollView{
                        LazyVStack{
                            ForEach(recipesDatas){ recipe in
                                NavigationLink(destination: DetailView(recipe:recipe)){
                                    RecipeRowView(recipe:recipe)
                                }
                            }
                        }
                        .padding(.top,125)
                    }
                    //header
                    HeaderView(weekOf: $weekOf)
                }
                // floating button
                Button{
                    
                }label:{
                    Text("GET STARTED")
                        .font(.headline)
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(Color.primaryColor)
                        .foregroundStyle(.white)
                        .clipShape(Capsule())
                    
                }
                .padding(.horizontal)
                    }
        }
    }
}

#Preview {
    HomeView()
}

struct HeaderView: View{
    @Binding var weekOf:String
    var scheduleDatas:[ScheduleResponse] = scheduleData
    var body: some View {
        VStack(spacing: 12){
            //divider, list schedules, title schedule
            Divider()
            HStack{
                ForEach(scheduleDatas){schedule in
                    Button{
                        weekOf = schedule.name
                    }label: {
                        HStack{
                            Spacer()
                            VStack(spacing: -4){
                                Text("Week of")
                                    .font(.caption)
                                Text(schedule.name)
                                    .font(.footnote)
                                    .fontWeight(.semibold)
                            }
                            .foregroundStyle(Color.primary)
                            Spacer()
                        }
                    }
                    }
            }
            //title
            HStack(spacing:4){
                Text("WEEK OF")
                    .foregroundStyle(Color.secondary)
                Text(weekOf)
                    .foregroundStyle(Color.primaryColor)
            }
            .font(.footnote)
            .fontWeight(.semibold)
            .frame(maxWidth:.infinity, alignment: .leading)
            .padding(.horizontal)
            
        }
        .frame(maxWidth:.infinity)
        .frame(height: 110)
        .background(.white) //white
        .shadow(radius: 0.8)
    }
}

struct RecipeRowView: View {
    var recipe: RecipesResponse
    var body: some View {
        ZStack(alignment: .bottomLeading){
            //image, black overlaym content info
            KFImage(URL(string:recipe.images))
                .resizable()
                .scaledToFill()
                .frame(maxWidth: UIScreen.main.bounds.width,maxHeight: 360)
                .clipped()
            //Black overlay
            Color.black.opacity(0.2)
            // Content info
            VStack(alignment: .leading,spacing: 0){
                Text(recipe.name)
                    .font(.title3)
                Text(recipe.shortTitle)
                    .font(.subheadline)
            }
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            
  
        }
        .frame(maxWidth: .infinity)
        .frame(height: 360)
    }
}
