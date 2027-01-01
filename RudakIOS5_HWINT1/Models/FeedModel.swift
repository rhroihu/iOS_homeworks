import Foundation
import StorageService

final class FeedModel {

    // MARK: - Properties

    private let secretWord = "Swift"

    let post = Post(title: "Мой пост")

    var onCheckResult: ((Bool) -> Void)?

    // MARK: - Methods

    func check(word: String) {
        let isCorrect = word == secretWord

        onCheckResult?(isCorrect)
    }
}

