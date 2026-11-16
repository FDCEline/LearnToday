//
//  InterviewQuestionLoader.swift
//  LearnToday
//
//  Created by Eline Tagsip on 11/16/26.
//

import Foundation

// MARK: - Interview Question Loader

struct InterviewQuestionLoader {

    static func load() throws -> [InterviewQuestion] {
        guard let url = Bundle.main.url(
            forResource: "interview_questions",
            withExtension: "json"
        ) else {
            throw NSError(
                domain: "InterviewQuestionLoader",
                code: 1,
                userInfo: [
                    NSLocalizedDescriptionKey:
                        "interview_questions.json not found in app bundle."
                ]
            )
        }

        let data = try Data(contentsOf: url)

        let decoder = JSONDecoder()

        return try decoder.decode([InterviewQuestion].self, from: data)
    }
}
