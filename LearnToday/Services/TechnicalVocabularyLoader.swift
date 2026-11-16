//
//  TechnicalVocabularyLoader.swift
//  LearnToday
//
//  Created by Eline Tagsip on 11/16/26.
//

import Foundation

struct TechnicalVocabularyLoader {

    static func load() -> [TechnicalVocabularyTerm] {
        guard let url = Bundle.main.url(
            forResource: "technical_vocabulary",
            withExtension: "json"
        ) else {
            print("technical_vocabulary.json not found")
            return []
        }

        do {
            let data = try Data(contentsOf: url)
            return try JSONDecoder().decode(
                [TechnicalVocabularyTerm].self,
                from: data
            )
        } catch {
            print("Error loading technical vocabulary: \(error)")
            return []
        }
    }
}
