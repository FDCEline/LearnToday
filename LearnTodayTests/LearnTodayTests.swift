//
//  LearnTodayTests.swift
//  LearnTodayTests
//
//  Created by Eline Tagsip on 11/15/26.
//

import Foundation
import Testing
@testable import LearnToday

struct TermOfTheDayTests {

    private let terms = ["Protocol", "Struct", "Closure"].map {
        TechnicalVocabularyTerm(word: $0, meaning: "", example: "", usage: "")
    }

    private var calendar: Calendar {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(identifier: "Asia/Manila")!
        return calendar
    }

    private func date(_ year: Int, _ month: Int, _ day: Int, hour: Int = 9) -> Date {
        calendar.date(from: DateComponents(year: year, month: month, day: day, hour: hour))!
    }

    @Test func returnsNilForEmptyList() {
        #expect(TechnicalVocabularyLoader.termOfTheDay(from: [], calendar: calendar) == nil)
    }

    @Test func sameTermAllDay() {
        let morning = TechnicalVocabularyLoader.termOfTheDay(
            from: terms, on: date(2026, 12, 18, hour: 1), calendar: calendar)
        let night = TechnicalVocabularyLoader.termOfTheDay(
            from: terms, on: date(2026, 12, 18, hour: 23), calendar: calendar)
        #expect(morning?.word == night?.word)
    }

    @Test func changesOnNextDay() {
        let today = TechnicalVocabularyLoader.termOfTheDay(
            from: terms, on: date(2026, 12, 18), calendar: calendar)
        let tomorrow = TechnicalVocabularyLoader.termOfTheDay(
            from: terms, on: date(2026, 12, 19), calendar: calendar)
        #expect(today?.word != tomorrow?.word)
    }

    @Test func cyclesThroughEveryTerm() {
        let words = Set((0..<terms.count).compactMap { offset in
            TechnicalVocabularyLoader.termOfTheDay(
                from: terms, on: date(2026, 12, 18 + offset), calendar: calendar)?.word
        })
        #expect(words.count == terms.count)
    }
}
