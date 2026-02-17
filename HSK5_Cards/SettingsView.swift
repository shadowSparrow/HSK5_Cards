//
//  SettingsView.swift
//  HSK5_Cards
//
//  Created by mac on 17.02.2026.
//

import SwiftUI

struct SettingsView: View {
    @ObservedObject var service: HSK5Service
    @Environment(\.dismiss) var dismiss
    @State private var showingResetAlert = false
    
    var body: some View {
        NavigationView {
            Form {
                Section("Настройки отображения") {
                    Toggle("Показывать пиньинь", isOn: $service.showPinyin)
                }
                
                Section("Прогресс") {
                    HStack {
                        Text("Всего слов")
                        Spacer()
                        Text("\(service.totalWordsCount)/1300")
                            .foregroundColor(.secondary)
                    }
                    
                    HStack {
                        Text("В истории")
                        Spacer()
                        Text("\(service.history.count)")
                            .foregroundColor(.secondary)
                    }
                    
                    HStack {
                        Text("В избранном")
                        Spacer()
                        Text("\(service.favoriteWords.count)")
                            .foregroundColor(.secondary)
                    }
                }
                
                Section("Выбранные категории") {
                    ForEach(Array(service.selectedCategories), id: \.self) { category in
                        HStack {
                            Text(category.icon)
                            Text(category.rawValue)
                            Spacer()
                            Text("\(service.wordsCount(for: category))")
                                .foregroundColor(.secondary)
                        }
                    }
                }
                
                Section("Сброс") {
                    Button("Очистить историю") {
                        service.history = []
                    }
                    .foregroundColor(.red)
                    
                    Button("Очистить избранное") {
                        service.favoriteWords = []
                    }
                    .foregroundColor(.red)
                }
            }
            .navigationTitle("Настройки")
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
