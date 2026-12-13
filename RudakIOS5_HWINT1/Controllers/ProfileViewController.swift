import UIKit
import SnapKit
import StorageService

final class ProfileViewController: UIViewController {
    
    private let profileHeaderView = ProfileHeaderView()
    
    private let posts: [Post] = [
            Post(
                author: "Автор 1",
                description: "Пост 1",
                image: "mountain",
                likes: 100,
                views: 200
            ),
            Post(
                author: "Автор 2",
                description: "Пост 2",
                image: "sunset",
                likes: 150,
                views: 300
            ),
            Post(
                author: "Автор 3",
                description: "Пост 3",
                image: "mountain",
                likes: 200,
                views: 400
            ),
            Post(
                author: "Автор 4",
                description: "Пост 4",
                image: "sunset",
                likes: 300,
                views: 500
            )
        ]
    
    private lazy var tableView: UITableView = {
            let tableView = UITableView(frame: .zero, style: .plain)
            tableView.register(
                PostTableViewCell.self,
                forCellReuseIdentifier: PostTableViewCell.reuseIdentifier
            )
            tableView.dataSource = self
            tableView.delegate = self
            tableView.rowHeight = UITableView.automaticDimension
            tableView.estimatedRowHeight = 340
            tableView.separatorStyle = .singleLine
            return tableView
        }()

    
    private lazy var editProfileButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Редактировать профиль", for: .normal)
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 10
        return button
    } ()

    override func viewDidLoad() {
        super.viewDidLoad()
        
        #if DEBUG
        view.backgroundColor = .lightGray
        #else
        view.backgroundColor = .systemGreen
        #endif
        
        setupViews()
        setupConstraints()
    }
    
    private func setupViews() {
        view.addSubview(profileHeaderView)
        view.addSubview(tableView)
        view.addSubview(editProfileButton)
    }
    
    private func setupConstraints() {
            profileHeaderView.snp.makeConstraints { make in
                make.top.equalTo(view.safeAreaLayoutGuide.snp.top)
                make.leading.trailing.equalToSuperview()
                make.height.equalTo(220)
            }

            tableView.snp.makeConstraints { make in
                make.top.equalTo(profileHeaderView.snp.bottom)
                make.leading.trailing.equalToSuperview()
                make.bottom.equalTo(editProfileButton.snp.top)
            }

            editProfileButton.snp.makeConstraints { make in
                make.leading.trailing.equalToSuperview()
                make.bottom.equalTo(view.safeAreaLayoutGuide.snp.bottom)
                make.height.equalTo(50)
            }
        }
}

extension ProfileViewController: UITableViewDataSource {
    func tableView(
            _ tableView: UITableView,
            numberOfRowsInSection section: Int
        ) -> Int {
            posts.count
        }

        func tableView(
            _ tableView: UITableView,
            cellForRowAt indexPath: IndexPath
        ) -> UITableViewCell {
            guard let cell = tableView.dequeueReusableCell(
                withIdentifier: PostTableViewCell.reuseIdentifier,
                for: indexPath
            ) as? PostTableViewCell else {
                return UITableViewCell()
            }

            cell.configure(
                with: posts[indexPath.row],
                filterIndex: indexPath.row
            )

            return cell
        }
}

extension ProfileViewController: UITableViewDelegate {}
