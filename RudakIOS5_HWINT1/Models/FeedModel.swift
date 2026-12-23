import Foundation

final class FeedModel {

    // MARK: - Properties

    private let secretWord = "Swift"

    var onCheckResult: ((Bool) -> Void)?

    // MARK: - Methods

    func check(word: String) {
        let isCorrect = word == secretWord

        onCheckResult?(isCorrect)
    }
}
