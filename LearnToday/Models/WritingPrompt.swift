//
//  WritingPrompt.swift
//  LearnToday
//
//  Created by Eline Tagsip on 11/16/26.
//


import Foundation

// MARK: - Writing Prompt Model

struct WritingPrompt: Identifiable, Decodable {
    var id: String { title }

    let title: String
    let prompt: String
    let suggestedLength: String
}

