import UIKit

class LoginViewController: UIViewController {

    private let userService: UserService
    
    var loginDelegate: LoginViewControllerDelegate?
    
    private let loginTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Введите логин"
        textField.borderStyle = .roundedRect
        textField.autocapitalizationType = .none
        textField.autocorrectionType = .no
        textField.translatesAutoresizingMaskIntoConstraints = false
        return textField
    }()
    
    private let passwordTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Введите пароль"
        textField.borderStyle = .roundedRect
        textField.isSecureTextEntry = true
        textField.autocapitalizationType = .none
        textField.autocorrectionType = .no
        textField.translatesAutoresizingMaskIntoConstraints = false
        return textField
    }()
    
    private lazy var loginButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Войти", for: .normal)
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 10
        button.translatesAutoresizingMaskIntoConstraints = false

        button.addTarget(
            self,
            action: #selector(loginButtonTapped),
            for: .touchUpInside
        )

        return button
    }()

    init(userService: UserService) {
        self.userService = userService
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .systemBackground
        title = "Авторизация"

        setupViews()
        setupConstraints()
    }

    private func setupViews() {
        view.addSubview(loginTextField)
        view.addSubview(passwordTextField)
        view.addSubview(loginButton)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([

            loginTextField.centerYAnchor.constraint(
                equalTo: view.centerYAnchor,
                constant: -80
            ),
            loginTextField.leadingAnchor.constraint(
                equalTo: view.leadingAnchor,
                constant: 20
            ),
            loginTextField.trailingAnchor.constraint(
                equalTo: view.trailingAnchor,
                constant: -20
            ),
            loginTextField.heightAnchor.constraint(
                equalToConstant: 50
            ),

            passwordTextField.topAnchor.constraint(
                equalTo: loginTextField.bottomAnchor,
                constant: 16
            ),
            passwordTextField.leadingAnchor.constraint(
                equalTo: loginTextField.leadingAnchor
            ),
            passwordTextField.trailingAnchor.constraint(
                equalTo: loginTextField.trailingAnchor
            ),
            passwordTextField.heightAnchor.constraint(
                equalToConstant: 50
            ),

            loginButton.topAnchor.constraint(
                equalTo: passwordTextField.bottomAnchor,
                constant: 16
            ),
            loginButton.leadingAnchor.constraint(
                equalTo: loginTextField.leadingAnchor
            ),
            loginButton.trailingAnchor.constraint(
                equalTo: loginTextField.trailingAnchor
            ),
            loginButton.heightAnchor.constraint(
                equalToConstant: 50
            )
        ])
    }
    
    @objc private func loginButtonTapped() {

        guard let login = loginTextField.text,
              !login.isEmpty else {
            showError(message: "Введите логин")
            return
        }

        guard let password = passwordTextField.text,
              !password.isEmpty else {
            showError(message: "Введите пароль")
            return
        }

        guard let loginDelegate = loginDelegate else {
            showError(message: "Сервис проверки не подключён")
            return
        }

        guard loginDelegate.check(
            login: login,
            password: password
        ) else {
            showError(message: "Неверный логин или пароль")
            return
        }

        guard let user = userService.getUser(login: login) else {
            showError(message: "Пользователь не найден")
            return
        }

        let profileViewController = ProfileViewController(user: user)
        profileViewController.title = "Профиль"

        navigationController?.pushViewController(
            profileViewController,
            animated: true
        )
    }

    
    private func showError(message: String) {
        let alert = UIAlertController(
            title: "Ошибка",
            message: message,
            preferredStyle: .alert
        )

        alert.addAction(
            UIAlertAction(title: "OK", style: .default)
        )

        present(alert, animated: true)
    }

}
