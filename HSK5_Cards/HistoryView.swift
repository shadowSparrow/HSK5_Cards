//
//  HistoryView.swift
//  HSK5_Cards
//
//  Created by mac on 17.02.2026.
//

import SwiftUI

struct HSK5HistoryView: View {
    @ObservedObject var service: HSK5Service
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        List {
            ForEach(service.history) { word in
                HSK5HistoryRow(word: word)
                    .contentShape(Rectangle())
                    .onTapGesture {
                        service.currentWord = word
                        dismiss()
                    }
            }
        }
        .navigationTitle("История")
    }
}

struct HSK5HistoryRow: View {
    let word: HSK5Word
    
    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(word.hanzi)
                    .font(.title2)
                
                Text(word.pinyin)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            Text(word.category.rawValue)
                .font(.caption)
                .padding(6)
                .background(word.category.color.opacity(0.2))
                .cornerRadius(6)
            
            Text(word.translation)
                .font(.subheadline)
                .lineLimit(2)
                .frame(width: 100, alignment: .trailing)
        }
    }
}
