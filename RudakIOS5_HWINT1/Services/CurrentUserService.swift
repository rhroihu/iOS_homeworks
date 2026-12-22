import Foundation

class CurrentUserService: UserService {
    
    private let user: User
    
    init(user: User) {
        self.user = user
    }
    
    func getUser(login: String) -> User? {
        if login == user.login {
            return user
        } else {
            return nil
        }
    }
}
