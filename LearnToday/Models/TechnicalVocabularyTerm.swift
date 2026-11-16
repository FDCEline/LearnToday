//
//  TechnicalVocabularyTerm.swift
//  LearnToday
//
//  Created by Eline Tagsip on 11/16/26.
//

import Foundation

struct TechnicalVocabularyTerm: Identifiable, Decodable {
    var id: String { word }

    let word: String
    let meaning: String
    let example: String
    let usage: String
}
