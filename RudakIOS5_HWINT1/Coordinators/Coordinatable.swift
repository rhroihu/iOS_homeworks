import UIKit

protocol Coordinatable: AnyObject {

    var childCoordinators: [Coordinatable] { get }

    func start() -> UIViewController

    func addChildCoordinator(_ coordinator: Coordinatable)

    func removeChildCoordinator(_ coordinator: Coordinatable)
}

// MARK: - Default Implementation

extension Coordinatable {

    var childCoordinators: [Coordinatable] {
        return []
    }

    func addChildCoordinator(_ coordinator: Coordinatable) {}

    func removeChildCoordinator(_ coordinator: Coordinatable) {}
}
