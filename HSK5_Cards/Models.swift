//
//  Models.swift
//  HSK5_Cards
//
//  Created by mac on 17.02.2026.
//

import SwiftUI

struct HSK5Word: Identifiable, Codable {
    let id = UUID()
    let hanzi: String              // Иероглиф
    let pinyin: String              // Пиньинь
    let translation: String         // Перевод
    let examples: [String]          // Примеры (2-3 предложения)
    let synonyms: [String]?         // Синонимы
    let antonyms: [String]?         // Антонимы
    let category: Category          // Категория
    let frequency: Int              // Частота использования (1-10)
    
    enum Category: String, CaseIterable, Codable {
        case daily = "Повседневное"
        case abstract = "Абстрактное"
        case business = "Деловое"
        case academic = "Академическое"
        case literary = "Литературное"
        case emotion = "Эмоции"
        case action = "Действия"
        
        var color: Color {
            switch self {
            case .daily: return .blue
            case .abstract: return .purple
            case .business: return .green
            case .academic: return .orange
            case .literary: return .red
            case .emotion: return .pink
            case .action: return .indigo
            }
        }
        
        var icon: String {
            switch self {
            case .daily: return "🏠"
            case .abstract: return "💭"
            case .business: return "💼"
            case .academic: return "📚"
            case .literary: return "📝"
            case .emotion: return "😊"
            case .action: return "🏃"
            }
        }
    }
}

// Примеры слов HSK 5
extension HSK5Word {
    static let samples: [HSK5Word] = [
        // Абстрактные понятия
        HSK5Word(
            hanzi: "观念",
            pinyin: "guānniàn",
            translation: "понятие, концепция, идея",
            examples: [
                "他的观念很新颖",
                "传统观念很难改变",
                "不同的文化有不同的观念"
            ],
            synonyms: ["概念", "想法"],
            antonyms: nil,
            category: .abstract,
            frequency: 8
        ),
        
        HSK5Word(
            hanzi: "矛盾",
            pinyin: "máodùn",
            translation: "противоречие",
            examples: [
                "这两个说法有矛盾",
                "他们之间的矛盾很深",
                "我的内心很矛盾"
            ],
            synonyms: ["冲突"],
            antonyms: ["一致"],
            category: .abstract,
            frequency: 7
        ),
        
        // Деловая лексика
        HSK5Word(
            hanzi: "投资",
            pinyin: "tóuzī",
            translation: "инвестировать, инвестиции",
            examples: [
                "他在股票上投资了很多钱",
                "这个项目需要大量投资",
                "外国投资对中国经济发展很重要"
            ],
            synonyms: ["投入"],
            antonyms: nil,
            category: .business,
            frequency: 9
        ),
        
        HSK5Word(
            hanzi: "管理",
            pinyin: "guǎnlǐ",
            translation: "управлять, управление",
            examples: [
                "他管理着50名员工",
                "学习时间管理很重要",
                "这家公司的管理很好"
            ],
            synonyms: ["管", "治理"],
            antonyms: nil,
            category: .business,
            frequency: 9
        ),
        
        // Эмоции
        HSK5Word(
            hanzi: "感动",
            pinyin: "gǎndòng",
            translation: "трогать, быть тронутым",
            examples: [
                "这部电影很感动人",
                "他的话让我很感动",
                "收到你的礼物我很感动"
            ],
            synonyms: ["打动"],
            antonyms: ["冷漠"],
            category: .emotion,
            frequency: 7
        ),
        
        HSK5Word(
            hanzi: "紧张",
            pinyin: "jǐnzhāng",
            translation: "нервный, напряжённый",
            examples: [
                "考试前我很紧张",
                "他们的关系很紧张",
                "他说话的时候很紧张"
            ],
            synonyms: ["着急"],
            antonyms: ["放松"],
            category: .emotion,
            frequency: 8
        ),
        
        // Повседневное
        HSK5Word(
            hanzi: "排队",
            pinyin: "páiduì",
            translation: "стоять в очереди",
            examples: [
                "请排队等候",
                "买票的人排了很长的队",
                "我们排队等了半个小时"
            ],
            synonyms: nil,
            antonyms: nil,
            category: .daily,
            frequency: 6
        ),
        
        HSK5Word(
            hanzi: "收拾",
            pinyin: "shōushi",
            translation: "убирать, приводить в порядок",
            examples: [
                "把房间收拾干净",
                "她在收拾行李",
                "吃完饭要收拾桌子"
            ],
            synonyms: ["整理"],
            antonyms: ["弄乱"],
            category: .daily,
            frequency: 7
        ),
        
        // Действия
        HSK5Word(
            hanzi: "鼓励",
            pinyin: "gǔlì",
            translation: "поощрять, поддерживать",
            examples: [
                "老师鼓励我们多练习",
                "他的成功鼓励了我",
                "父母总是鼓励孩子学习"
            ],
            synonyms: ["支持"],
            antonyms: ["打击"],
            category: .action,
            frequency: 8
        ),
        
        HSK5Word(
            hanzi: "拒绝",
            pinyin: "jùjué",
            translation: "отказывать",
            examples: [
                "他拒绝了邀请",
                "她不好意思拒绝",
                "公司拒绝了我的申请"
            ],
            synonyms: ["谢绝"],
            antonyms: ["接受"],
            category: .action,
            frequency: 7
        ),
        
        // Академическое
        HSK5Word(
            hanzi: "研究",
            pinyin: "yánjiū",
            translation: "исследовать, исследование",
            examples: [
                "他研究了中国历史",
                "这项研究很重要",
                "他们在研究新药物"
            ],
            synonyms: ["钻研"],
            antonyms: nil,
            category: .academic,
            frequency: 9
        ),
        
        HSK5Word(
            hanzi: "理论",
            pinyin: "lǐlùn",
            translation: "теория",
            examples: [
                "这个理论很复杂",
                "理论和实践要结合",
                "他提出了新理论"
            ],
            synonyms: ["学说"],
            antonyms: ["实践"],
            category: .academic,
            frequency: 7
        ),
        
        // Литературное
        HSK5Word(
            hanzi: "仿佛",
            pinyin: "fǎngfú",
            translation: "как будто, словно",
            examples: [
                "她仿佛看到了未来",
                "时间仿佛停止了",
                "他仿佛变了一个人"
            ],
            synonyms: ["好像", "似乎"],
            antonyms: nil,
            category: .literary,
            frequency: 6
        ),
        
        HSK5Word(
            hanzi: "回忆",
            pinyin: "huíyì",
            translation: "воспоминание, вспоминать",
            examples: [
                "美好的回忆",
                "他回忆起了童年",
                "这张照片让我回忆很多"
            ],
            synonyms: ["记忆"],
            antonyms: ["忘记"],
            category: .literary,
            frequency: 7
        )
    ]
}
