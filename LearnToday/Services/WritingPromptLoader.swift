//
//  WritingPromptLoader.swift
//  LearnToday
//
//  Created by Eline Tagsip on 11/16/26.
//

import Foundation

struct WritingPromptLoader {

    static func load() throws -> [WritingPrompt] {
        guard let url = Bundle.main.url(
            forResource: "writing_prompts",
            withExtension: "json"
        ) else {
            throw NSError(
                domain: "WritingPromptLoader",
                code: 1,
                userInfo: [
                    NSLocalizedDescriptionKey:
                        "writing_prompts.json not found in app bundle."
                ]
            )
        }

        let data = try Data(contentsOf: url)

        let decoder = JSONDecoder()

        return try decoder.decode([WritingPrompt].self, from: data)
    }
}
