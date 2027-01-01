import UIKit

final class AppCoordinator: Coordinatable {

    // MARK: - Properties

    private(set) var childCoordinators: [Coordinatable] = []

    private let tabBarController = UITabBarController()

    // MARK: - Start

    func start() -> UIViewController {

        let feedCoordinator = FeedCoordinator()

        let profileCoordinator = ProfileCoordinator()

        addChildCoordinator(feedCoordinator)
        addChildCoordinator(profileCoordinator)

        tabBarController.viewControllers = [
            feedCoordinator.start(),
            profileCoordinator.start()
        ]

        UITabBar.appearance().backgroundColor = .systemBlue

        return tabBarController
    }

    // MARK: - Child Coordinators

    func addChildCoordinator(_ coordinator: Coordinatable) {

        guard !childCoordinators.contains(
            where: { $0 === coordinator }
        ) else {
            return
        }

        childCoordinators.append(coordinator)
    }

    func removeChildCoordinator(_ coordinator: Coordinatable) {

        childCoordinators.removeAll {
            $0 === coordinator
        }
    }
}
