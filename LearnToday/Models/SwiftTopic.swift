//
//  SwiftTopic.swift
//  LearnToday
//
//  Created by Eline Tagsip on 11/16/26.
//

import Foundation

// MARK: - Swift Topic Model

struct SwiftTopic: Identifiable, Decodable {
    var id: String { title }

    let title: String
    let subtitle: String
    let icon: String
    let lesson: String
    let example: String
    let questions: [QuizQuestion]
}
