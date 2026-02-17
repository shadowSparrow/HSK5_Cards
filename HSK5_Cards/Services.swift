//
//  Services.swift
//  HSK5_Cards
//
//  Created by mac on 17.02.2026.
//

import Foundation
import Combine

class HSK5Service: ObservableObject {
    
    @Published var currentWord: HSK5Word?
    @Published var favoriteWords: [HSK5Word] = []
    @Published var history: [HSK5Word] = []
    @Published var selectedCategories: Set<HSK5Word.Category> = Set(HSK5Word.Category.allCases)
    @Published var showPinyin = true
    @Published var wordCount: Int = 0
    
    
    
    
    private var allWords: [HSK5Word] = []
    private let userDefaults = UserDefaults.standard
    
    init() {
        loadWords()
        loadFavorites()
        loadHistory()
        loadSettings()
        getRandomWord()
        updateCount()
    }
    
    private func loadWords() {
        // Загружаем из JSON (позже)
        allWords = HSK5Word.samples
        
        // В будущем: загрузка из JSON
        // if let url = Bundle.main.url(forResource: "hsk5_words", withExtension: "json"),
        //    let data = try? Data(contentsOf: url),
        //    let words = try? JSONDecoder().decode([HSK5Word].self, from: data) {
        //     allWords = words
        // }
    }
    
    func getRandomWord() {
        // Фильтр по выбранным категориям
        let filteredWords = allWords.filter { selectedCategories.contains($0.category) }
        
        guard !filteredWords.isEmpty else {
            currentWord = nil
            return
        }
        
        let randomIndex = Int.random(in: 0..<filteredWords.count)
        let newWord = filteredWords[randomIndex]
        
        currentWord = newWord
        addToHistory(newWord)
    }
    
    func getWordByCategory(_ category: HSK5Word.Category) {
        let categoryWords = allWords.filter { $0.category == category }
        
        guard !categoryWords.isEmpty else { return }
        
        let randomIndex = Int.random(in: 0..<categoryWords.count)
        let newWord = categoryWords[randomIndex]
        
        currentWord = newWord
        addToHistory(newWord)
    }
    
    func toggleCategory(_ category: HSK5Word.Category) {
        if selectedCategories.contains(category) {
            selectedCategories.remove(category)
        } else {
            selectedCategories.insert(category)
        }
        saveSettings()
    }
    
    func toggleFavorite(_ word: HSK5Word) {
        if favoriteWords.contains(where: { $0.id == word.id }) {
            favoriteWords.removeAll { $0.id == word.id }
        } else {
            favoriteWords.append(word)
        }
        saveFavorites()
    }
    
    func isFavorite(_ word: HSK5Word) -> Bool {
        return favoriteWords.contains { $0.id == word.id }
    }
    
    private func addToHistory(_ word: HSK5Word) {
        // Не добавляем если последнее слово такое же
        if let last = history.first, last.id == word.id {
            return
        }
        
        history.insert(word, at: 0)
        
        // Храним последние 30 слов
        if history.count > 30 {
            history = Array(history.prefix(30))
        }
        
        saveHistory()
    }
    
    private func updateCount() {
        wordCount = allWords.count
    }
    
    // MARK: - Сохранение данных
    
    func saveFavorites() {
        if let data = try? JSONEncoder().encode(favoriteWords) {
            userDefaults.set(data, forKey: "hsk5_favorites")
        }
    }
    
    private func loadFavorites() {
        if let data = userDefaults.data(forKey: "hsk5_favorites"),
           let words = try? JSONDecoder().decode([HSK5Word].self, from: data) {
            favoriteWords = words
        }
    }
    
    private func saveHistory() {
        if let data = try? JSONEncoder().encode(history) {
            userDefaults.set(data, forKey: "hsk5_history")
        }
    }
    
    private func loadHistory() {
        if let data = userDefaults.data(forKey: "hsk5_history"),
           let words = try? JSONDecoder().decode([HSK5Word].self, from: data) {
            history = words
        }
    }
    
    private func saveSettings() {
        let categoryNames = selectedCategories.map { $0.rawValue }
        userDefaults.set(categoryNames, forKey: "hsk5_categories")
        userDefaults.set(showPinyin, forKey: "hsk5_show_pinyin")
    }
    
    private func loadSettings() {
        if let categoryNames = userDefaults.stringArray(forKey: "hsk5_categories") {
            let categories = categoryNames.compactMap { name in
                HSK5Word.Category.allCases.first { $0.rawValue == name }
            }
            if !categories.isEmpty {
                selectedCategories = Set(categories)
            }
        }
        
        showPinyin = userDefaults.bool(forKey: "hsk5_show_pinyin")
    }
    
    // Статистика
    func wordsCount(for category: HSK5Word.Category) -> Int {
        return allWords.filter { $0.category == category }.count
    }
    
    var categoriesCount: Int {
        return selectedCategories.count
    }
    
    var totalWordsCount: Int {
        return allWords.count
    }
}
