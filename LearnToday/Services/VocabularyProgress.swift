//
//  VocabularyProgress.swift
//  LearnToday
//
//  Created by Eline Tagsip on 11/16/26.
//

import Foundation
import SwiftUI

@Observable
class VocabularyProgress {

    private let storageKey = "completedVocabularyIDs"

    private(set) var completedIDs: Set<Int> = []

    init() {
        let savedIDs = UserDefaults.standard.array(forKey: storageKey) as? [Int] ?? []
        completedIDs = Set(savedIDs)
    }

    func isCompleted(_ vocabularyID: Int) -> Bool {
        completedIDs.contains(vocabularyID)
    }

    func markCompleted(_ vocabularyID: Int) {
        completedIDs.insert(vocabularyID)
        saveProgress()
    }

    func resetProgress() {
        completedIDs.removeAll()
        saveProgress()
    }

    private func saveProgress() {
        UserDefaults.standard.set(
            Array(completedIDs),
            forKey: storageKey
        )
    }
}
