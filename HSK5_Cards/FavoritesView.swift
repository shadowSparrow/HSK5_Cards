//
//  FavoritesView.swift
//  HSK5_Cards
//
//  Created by mac on 17.02.2026.
//

import SwiftUI

struct HSK5FavoritesView: View {
    @ObservedObject var service: HSK5Service
    @Environment(\.dismiss) var dismiss
    @State private var selectedWord: HSK5Word?
    @State private var showingWordDetail = false
    
    var body: some View {
        List {
            if service.favoriteWords.isEmpty {
                VStack(spacing: 20) {
                    Image(systemName: "heart.slash")
                        .font(.system(size: 60))
                        .foregroundColor(.gray)
                    
                    Text("Нет избранных слов")
                        .font(.headline)
                        .foregroundColor(.gray)
                    
                    Text("Добавляйте слова в избранное, чтобы они появлялись здесь")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
                .frame(maxWidth: .infinity, minHeight: 300)
                .listRowBackground(Color.clear)
            } else {
                ForEach(service.favoriteWords) { word in
                    FavoriteWordRow(word: word, service: service)
                        .contentShape(Rectangle())
                        .onTapGesture {
                            selectedWord = word
                            showingWordDetail = true
                        }
                }
                .onDelete { indexSet in
                    for index in indexSet {
                        service.removeFavorite(at: index)
                    }
                }
            }
        }
        .navigationTitle("Избранное (\(service.favoriteWords.count))")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Закрыть") {
                    dismiss()
                }
            }
        }
        .sheet(item: $selectedWord) { word in
            NavigationView {
                HSK5WordDetailView(word: word, service: service)
                    .toolbar {
                        ToolbarItem(placement: .navigationBarTrailing) {
                            Button("Закрыть") {
                                selectedWord = nil
                            }
                        }
                    }
            }
        }
    }
}

struct FavoriteWordRow: View {
    let word: HSK5Word
    let service: HSK5Service
    @State private var isSpeaking = false
    
    var body: some View {
        HStack(spacing: 15) {
            // Категория (иконка)
            Text(word.category.icon)
                .font(.title2)
                .frame(width: 40)
            
            // Иероглиф и пиньинь
            VStack(alignment: .leading, spacing: 4) {
                Text(word.hanzi)
                    .font(.title3)
                    .fontWeight(.medium)
                
                Text(word.pinyin)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            // Кнопка озвучивания
            Button(action: {
                isSpeaking = true
                SpeechService.shared.speak(word.hanzi)
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                    isSpeaking = false
                }
            }) {
                Image(systemName: isSpeaking ? "speaker.wave.2.fill" : "speaker.wave.2")
                    .foregroundColor(.blue)
                    .scaleEffect(isSpeaking ? 1.2 : 1.0)
            }
            .buttonStyle(PlainButtonStyle())
            
            // Перевод
            Text(word.translation)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .lineLimit(2)
                .frame(width: 100, alignment: .trailing)
            
            // Кнопка удаления из избранного
            Button(action: {
                withAnimation {
                    service.toggleFavorite(word)
                }
            }) {
                Image(systemName: "heart.fill")
                    .foregroundColor(.red)
            }
            .buttonStyle(PlainButtonStyle())
        }
        .padding(.vertical, 8)
    }
}

// Детальный просмотр слова
struct HSK5WordDetailView: View {
    let word: HSK5Word
    let service: HSK5Service
    @State private var showTranslation = true
    @State private var showExamples = true
    @State private var isSpeaking = false
    
    var body: some View {
        ScrollView {
            VStack(spacing: 25) {
                // Верхняя панель с категорией
                HStack {
                    HStack {
                        Text(word.category.icon)
                        Text(word.category.rawValue)
                            .font(.subheadline)
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(word.category.color.opacity(0.2))
                    .foregroundColor(word.category.color)
                    .cornerRadius(20)
                    
                    Spacer()
                    
                    // Частота
                    HStack {
                        ForEach(1...10, id: \.self) { i in
                            Image(systemName: i <= word.frequency ? "star.fill" : "star")
                                .font(.caption2)
                                .foregroundColor(.yellow)
                        }
                    }
                }
                .padding(.horizontal)
                
                // Основной иероглиф
                VStack(spacing: 15) {
                    Text(word.hanzi)
                        .font(.system(size: 80, weight: .bold))
                        .foregroundColor(word.category.color)
                        .onTapGesture {
                            isSpeaking = true
                            SpeechService.shared.speak(word.hanzi)
                            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                                isSpeaking = false
                            }
                        }
                    
                    HStack {
                        Button(action: {
                            SpeechService.shared.speak(word.hanzi)
                        }) {
                            Label("Прослушать", systemImage: "speaker.wave.2")
                        }
                        .buttonStyle(.bordered)
                    }
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(
                    RoundedRectangle(cornerRadius: 20)
                        .fill(.regularMaterial)
                )
                .padding(.horizontal)
                
                // Информация
                VStack(spacing: 20) {
                    // Пиньинь
                    HStack {
                        Text("Пиньинь:")
                            .font(.headline)
                            .foregroundColor(.secondary)
                        Spacer()
                        Text(word.pinyin)
                            .font(.title3)
                    }
                    
                    Divider()
                    
                    // Перевод
                    HStack {
                        Text("Перевод:")
                            .font(.headline)
                            .foregroundColor(.secondary)
                        Spacer()
                        Text(word.translation)
                            .font(.title3)
                            .fontWeight(.medium)
                    }
                    
                    if let synonyms = word.synonyms {
                        Divider()
                        HStack {
                            Text("Синонимы:")
                                .font(.headline)
                                .foregroundColor(.secondary)
                            Spacer()
                            Text(synonyms.joined(separator: ", "))
                                .font(.body)
                                .foregroundColor(.green)
                        }
                    }
                    
                    if let antonyms = word.antonyms {
                        Divider()
                        HStack {
                            Text("Антонимы:")
                                .font(.headline)
                                .foregroundColor(.secondary)
                            Spacer()
                            Text(antonyms.joined(separator: ", "))
                                .font(.body)
                                .foregroundColor(.red)
                        }
                    }
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 20)
                        .fill(.regularMaterial)
                )
                .padding(.horizontal)
                
                // Примеры
                if !word.examples.isEmpty {
                    VStack(alignment: .leading, spacing: 15) {
                        Text("Примеры:")
                            .font(.headline)
                            .padding(.leading)
                        
                        ForEach(word.examples, id: \.self) { example in
                            HStack {
                                Text("•")
                                    .foregroundColor(word.category.color)
                                    .font(.title2)
                                
                                Text(example)
                                    .font(.body)
                                
                                Spacer()
                                
                                Button(action: {
                                    SpeechService.shared.speak(example)
                                }) {
                                    Image(systemName: "speaker.wave.2")
                                        .foregroundColor(.blue)
                                }
                            }
                            .padding()
                            .background(
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(word.category.color.opacity(0.1))
                            )
                            .padding(.horizontal)
                        }
                    }
                }
                
                // Кнопка удалить из избранного
                Button(action: {
                    service.toggleFavorite(word)
                }) {
                    HStack {
                        Image(systemName: "heart.slash")
                        Text("Удалить из избранного")
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.red.opacity(0.1))
                    .foregroundColor(.red)
                    .cornerRadius(15)
                    .padding(.horizontal)
                }
            }
            .padding(.vertical)
        }
    }
}

// Добавим метод removeFavorite в HSK5Service
extension HSK5Service {
    func removeFavorite(at index: Int) {
        if index < favoriteWords.count {
            favoriteWords.remove(at: index)
            saveFavorites()
        }
    }
}
