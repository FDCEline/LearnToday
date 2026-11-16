//
//  GrammarQuestionLoader.swift
//  LearnToday
//
//  Created by Eline Tagsip on 11/16/26.
//

import Foundation

// MARK: - Grammar Question Loader

struct GrammarQuestionLoader {

    static func load() throws -> [QuizQuestion] {
        guard let url = Bundle.main.url(
            forResource: "grammar_questions",
            withExtension: "json"
        ) else {
            throw NSError(
                domain: "GrammarQuestionLoader",
                code: 1,
                userInfo: [
                    NSLocalizedDescriptionKey:
                        "grammar_questions.json not found in app bundle."
                ]
            )
        }

        let data = try Data(contentsOf: url)

        let decoder = JSONDecoder()

        return try decoder.decode([QuizQuestion].self, from: data)
    }
}
