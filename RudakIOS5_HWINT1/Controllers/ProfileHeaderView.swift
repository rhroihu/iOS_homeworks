import UIKit

class ProfileHeaderView: UIView {
    
    let avatarImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(systemName: "person.circle.fill")
        imageView.tintColor = .gray
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 40
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    } ()
    
    let fullNameLabel: UILabel = {
        let label = UILabel()
        label.text = "Имя фамилия"
        label.font = .boldSystemFont(ofSize: 20)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    } ()
    
    let loginLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14)
        label.textColor = .gray
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    let statusLabel: UILabel = {
        let label = UILabel()
        label.text = "Статус"
        label.font = .systemFont(ofSize: 16)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    } ()
    
    let statusTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Введите новый статус"
        textField.borderStyle = .roundedRect
        textField.translatesAutoresizingMaskIntoConstraints = false
        return textField
    } ()
    
    let setStatusButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Установить статус", for: .normal)
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 5
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    } ()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        setupViews()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(with user: User) {
        fullNameLabel.text = user.fullName
        avatarImageView.image = user.avatar
        statusLabel.text = user.status
        loginLabel.text = "@\(user.login)"
    }

    
    private func setupViews() {
        backgroundColor = .white
        
        addSubview(avatarImageView)
        addSubview(fullNameLabel)
        addSubview(statusLabel)
        addSubview(statusTextField)
        addSubview(setStatusButton)
        addSubview(loginLabel)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            avatarImageView.topAnchor.constraint(equalTo: topAnchor, constant: 20),
            avatarImageView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            avatarImageView.widthAnchor.constraint(equalToConstant: 100),
            avatarImageView.heightAnchor.constraint(equalToConstant: 100),
            
            fullNameLabel.leadingAnchor.constraint(equalTo: avatarImageView.trailingAnchor, constant: 20),
            fullNameLabel.centerYAnchor.constraint(equalTo: avatarImageView.centerYAnchor),
            
            loginLabel.topAnchor.constraint(
                equalTo: fullNameLabel.bottomAnchor,
                constant: 5
            ),
            loginLabel.leadingAnchor.constraint(
                equalTo: fullNameLabel.leadingAnchor
            ),
            loginLabel.trailingAnchor.constraint(
                equalTo: trailingAnchor,
                constant: -20
            ),
            fullNameLabel.trailingAnchor.constraint(
                equalTo: trailingAnchor,
                constant: -20
            ),

            
            statusLabel.topAnchor.constraint(equalTo: avatarImageView.bottomAnchor, constant: 20),
            statusLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            
            statusTextField.leadingAnchor.constraint(equalTo: statusLabel.trailingAnchor, constant: 10),
            statusTextField.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            statusTextField.centerYAnchor.constraint(equalTo: statusLabel.centerYAnchor),
            
            setStatusButton.topAnchor.constraint(equalTo: statusTextField.bottomAnchor, constant: 15),
            setStatusButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -15),
            setStatusButton.widthAnchor.constraint(equalToConstant: 150),
            setStatusButton.heightAnchor.constraint(equalToConstant: 30)
        ])
    }
}
