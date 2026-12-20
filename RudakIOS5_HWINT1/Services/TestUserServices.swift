import UIKit

class TestUserService: UserService {

    private let user = User(
        login: "test",
        fullName: "Тестовый пользователь",
        avatar: UIImage(named: "testAvatar") ?? UIImage(),
        status: "Тестирование приложения"
    )

    func getUser(login: String) -> User? {
        if login == user.login {
            return user
        } else {
            return nil
        }
    }
}

