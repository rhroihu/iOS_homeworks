import Foundation
import StorageService

// MARK: - Configuration

enum FeedConfigType {
    case initial
    case empty
    case correct
    case incorrect
}

// MARK: - View Output

protocol FeedViewOutput: AnyObject {

    var configuration: FeedConfigType { get }

    var resultText: String? { get }

    var onConfigurationChanged: (() -> Void)? { get set }

    var onCheckAction: ((String?) -> Void) { get }

    var onPostAction: (() -> Void) { get }

    var onOpenPost: ((String) -> Void)? { get set }
}

// MARK: - ViewModel

final class FeedViewModel {

    // MARK: - Properties

    private let model: FeedModel

    private(set) var configuration: FeedConfigType = .initial {
        didSet {
            onConfigurationChanged?()
        }
    }

    var onConfigurationChanged: (() -> Void)?

    var onOpenPost: ((String) -> Void)?

    // MARK: - Initialization

    init(model: FeedModel) {
        self.model = model

        setupModel()
    }

    // MARK: - Model Binding

    private func setupModel() {

        model.onCheckResult = { [weak self] isCorrect in

            self?.configuration = isCorrect
                ? .correct
                : .incorrect
        }
    }

    // MARK: - Actions

    private func checkGuess(word: String?) {

        guard let word = word,
              !word.trimmingCharacters(
                in: .whitespacesAndNewlines
              ).isEmpty
        else {
            configuration = .empty
            return
        }

        model.check(word: word)
    }
}

// MARK: - FeedViewOutput

extension FeedViewModel: FeedViewOutput {

    var resultText: String? {

        switch configuration {

        case .initial:
            return nil

        case .empty:
            return "Введите слово"

        case .correct:
            return "Верно!"

        case .incorrect:
            return "Неверно!"
        }
    }

    var onCheckAction: ((String?) -> Void) {

        return { [weak self] word in

            self?.checkGuess(word: word)
        }
    }

    var onPostAction: (() -> Void) {

        return { [weak self] in

            guard let self = self else { return }

            self.onOpenPost?(self.model.post.title)
        }
    }
}
