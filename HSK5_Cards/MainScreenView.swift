//
//  MainScreenView.swift
//  HSK5_Cards
//
//  Created by mac on 17.02.2026.
//
import SwiftUI

struct HSK5MainView: View {
    // 🔥 Убираем sampleWord, используем сервис
    @StateObject private var service = HSK5Service()
    
    @State private var showTranslation = false
    @State private var showPinyin = false
    @State private var showExamples = false
    
    var body: some View {
        ZStack {
            // 1. ФОН
            Color(red: 0.98, green: 0.98, blue: 0.98)
                .ignoresSafeArea()
            
            // 2. ОСНОВНОЙ КОНТЕНТ
            VStack(spacing: 30) {
                // Верхняя панель
                HStack {
                    Button(action: {}) {
                        Image(systemName: "line.3.horizontal")
                            .font(.title2)
                            .foregroundColor(.gray)
                    }
                    
                    Spacer()
                    
                    Text("HSK 5")
                        .font(.headline)
                        .foregroundColor(.secondary)
                    
                    Spacer()
                    
                    Button(action: {}) {
                        Image(systemName: "heart")
                            .font(.title2)
                            .foregroundColor(.gray)
                    }
                }
                .padding(.horizontal)
                .padding(.top, 50)
                
                Spacer()
                
                // 🔥 КАРТОЧКА — используем слово из сервиса
                if let word = service.currentWord {
                    VStack(spacing: 25) {
                        // Иероглиф
                        Text(word.hanzi)
                            .font(.system(size: 120, weight: .bold))
                            .foregroundColor(.primary)
                            .onTapGesture {
                                SpeechService.shared.speak(word.hanzi)
                            }
                        
                        // Категория
                        Text(word.category.icon)
                            .font(.subheadline)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(word.category.color.opacity(0.2))
                            .cornerRadius(20)
                            .foregroundColor(word.category.color)
                        
                        // ПИНЬИНЬ
                        if showPinyin {
                            Text(word.pinyin)
                                .font(.title2)
                                .foregroundColor(.blue)
                                .padding(.horizontal, 16)
                                .padding(.vertical, 8)
                                .background(
                                    Capsule()
                                        .fill(Color.blue.opacity(0.1))
                                )
                                .transition(.scale.combined(with: .opacity))
                        }
                        
                        // Перевод
                        if showTranslation {
                            Text(word.translation)
                                .font(.title3)
                                .fontWeight(.medium)
                                .multilineTextAlignment(.center)
                                .padding(.top, 10)
                                .transition(.opacity.combined(with: .scale))
                        }
                        
                        // КНОПКИ УПРАВЛЕНИЯ
                        HStack {
                            Button(action: {
                                withAnimation(.spring()) {
                                    showPinyin.toggle()
                                }
                            }) {
                                Text(showPinyin ? "Скрыть" : "Пиньинь")
                                    .font(.subheadline)
                                    .foregroundColor(.blue)
                            }
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(Capsule().stroke(Color.blue, lineWidth: 1))
                            
                            Spacer()
                            
                            Button(action: {
                                withAnimation(.spring()) {
                                    showTranslation.toggle()
                                }
                            }) {
                                Text(showTranslation ? "Скрыть" : "Перевод")
                                    .font(.subheadline)
                                    .foregroundColor(.blue)
                            }
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(Capsule().stroke(Color.blue, lineWidth: 1))
                        }
                        
                        // КНОПКА ПРИМЕРОВ
                        Button(action: {
                            withAnimation(.spring()) {
                                showExamples.toggle()
                            }
                        }) {
                            Text(showExamples ? "Скрыть" : "Примеры")
                                .font(.subheadline)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 8)
                                .frame(maxWidth: .infinity)
                                .background(
                                    Capsule()
                                        .stroke(Color.blue, lineWidth: 1)
                                )
                                .foregroundColor(.blue)
                        }
                    }
                    .padding(40)
                    .frame(maxWidth: .infinity)
                    .background(
                        RoundedRectangle(cornerRadius: 30)
                            .fill(.white)
                            .shadow(color: .black.opacity(0.05), radius: 10, x: 0, y: 5)
                    )
                    .padding(.horizontal, 20)
                    .gesture(
                        DragGesture(minimumDistance: 50)
                            .onEnded { value in
                                // Проверяем, что свайп вверх (отрицательное значение height)
                                if value.translation.height < -50 {
                                    // Меняем слово
                                    service.getRandomWord()
                                    
                                    // Сбрасываем UI состояния
                                    withAnimation {
                                        showPinyin = false
                                        showTranslation = false
                                        showExamples = false
                                    }
                                }
                            }
                    )
                    
                    // ПРИМЕРЫ
                    if showExamples && !word.examples.isEmpty {
                        VStack(alignment: .leading, spacing: 12) {
                            ForEach(word.examples, id: \.self) { example in
                                HStack {
                                    Text("• \(example)")
                                        .font(.body)
                                        .foregroundColor(.primary)
                                    
                                    Spacer()
                                    
                                    Image(systemName: "speaker.wave.2")
                                        .foregroundColor(.blue)
                                        .font(.caption)
                                        .onTapGesture {
                                            SpeechService.shared.speak(example)
                                        }
                                }
                                .padding(.vertical, 4)
                            }
                        }
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(
                            RoundedRectangle(cornerRadius: 15)
                                .fill(Color.gray.opacity(0.05))
                        )
                        .transition(.opacity.combined(with: .move(edge: .top)))
                        .padding(.horizontal, 20)
                    }
                } else {
                    ProgressView()
                }
                
                Spacer()
                
              
            }
        }
    }
}

#Preview {
    HSK5MainView()
}
/*
 
 // Кнопка следующего слова
 


*/

/*

.gesture(
    DragGesture(minimumDistance: 50)
        .onEnded { value in
            if value.translation.height < -50 {
                
                service.getRandomWord()
                
            }
        }
)

*/

/*
// 🔥 КНОПКА "СЛУЧАЙНОЕ СЛОВО"
Button(action: {
    service.getRandomWord()
    withAnimation {
        showPinyin = false
        showTranslation = false
        showExamples = false
    }
}) {
    HStack {
        Image(systemName: "dice.fill")
        Text("Случайное слово")
            .font(.headline)
    }
    .frame(maxWidth: .infinity)
    .padding()
    .background(Color.blue)
    .foregroundColor(.white)
    .cornerRadius(15)
}
.padding(.horizontal, 20)
.padding(.bottom, 30)
.padding(.top, 10)
*/
