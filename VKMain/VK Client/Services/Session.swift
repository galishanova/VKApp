class Session {

    static let shared = Session()
    private let keychain = KeychainService()

    private init() {}

    var token: String {
        get {
            keychain.load(for: Constants.token) ?? ""
        }
        set {
            try? keychain.save(newValue, for: Constants.token)
        }
    }

    var userID: Int = 0
    
    // MARK: - Constants
    
    private enum Constants {
        static let token = "access_token"
    }
}
