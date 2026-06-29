import SwiftUI
import WebKit

struct LoginWebView: UIViewRepresentable {

    var session: Session

    var onLogin: (() -> Void)?

    // MARK: - UIViewRepresentable

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView()
        webView.navigationDelegate = context.coordinator

        var components = URLComponents()
        components.scheme = "https"
        components.host = "oauth.vk.com"
        components.path = "/authorize"

        components.queryItems = [
            URLQueryItem(name: "client_id", value: "7812244"),
            URLQueryItem(name: "redirect_uri", value: "https://oauth.vk.com/blank.html"), /// переход на страницу после авторизации
            URLQueryItem(name: "display", value: "mobile"), /// авторизация для моб устройств
            URLQueryItem(name: "scope", value: "270342"), /// битовая маска: друзья, группы, фотографии, стена,
            URLQueryItem(name: "scope", value: "offline"), /// срок действия токена
            URLQueryItem(name: "response_type", value: "token"),
            URLQueryItem(name: "v", value: "5.92")
        ]

        if let url = components.url {
            webView.load(URLRequest(url: url))
        }

        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}

    // MARK: - Coordinator

    final class Coordinator: NSObject, WKNavigationDelegate {

        let parent: LoginWebView

        init(
            _ parent: LoginWebView
        ) {
            self.parent = parent
        }

        // MARK: - WKNavigationDelegate

        func webView(
            _ webView: WKWebView,
            decidePolicyFor navigationResponse: WKNavigationResponse,
            decisionHandler: @escaping (WKNavigationResponsePolicy) -> Void
        ) {

            guard let url = navigationResponse.response.url,
                  url.path == "/blank.html",
                  let fragment = url.fragment else {
                decisionHandler(.allow)
                return
            }

            let params = fragment
                .components(separatedBy: "&")
                .reduce(into: [String: String]()) { result, item in
                    let pair = item.components(separatedBy: "=")

                    guard pair.count == 2 else { return }

                    result[pair[0]] = pair[1]
                }

            guard let token = params["access_token"],
                  let userIdString = params["user_id"],
                  let userId = Int(userIdString) else {
                decisionHandler(.allow)
                return
            }

            parent.session.token = token
            parent.session.userID = userId

            parent.onLogin?()

            decisionHandler(.cancel)
        }
    }
}
