//
//  VocabularyLoader.swift
//  LearnToday
//
//  Created by Eline Tagsip on 11/16/26.
//

import Foundation

struct VocabularyLoader {

    static func load() throws -> [Vocabulary] {
        guard let url = Bundle.main.url(
            forResource: "vocabulary",
            withExtension: "json"
        ) else {
            throw NSError(
                domain: "VocabularyLoader",
                code: 1,
                userInfo: [
                    NSLocalizedDescriptionKey:
                        "vocabulary.json not found in app bundle."
                ]
            )
        }

        let data = try Data(contentsOf: url)

        let decoder = JSONDecoder()

        return try decoder.decode([Vocabulary].self, from: data)
    }
}
