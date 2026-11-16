//
//  VocabularyView.swift
//  LearnToday
//
//  Created by Eline Tagsip on 11/16/26.
//

import SwiftUI

// MARK: - Vocabulary View

struct VocabularyView: View {

    @State private var vocabularies: [Vocabulary] = []
    @State private var errorMessage: String?
    @State private var progress = VocabularyProgress()

    private var completedCount: Int {
        vocabularies.filter {
            progress.isCompleted($0.id)
        }.count
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 28) {

                VStack(alignment: .leading, spacing: 8) {
                    Text("Build your vocabulary")
                        .font(.system(size: 32, weight: .semibold))
                        .tracking(-1)
                        .foregroundStyle(LearnTodayTheme.primaryText)

                    Text("Learn new words and discover how to use them naturally.")
                        .font(.subheadline)
                        .foregroundStyle(LearnTodayTheme.mutedText)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(.top, 24)

                if let errorMessage {
                    ContentUnavailableView(
                        "Unable to Load Vocabulary",
                        systemImage: "exclamationmark.circle",
                        description: Text(errorMessage)
                    )
                } else if vocabularies.isEmpty {
                    ProgressView("Loading vocabulary...")
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 30)
                } else {
                    VStack(spacing: 0) {
                        ForEach(vocabularies) { vocabulary in
                            NavigationLink {
                                VocabularyDetailView(
                                    vocabulary: vocabulary,
                                    progress: progress
                                )
                            } label: {
                                VocabularyRow(
                                    vocabulary: vocabulary,
                                    isCompleted: progress.isCompleted(vocabulary.id)
                                )
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 32)
        }
        .background(LearnTodayTheme.background.ignoresSafeArea())
        .navigationTitle("Vocabulary")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            loadVocabulary()
        }
    }

    private func loadVocabulary() {
        do {
            vocabularies = try VocabularyLoader.load()
            errorMessage = nil
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}

// MARK: - Vocabulary Row

private struct VocabularyRow: View {

    let vocabulary: Vocabulary
    let isCompleted: Bool

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 6) {
                    HStack(spacing: 8) {
                        Text(vocabulary.word)
                            .font(.system(size: 20, weight: .medium))
                            .foregroundStyle(LearnTodayTheme.primaryText)

                        Text(vocabulary.level)
                            .font(.caption2)
                            .foregroundStyle(LearnTodayTheme.mutedText)
                    }

                    Text(vocabulary.pronunciation)
                        .font(.caption)
                        .foregroundStyle(LearnTodayTheme.mutedText)

                    Text(vocabulary.meaning)
                        .font(.subheadline)
                        .foregroundStyle(LearnTodayTheme.mutedText)
                        .lineLimit(2)
                        .multilineTextAlignment(.leading)
                }

                Spacer()

                Image(systemName: isCompleted
                      ? "checkmark.circle.fill"
                      : "arrow.up.right")
                    .font(.footnote)
                    .foregroundStyle(
                        isCompleted
                        ? LearnTodayTheme.green
                        : LearnTodayTheme.mutedText
                    )
            }
            .padding(.vertical, 20)

            Rectangle()
                .fill(LearnTodayTheme.divider)
                .frame(height: 1)
        }
        .contentShape(Rectangle())
    }
}

// MARK: - Vocabulary Detail View

private struct VocabularyDetailView: View {

    let vocabulary: Vocabulary
    @Bindable var progress: VocabularyProgress

