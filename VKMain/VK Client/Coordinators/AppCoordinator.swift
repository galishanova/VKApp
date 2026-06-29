import SwiftUI

final class AppCoordinator {

    private let window: UIWindow
    private let session = Session.shared

    init(
        window: UIWindow
    ) {
        self.window = window
    }

    func start() {
        if session.token.isEmpty {
            showUnauthorized()
        } else {
            showMain()
        }
    }

    // MARK: - Private methods

    private func showUnauthorized() {
        let view = UnauthorizedView(onLogin: { [weak self] in
            self?.showMain()
        })

        let hostingController = UIHostingController(rootView: view)
        window.rootViewController = hostingController
        window.makeKeyAndVisible()
    }

    private func showMain() {
        let tabBar = SceneFactory.makeMainTabBar()
        window.rootViewController = tabBar
        window.makeKeyAndVisible()
    }
}
