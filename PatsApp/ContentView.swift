//
//  ContentView.swift
//  PatsApp
//
//  Created by students on 28/01/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) var modelContext
    @Query private var pets: [Pet]
    
    let layout = [
        GridItem(.flexible(minimum: 120)),
        GridItem(.flexible(minimum: 120))
      ]
    
    var body: some View {
           NavigationStack{
               ScrollView{
                               LazyVGrid(columns: layout){
                                   GridRow{
                                       ForEach(pets){ pet in
                                           NavigationLink(destination: EmptyView()){
                                               VStack{
                                                   if let imageData = pet.photo {
                                                       if let image = UIImage(data: imageData) {
                                                           Image(uiImage: image)
                                                               .resizable()
                                                               .scaledToFit()
                                                               .clipShape(
                                                                   RoundedRectangle(
                                                                       cornerRadius: 8,
                                                                       style: .circular
                                                                   )
                                                               )
                                                       }
                                                   } else {
                                                       Image(systemName: "pawprint.circle")
                                                           .resizable()
                                                           .scaledToFit()
                                                           .padding(40)
                                                           .foregroundStyle(.quaternary)
                                                   }
                                                   
                                                   Spacer()
                                                   
                                                   Text(pet.name)
                                                       .font(.title.weight(.light))
                                                       .padding(.vertical)
                                                   
                                                   
                                                   Spacer()
                                               }
                                               
                                               .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity)
                                                                               .background(.ultraThinMaterial)
                                                                               .clipShape(RoundedRectangle(cornerRadius: 8, style: .circular))
                                           }
                                           .foregroundStyle(.primary)
                                       }
                                   }
                               }
                           }
               .navigationTitle(pets.isEmpty ? "" : "Paws")
               .overlay{
                   if pets.isEmpty {
                       CustomView(icon: "dog.circle", title: "No Pats", description:
                        "Add a new pet")
                   }
               }
           }
       }
}

#Preview("Sample Data") {
  ContentView()
    .modelContainer(Pet.preview)
}

#Preview {
    ContentView()
        .modelContainer(for: Pet.self, inMemory: true)
}