    var isCompleted: Bool {
        progress.isCompleted(vocabulary.id)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 28) {

                VStack(alignment: .leading, spacing: 12) {
                    Text(vocabulary.level.uppercased())
                        .font(.caption)
                        .tracking(1.5)
                        .foregroundStyle(LearnTodayTheme.green)

                    Text(vocabulary.word)
                        .font(.system(size: 36, weight: .semibold))
                        .tracking(-1)
                        .foregroundStyle(LearnTodayTheme.primaryText)

                    HStack(spacing: 10) {
                        Text(vocabulary.pronunciation)
                        Text("•")
                        Text(vocabulary.partOfSpeech)
                    }
                    .font(.subheadline)
                    .foregroundStyle(LearnTodayTheme.mutedText)
                }

                VocabularySection(
                    title: "Meaning",
                    subtitle: "Understand the word"
                ) {
                    Text(vocabulary.meaning)
                        .font(.body)
                        .foregroundStyle(LearnTodayTheme.primaryText)
                        .fixedSize(horizontal: false, vertical: true)
                }

                VocabularySection(
                    title: "Word Forms",
                    subtitle: "Related forms of the word"
                ) {
                    ForEach(Array(vocabulary.wordForms.enumerated()), id: \.offset) { _, form in
                        VStack(alignment: .leading, spacing: 5) {
                            HStack {
                                Text(form.form)
                                    .font(.headline)
                                Text(form.type)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }

                            Text(form.meaning)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                        .padding(.vertical, 6)
                    }
                }

                VocabularySection(
                    title: "How to Use It",
                    subtitle: "Common sentence patterns"
                ) {
                    ForEach(Array(vocabulary.patterns.enumerated()), id: \.offset) { _, pattern in
                        VStack(alignment: .leading, spacing: 10) {
                            Text(pattern.pattern)
                                .font(.headline)
                                .foregroundStyle(LearnTodayTheme.green)

                            Text(pattern.explanation)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)

                            Text(pattern.example)
                                .font(.subheadline)
                                .italic()
                                .padding()
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(LearnTodayTheme.divider.opacity(0.35))
                                .clipShape(RoundedRectangle(cornerRadius: 10))
                        }
                        .padding(.vertical, 6)
                    }
                }

                VocabularySection(
                    title: "Real-Life Examples",
                    subtitle: "See how the word is used"
                ) {
                    ForEach(Array(vocabulary.examples.enumerated()), id: \.offset) { index, example in
                        VStack(alignment: .leading, spacing: 8) {
                            Text("EXAMPLE \(index + 1)")
                                .font(.caption2)
                                .foregroundStyle(LearnTodayTheme.mutedText)

                            Text(example.sentence)
                                .font(.body)
                                .fontWeight(.medium)

                            Text(example.context)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        .padding(.vertical, 6)
                    }
                }

                VocabularySection(
                    title: "Common Expressions",
                    subtitle: "Natural ways to use the word"
                ) {
                    ForEach(Array(vocabulary.commonExpressions.enumerated()), id: \.offset) { _, expression in
                        VStack(alignment: .leading, spacing: 6) {
                            Text(expression.expression)
                                .font(.headline)

                            Text(expression.meaning)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)

                            Text(expression.example)
                                .font(.subheadline)
                                .italic()
                        }
                        .padding(.vertical, 6)
                    }
                }

                VocabularySection(
                    title: "Common Mistakes",
                    subtitle: "Learn what to avoid"
                ) {
                    ForEach(Array(vocabulary.commonMistakes.enumerated()), id: \.offset) { _, mistake in
                        VStack(alignment: .leading, spacing: 10) {
                            Label("Incorrect", systemImage: "xmark.circle.fill")
                                .font(.caption)
                                .foregroundStyle(.red)

                            Text(mistake.incorrect)
                                .font(.subheadline)
                                .strikethrough()

                            Label("Correct", systemImage: "checkmark.circle.fill")
                                .font(.caption)
                                .foregroundStyle(.green)

                            Text(mistake.correct)
                                .font(.subheadline)
                                .fontWeight(.medium)

                            Text(mistake.explanation)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        .padding(.vertical, 6)
                    }
                }

                VocabularySection(
                    title: "Test Your Knowledge",
                    subtitle: "Practice what you've learned"
                ) {
                    VocabularyPracticeView(
                        questions: vocabulary.questions
                    )
                }

                Button {
                    progress.markCompleted(vocabulary.id)
                } label: {
                    HStack {
                        Image(systemName: isCompleted ? "checkmark.circle.fill" : "checkmark.circle")
                        Text(isCompleted ? "Lesson Completed" : "Mark as Completed")
                    }
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        isCompleted
                        ? LearnTodayTheme.green.opacity(0.12)
                        : LearnTodayTheme.green
                    )
                    .foregroundStyle(isCompleted ? LearnTodayTheme.green : .white)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .disabled(isCompleted)
            }
            .padding(24)
        }
        .background(LearnTodayTheme.background.ignoresSafeArea())
        .navigationTitle(vocabulary.word)
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Reusable Section

private struct VocabularySection<Content: View>: View {

