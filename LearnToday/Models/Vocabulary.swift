//
//  Vocabulary.swift
//  LearnToday
//
//  Created by Eline Tagsip on 11/16/26.
//

import Foundation

struct Vocabulary: Identifiable, Codable {
    let id: Int
    let word: String
    let pronunciation: String
    let partOfSpeech: String
    let level: String
    let meaning: String
    let wordForms: [WordForm]
    let patterns: [WordPattern]
    let examples: [VocabularyExample]
    let commonExpressions: [CommonExpression]
    let commonMistakes: [CommonMistake]
    let questions: [VocabularyQuestion]
}

struct WordForm: Codable {
    let form: String
    let type: String
    let meaning: String
}

struct WordPattern: Codable {
    let pattern: String
    let explanation: String
    let example: String
}

struct VocabularyExample: Codable {
    let sentence: String
    let context: String
}

struct CommonExpression: Codable {
    let expression: String
    let meaning: String
    let example: String
}

struct CommonMistake: Codable {
    let incorrect: String
    let correct: String
    let explanation: String
}

struct VocabularyQuestion: Codable {
    let question: String
    let choices: [String]
    let answer: String
    let explanation: String
}
