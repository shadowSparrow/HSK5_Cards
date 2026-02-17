//
//  SpeechService.swift
//  HSK5_Cards
//
//  Created by mac on 17.02.2026.
//



import AVFoundation
import SwiftUI

class SpeechService {
    static let shared = SpeechService()
    private let synthesizer = AVSpeechSynthesizer()
    
    private init() {}
    
    func speak(_ text: String, language: String = "zh-CN") {
        // Останавливаем предыдущую речь
        if synthesizer.isSpeaking {
            synthesizer.stopSpeaking(at: .immediate)
        }
        
        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = AVSpeechSynthesisVoice(language: language)
        utterance.rate = 0.1        // Скорость речи (0.0 - 1.0)
        utterance.pitchMultiplier = 1.0  // Высота тона
        utterance.volume = 1.0       // Громкость
        
        synthesizer.speak(utterance)
    }
    
    func stopSpeaking() {
        synthesizer.stopSpeaking(at: .immediate)
    }
    
    var isSpeaking: Bool {
        return synthesizer.isSpeaking
    }
}
