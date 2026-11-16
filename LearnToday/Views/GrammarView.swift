//
//  GrammarView.swift
//  LearnToday
//
//  Created by Eline Tagsip on 11/15/26.
//

import SwiftUI

struct GrammarView: View {

    @AppStorage("grammarQuizCompleted")
    private var grammarQuizCompleted = false

    @State private var questions: [QuizQuestion] = []
    @State private var errorMessage: String?

    var body: some View {
        Group {
            if let errorMessage {
                ContentUnavailableView(
                    "Unable to Load Grammar Questions",
                    systemImage: "exclamationmark.triangle",
                    description: Text(errorMessage)
                )

            } else if !questions.isEmpty {
                QuizView(
                    title: "Grammar",
                    questions: questions,
                    onCompletion: {
                        grammarQuizCompleted = true
                    }
                )

            } else {
                ProgressView("Loading grammar questions...")
            }
        }
        .task {
            do {
                questions = try GrammarQuestionLoader.load()
            } catch {
                errorMessage = error.localizedDescription
            }
        }
    }
}
