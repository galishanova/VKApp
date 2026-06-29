import UIKit

enum SceneFactory {

    static func makeMainTabBar() -> MainTabBar {
        UIStoryboard(name: "Main", bundle: nil)
            .instantiateViewController(
                identifier: "MainView"
            ) as! MainTabBar
    }
}
