import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?


    func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {
        
        guard let windowScene = scene as? UIWindowScene else { return }
        
        let window = UIWindow(windowScene: windowScene)
        
        window.rootViewController = createTabBarController()
        
        self.window = window
        window.makeKeyAndVisible()
        
        func createTabBarController() -> UITabBarController {
            let tabBarController = UITabBarController()
            tabBarController.viewControllers = [createFeedViewController(), createProfileViewController()]
            UITabBar.appearance().backgroundColor = .systemBlue
            return tabBarController
        }
        
        func createFeedViewController() -> UINavigationController {

            let model = FeedModel()

            let viewModel = FeedViewModel(model: model)

            let feedViewController = FeedViewController(
                output: viewModel
            )

            feedViewController.title = "Лента"

            feedViewController.tabBarItem = UITabBarItem(
                title: "Лента",
                image: UIImage(systemName: "doc.richtext"),
                tag: 0
            )

            return UINavigationController(rootViewController: feedViewController)
        }

        
        func createProfileViewController() -> UINavigationController {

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

            let navigationController = UINavigationController(
                rootViewController: loginViewController
            )

            navigationController.tabBarItem = UITabBarItem(
                title: "Профиль",
                image: UIImage(systemName: "person.circle"),
                tag: 1
            )

            return navigationController
        }
     
    }

    func sceneDidDisconnect(_ scene: UIScene) {
    }

    func sceneDidBecomeActive(_ scene: UIScene) {
    }

    func sceneWillResignActive(_ scene: UIScene) {
    }

    func sceneWillEnterForeground(_ scene: UIScene) {
    }

    func sceneDidEnterBackground(_ scene: UIScene) {
    }
    


}

