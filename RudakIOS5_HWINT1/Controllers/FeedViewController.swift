import UIKit

class FeedViewController: UIViewController {
    
    private let output: FeedViewOutput
    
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
    
    // MARK: - Initialization

    init(output: FeedViewOutput) {

        self.output = output

        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {

        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .systemBlue
        setupButton()
        setupGuessViews()
        setupBindings()
        updateConfiguration()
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
    
    private func setupBindings() {

        output.onConfigurationChanged = { [weak self] in

            self?.updateConfiguration()
        }

        output.onOpenPost = { [weak self] title in

            self?.openPost(title: title)
        }
    }
    
    private func updateConfiguration() {

        resultLabel.text = output.resultText

        switch output.configuration {

        case .initial:

            resultLabel.isHidden = true

        case .empty:

            resultLabel.isHidden = false
            resultLabel.textColor = .systemOrange

        case .correct:

            resultLabel.isHidden = false
            resultLabel.textColor = .systemGreen

            view.endEditing(true)

        case .incorrect:

            resultLabel.isHidden = false
            resultLabel.textColor = .systemRed

            view.endEditing(true)
        }
    }
        
    private func buttonAction() {

        output.onPostAction()
    }

    private func openPost(title: String) {

        let postViewController = PostViewController()

        postViewController.titlePost = title

        navigationController?.pushViewController(
            postViewController,
            animated: true
        )
    }
    
    private func checkGuess() {

        output.onCheckAction(guessTextField.text)
    }

}

