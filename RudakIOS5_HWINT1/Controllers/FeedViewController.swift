import UIKit
import StorageService

class FeedViewController: UIViewController {
    
    var post = Post(title: "Мой пост")
    
    private let feedModel = FeedModel()
    
    private let guessTextField: UITextField = {
        let textField = UITextField()

        textField.placeholder = "Введите загаданное слово"
        textField.backgroundColor = .white
        textField.textColor = .black
        textField.font = .systemFont(ofSize: 16)
        textField.borderStyle = .roundedRect
        textField.returnKeyType = .done

        textField.translatesAutoresizingMaskIntoConstraints = false

        return textField
    }()
    
    private lazy var checkGuessButton = CustomButton(
        title: "Проверить слово",
        titleColor: .white,
        backgroundColor: .systemGreen,
        cornerRadius: 10,
        font: .systemFont(ofSize: 16, weight: .medium)
    ) { [weak self] in
        self?.checkGuess()
    }
    
    private let resultLabel: UILabel = {
        let label = UILabel()

        label.font = .systemFont(ofSize: 20, weight: .bold)
        label.textAlignment = .center
        label.numberOfLines = 0

        label.backgroundColor = .white
        label.layer.cornerRadius = 10
        label.clipsToBounds = true

        label.isHidden = true

        label.translatesAutoresizingMaskIntoConstraints = false

        return label
    }()
    
    private lazy var button = CustomButton(
        title: "Перейти на пост",
        titleColor: .lightGray,
        backgroundColor: .red,
        font: .boldSystemFont(ofSize: 20)
    ) { [weak self] in
        self?.buttonAction()
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .systemBlue
        setupButton()
        setupGuessViews()
        setupModel()
    }
        
    private func setupButton() {
        view.addSubview(button)
        
        NSLayoutConstraint.activate([
            button.bottomAnchor.constraint(
                equalTo: view.bottomAnchor,
                constant: -100
            ),
            button.leadingAnchor.constraint(
                equalTo: view.leadingAnchor,
                constant: 20
            ),
            button.trailingAnchor.constraint(
                equalTo: view.trailingAnchor,
                constant: -20
            ),
            button.heightAnchor.constraint(
                equalToConstant: 50
            )
        ])
    }
    
    private func setupGuessViews() {

        view.addSubview(guessTextField)
        view.addSubview(checkGuessButton)
        view.addSubview(resultLabel)

        NSLayoutConstraint.activate([

            guessTextField.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor,
                constant: 20
            ),

            guessTextField.leadingAnchor.constraint(
                equalTo: view.leadingAnchor,
                constant: 20
            ),

            guessTextField.trailingAnchor.constraint(
                equalTo: view.trailingAnchor,
                constant: -20
            ),

            guessTextField.heightAnchor.constraint(
                equalToConstant: 50
            ),

            checkGuessButton.topAnchor.constraint(
                equalTo: guessTextField.bottomAnchor,
                constant: 16
            ),

            checkGuessButton.leadingAnchor.constraint(
                equalTo: guessTextField.leadingAnchor
            ),

            checkGuessButton.trailingAnchor.constraint(
                equalTo: guessTextField.trailingAnchor
            ),

            checkGuessButton.heightAnchor.constraint(
                equalToConstant: 50
            ),

            // Result Label

            resultLabel.topAnchor.constraint(
                equalTo: checkGuessButton.bottomAnchor,
                constant: 16
            ),

            resultLabel.leadingAnchor.constraint(
                equalTo: guessTextField.leadingAnchor
            ),

            resultLabel.trailingAnchor.constraint(
                equalTo: guessTextField.trailingAnchor
            ),

            resultLabel.heightAnchor.constraint(
                equalToConstant: 50
            )
        ])
    }
    
    private func setupModel() {

        feedModel.onCheckResult = { [weak self] isCorrect in

            self?.showCheckResult(isCorrect: isCorrect)
        }
    }
    
    private func showCheckResult(isCorrect: Bool) {

        resultLabel.isHidden = false

        if isCorrect {
            resultLabel.text = "Верно!"
            resultLabel.textColor = .systemGreen
        } else {
            resultLabel.text = "Неверно!"
            resultLabel.textColor = .systemRed
        }
    }
        
    private func buttonAction() {
        let postViewController = PostViewController()
        postViewController.titlePost = post.title
        navigationController?.pushViewController(
            postViewController,
            animated: true
        )
    }
    
    private func checkGuess() {

        guard let word = guessTextField.text,
              !word.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        else {
            resultLabel.isHidden = false
            resultLabel.text = "Введите слово"
            resultLabel.textColor = .systemOrange
            return
        }

        feedModel.check(word: word)

        view.endEditing(true)
    }
}

