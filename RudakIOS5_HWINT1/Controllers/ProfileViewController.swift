import UIKit

class ProfileViewController: UIViewController {
    
    private let user: User
    
    private let profileHeaderView = ProfileHeaderView()
    
    private lazy var editProfileButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Редактировать профиль", for: .normal)
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 10
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    } ()
    
    init(user: User) {
        self.user = user
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }


    override func viewDidLoad() {

        super.viewDidLoad()
        
        #if DEBUG
        view.backgroundColor = .lightGray
        #else
        view.backgroundColor = .systemGreen
        #endif
        
        setupViews()
        setupConstraints()
        profileHeaderView.configure(with: user)
        
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            title: "Фотографии",
            style: .plain,
            target: self,
            action: #selector(openPhotos)
        )

    }
    
    @objc private func openPhotos() {

        let photosViewController = PhotosViewController()

        navigationController?.pushViewController(
            photosViewController,
            animated: true
        )
    }
    
    private func setupViews() {
        view.addSubview(profileHeaderView)
        view.addSubview(editProfileButton)
    }
    
    private func setupConstraints() {
        profileHeaderView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            profileHeaderView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            profileHeaderView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            profileHeaderView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            profileHeaderView.heightAnchor.constraint(equalToConstant: 220),
            
            editProfileButton.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            editProfileButton.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            editProfileButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            editProfileButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
}