    let title: String
    let subtitle: String
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.title3)
                    .fontWeight(.semibold)
                    .foregroundStyle(LearnTodayTheme.primaryText)

                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(LearnTodayTheme.mutedText)
            }

            content
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

// MARK: - Vocabulary Practice

private struct VocabularyPracticeView: View {

    let questions: [VocabularyQuestion]

    @State private var currentIndex = 0
    @State private var selectedAnswer: String?
    @State private var showExplanation = false
    @State private var score = 0
    @State private var isFinished = false

    private var currentQuestion: VocabularyQuestion {
        questions[currentIndex]
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            if questions.isEmpty {
                Text("No practice questions available.")
                    .foregroundStyle(.secondary)
            } else if isFinished {
                completionView
            } else {
                questionView
            }
        }
    }

    private var questionView: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("QUESTION \(currentIndex + 1) OF \(questions.count)")
                    .font(.caption)
                    .foregroundStyle(.secondary)

                Spacer()

                Text("Score: \(score)")
                    .font(.caption)
                    .foregroundStyle(LearnTodayTheme.green)
            }

            ProgressView(
                value: Double(currentIndex + 1),
                total: Double(questions.count)
            )
            .tint(LearnTodayTheme.green)

            Text(currentQuestion.question)
                .font(.headline)
                .fixedSize(horizontal: false, vertical: true)

            VStack(spacing: 10) {
                ForEach(currentQuestion.choices, id: \.self) { choice in
                    Button {
                        selectAnswer(choice)
                    } label: {
                        HStack {
                            Text(choice)
                                .font(.subheadline)
                                .multilineTextAlignment(.leading)

                            Spacer()

                            Image(systemName: selectedAnswer == choice
                                  ? "checkmark.circle.fill"
                                  : "circle")
                        }
                        .foregroundStyle(
                            selectedAnswer == choice
                            ? LearnTodayTheme.green
                            : Color.primary
                        )
                        .padding()
                        .background(
                            selectedAnswer == choice
                            ? LearnTodayTheme.green.opacity(0.1)
                            : Color(.secondarySystemBackground)
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    .buttonStyle(.plain)
                    .disabled(showExplanation)
                }
            }

            if showExplanation {
                VStack(alignment: .leading, spacing: 8) {
                    Label(
                        selectedAnswer == currentQuestion.answer ? "Correct!" : "Not quite!",
                        systemImage: selectedAnswer == currentQuestion.answer
                        ? "checkmark.circle.fill"
                        : "info.circle.fill"
                    )
                    .font(.headline)
                    .foregroundStyle(
                        selectedAnswer == currentQuestion.answer ? .green : .orange
                    )

                    Text(currentQuestion.explanation)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(.secondarySystemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 12))

                Button {
                    nextQuestion()
                } label: {
                    Text(currentIndex == questions.count - 1 ? "See Results" : "Next Question")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(LearnTodayTheme.green)
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            }
        }
    }

    private var completionView: some View {
        VStack(spacing: 14) {
            Image(systemName: "checkmark.circle")
                .font(.system(size: 42))
                .foregroundStyle(LearnTodayTheme.green)

            Text("Practice Completed!")
                .font(.title2)
                .fontWeight(.semibold)

            Text("You scored \(score) out of \(questions.count).")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Button {
                restartQuiz()
            } label: {
                Text("Try Again")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(LearnTodayTheme.green)
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 20)
    }

    private func selectAnswer(_ choice: String) {
        selectedAnswer = choice
        showExplanation = true

        if choice == currentQuestion.answer {
            score += 1
        }
    }

    private func nextQuestion() {
        if currentIndex < questions.count - 1 {
            currentIndex += 1
            selectedAnswer = nil
            showExplanation = false
        } else {
            isFinished = true
        }
    }

    private func restartQuiz() {
        currentIndex = 0
        selectedAnswer = nil
        showExplanation = false
        score = 0
        isFinished = false
    }
}
