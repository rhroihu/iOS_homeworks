import UIKit

final class ProfileCoordinator: Coordinatable {

    // MARK: - Properties

    private let navigationController = UINavigationController()

    // MARK: - Start

    func start() -> UIViewController {

        let userService: UserService

        #if DEBUG

        userService = TestUserService()

        #else

        let user = User(
            login: "vyacheslav",
            fullName: "Вячеслав",
            avatar: UIImage(named: "userAvatar") ?? UIImage(),
            status: "Изучаю Swift"
        )

        userService = CurrentUserService(user: user)

        #endif

        let loginViewController = LoginViewController(
            userService: userService
        )

        let loginFactory: LoginFactory = MyLoginFactory()

        loginViewController.loginDelegate =
            loginFactory.makeLoginInspector()

        loginViewController.onLoginSuccess = { [weak self] user in

            self?.showProfile(user: user)
        }

        navigationController.tabBarItem = UITabBarItem(
            title: "Профиль",
            image: UIImage(systemName: "person.circle"),
            tag: 1
        )

        navigationController.setViewControllers(
            [loginViewController],
            animated: false
        )

        return navigationController
    }

    // MARK: - Navigation

    private func showProfile(user: User) {

        let profileViewController = ProfileViewController(
            user: user
        )

        profileViewController.title = "Профиль"

        profileViewController.onOpenPhotos = { [weak self] in

            self?.showPhotos()
        }

        navigationController.pushViewController(
            profileViewController,
            animated: true
        )
    }

    private func showPhotos() {

        let photosViewController = PhotosViewController()

        navigationController.pushViewController(
            photosViewController,
            animated: true
        )
    }
}
