/*
//  CathegoryFilterView.swift
//  HSK5_Cards
//
//  Created by mac on 17.02.2026.
//

import SwiftUI

struct CategoryFilterView: View {
    @ObservedObject var service: HSK5Service
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            List {
                ForEach(HSK5Word.Category.allCases, id: \.self) { category in
                    HStack {
                        Text(category.icon)
                        Text(category.rawValue)
                            .font(.headline)
                        
                        Spacer()
                        
                        Text("\(service.wordsCount(for: category))")
                            .foregroundColor(.secondary)
                        
                        Image(systemName: service.selectedCategories.contains(category) ?
                              "checkmark.circle.fill" : "circle")
                            .foregroundColor(service.selectedCategories.contains(category) ?
                                             category.color : .gray)
                    }
                    .contentShape(Rectangle())
                    .onTapGesture {
                        service.toggleCategory(category)
                    }
                }
            }
            .navigationTitle("Категории")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Готово") {
                        dismiss()
                    }
                }
            }
        }
    }
}

*/
