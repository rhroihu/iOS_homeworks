import UIKit

final class CustomButton: UIButton {

    // MARK: - Properties

    var action: (() -> Void)?

    // MARK: - Initialization

    init(
        title: String,
        titleColor: UIColor = .white,
        backgroundColor: UIColor = .systemBlue,
        cornerRadius: CGFloat = 10,
        font: UIFont = .systemFont(ofSize: 16),
        action: (() -> Void)? = nil
    ) {
        super.init(frame: .zero)

        self.action = action

        setTitle(title, for: .normal)
        setTitleColor(titleColor, for: .normal)

        self.backgroundColor = backgroundColor
        self.layer.cornerRadius = cornerRadius
        titleLabel?.font = font

        translatesAutoresizingMaskIntoConstraints = false

        addTarget(
            self,
            action: #selector(buttonTapped),
            for: .touchUpInside
        )
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Actions

    @objc private func buttonTapped() {
        action?()
    }
}

