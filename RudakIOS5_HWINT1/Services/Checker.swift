import Foundation

final class Checker {

    static let shared = Checker()
    
    #if DEBUG
    private let login: String = "test"
    #else
    private let login: String = "vyacheslav"
    #endif

    private let password: String = "123456"

    private init() {}
    
    func check(login: String, password: String) -> Bool {
        return self.login == login && self.password == password
    }
}

