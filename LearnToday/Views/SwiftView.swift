//
//  SwiftView.swift
//  LearnToday
//
//  Created by Eline Tagsip on 11/16/26.
//

import SwiftUI

// MARK: - Swift View

struct SwiftView: View {

    @State private var topics: [SwiftTopic] = []
    @State private var errorMessage: String?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 28) {

                VStack(alignment: .leading, spacing: 10) {
                    Text("Learn Swift")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundStyle(LearnTodayTheme.primaryText)

                    Text("Build your Swift programming knowledge one topic at a time.")
                        .font(.subheadline)
                        .foregroundStyle(LearnTodayTheme.secondaryText)
                }
                .padding(.top, 12)

                // MARK: - Swift Fundamentals

                VStack(alignment: .leading, spacing: 0) {
                    Text("SWIFT FUNDAMENTALS")
                        .font(.caption)
                        .fontWeight(.bold)
                        .tracking(1.5)
                        .foregroundStyle(LearnTodayTheme.blue)
                        .padding(.bottom, 14)

                    if let errorMessage {
                        Text(errorMessage)
                            .font(.subheadline)
                            .foregroundStyle(.red)
                            .padding(.vertical, 20)

                    } else if topics.isEmpty {
                        ProgressView()
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 30)

                    } else {
                        ForEach(topics) { topic in
                            NavigationLink {
                                SwiftLessonView(topic: topic)
                            } label: {
                                HStack(spacing: 16) {
                                    Image(systemName: topic.icon)
                                        .font(.system(size: 21))
                                        .foregroundStyle(LearnTodayTheme.blue)
                                        .frame(width: 36)

                                    VStack(alignment: .leading, spacing: 6) {
                                        Text(topic.title)
                                            .font(.headline)
                                            .foregroundStyle(LearnTodayTheme.primaryText)

                                        Text(topic.subtitle)
                                            .font(.subheadline)
                                            .foregroundStyle(LearnTodayTheme.secondaryText)
                                            .multilineTextAlignment(.leading)
                                    }

                                    Spacer(minLength: 8)

                                    Image(systemName: "chevron.right")
                                        .font(.caption.weight(.medium))
                                        .foregroundStyle(LearnTodayTheme.blue)
                                }
                                .padding(.vertical, 20)
                                .contentShape(Rectangle())
                            }
                            .buttonStyle(.plain)
                            .overlay(alignment: .bottom) {
                                Rectangle()
                                    .fill(LearnTodayTheme.divider)
                                    .frame(height: 1)
                            }
                        }
                    }
                }

                // MARK: - Technical Vocabulary

                VStack(alignment: .leading, spacing: 0) {
                    Text("TECHNICAL VOCABULARY")
                        .font(.caption)
                        .fontWeight(.bold)
                        .tracking(1.5)
                        .foregroundStyle(LearnTodayTheme.green)
                        .padding(.bottom, 14)

                    NavigationLink {
                        TechnicalVocabularyView()
                    } label: {
                        HStack(spacing: 16) {
                            Image(systemName: "text.book.closed")
                                .font(.system(size: 21))
                                .foregroundStyle(LearnTodayTheme.green)
                                .frame(width: 36)

                            VStack(alignment: .leading, spacing: 6) {
                                Text("Technical Vocabulary")
                                    .font(.headline)
                                    .foregroundStyle(LearnTodayTheme.primaryText)

                                Text("Learn programming terms and how to explain them.")
                                    .font(.subheadline)
                                    .foregroundStyle(LearnTodayTheme.secondaryText)
                                    .multilineTextAlignment(.leading)
                            }

                            Spacer(minLength: 8)

                            Image(systemName: "chevron.right")
                                .font(.caption.weight(.medium))
                                .foregroundStyle(LearnTodayTheme.green)
                        }
                        .padding(.vertical, 20)
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .overlay(alignment: .bottom) {
                        Rectangle()
                            .fill(LearnTodayTheme.divider)
                            .frame(height: 1)
                    }
                }
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 24)
        }
        .background(LearnTodayTheme.background.ignoresSafeArea())
        .navigationTitle("Swift")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            loadTopics()
        }
    }

    // MARK: - Load Topics

    private func loadTopics() {
        do {
            topics = try JSONDecoder().decode(
                [SwiftTopic].self,
                from: loadJSON()
            )
            errorMessage = nil

        } catch {
            errorMessage = "Unable to load Swift topics: \(error.localizedDescription)"
        }
    }

    private func loadJSON() throws -> Data {
        guard let url = Bundle.main.url(
            forResource: "swift_topics",
            withExtension: "json"
        ) else {
            throw NSError(
                domain: "SwiftTopics",
                code: 404,
                userInfo: [
                    NSLocalizedDescriptionKey:
                        "swift_topics.json was not found in the app bundle."
                ]
            )
        }

        return try Data(contentsOf: url)
    }
}

// MARK: - Preview

#Preview {
    NavigationStack {
        SwiftView()
    }
}
