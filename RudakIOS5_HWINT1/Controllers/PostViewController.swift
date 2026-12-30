import UIKit

class PostViewController: UIViewController {

    // MARK: - Properties

    var titlePost: String = "Пост"

    var onOpenInfo: (() -> Void)?

    // MARK: - Lifecycle

    override func viewDidLoad() {

        super.viewDidLoad()

        setupView()
    }

    // MARK: - Setup UI

    private func setupView() {

        view.backgroundColor = .lightGray

        navigationItem.title = titlePost

        navigationItem.rightBarButtonItem = UIBarButtonItem(
            title: "Информация",
            style: .plain,
            target: self,
            action: #selector(infoButtonAction)
        )
    }

    // MARK: - Actions

    @objc private func infoButtonAction() {

        onOpenInfo?()
    }
}

