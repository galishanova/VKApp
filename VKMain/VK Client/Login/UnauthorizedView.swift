import SwiftUI

struct UnauthorizedView: View {

    let onLogin: () -> Void

    @State
    private var showWebView = false

    var body: some View {
        NavigationView {
            ZStack {
                Color.gray
                    .ignoresSafeArea()

                VStack(spacing: 40) {
                    Image("vk_logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 70, height: 70)

                    Button {
                        showWebView = true
                    } label: {
                        Text("Войти в аккаунт")
                            .frame(width: 200, height: 48)
                            .background(.green)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                            .font(.system(size: 17, weight: .bold))
                    }
                }

                NavigationLink(
                    destination: LoginWebView(
                        session: Session.shared
                    ) {
                        onLogin()
                    },
                    isActive: $showWebView
                ) {
                    EmptyView()
                }
                .ignoresSafeArea()
            }
        }
    }
}
