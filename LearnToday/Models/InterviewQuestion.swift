//
//  InterviewQuestion.swift
//  LearnToday
//
//  Created by Eline Tagsip on 11/16/26.
//

import Foundation

// MARK: - Interview Question Model

struct InterviewQuestion: Identifiable, Decodable {
    var id: String { title }

    let title: String
    let prompt: String
    let suggestedLength: String
}
