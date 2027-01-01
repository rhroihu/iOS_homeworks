import UIKit

final class FeedCoordinator: Coordinatable {

    // MARK: - Properties

    private let navigationController = UINavigationController()

    // MARK: - Start

    func start() -> UIViewController {

        let model = FeedModel()

        let viewModel = FeedViewModel(model: model)

        let feedViewController = FeedViewController(
            output: viewModel
        )

        viewModel.onOpenPost = { [weak self] title in

            self?.showPost(title: title)
        }

        feedViewController.title = "Лента"

        navigationController.tabBarItem = UITabBarItem(
            title: "Лента",
            image: UIImage(systemName: "doc.richtext"),
            tag: 0
        )

        navigationController.setViewControllers(
            [feedViewController],
            animated: false
        )

        return navigationController
    }

    // MARK: - Navigation

    private func showPost(title: String) {

        let postViewController = PostViewController()

        postViewController.titlePost = title

        postViewController.onOpenInfo = { [weak self] in

            self?.showInfo()
        }

        navigationController.pushViewController(
            postViewController,
            animated: true
        )
    }

    private func showInfo() {

        let infoViewController = InfoViewController()

        infoViewController.modalPresentationStyle = .pageSheet

        navigationController.present(
            infoViewController,
            animated: true
        )
    }
}
