import SwiftUI

struct MainView: View {
    
    @StateObject var viewModel = MainViewViewModel()
    
    private let primaryColor = Color("AppPrimaryColor")
    
    var body: some View {
        ZStack {
            // Yumuşak ve modern gradient arka plan
            LinearGradient(
                colors: [primaryColor.opacity(0.4), primaryColor.opacity(0.1), Color(UIColor.systemBackground)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            if viewModel.isSignedIn, !viewModel.currentUserId.isEmpty {
                accountView
                    .transition(.opacity.combined(with: .scale))
            } else {
                LoginView()
                    .transition(.opacity.combined(with: .scale))
            }
        }
        .animation(.easeInOut(duration: 0.3), value: viewModel.isSignedIn)
    }
    
    @ViewBuilder
    var accountView: some View {
        TabView {
            ToDoListView(userId: viewModel.currentUserId)
                .tabItem {
                    Label("Görevler", systemImage: "checkmark.circle.fill")
                }
            
            ProfileView()
                .tabItem {
                    Label("Hesabım", systemImage: "person.crop.circle.fill")
                }
        }
        // Tab bar arka planını hafif opak beyaz yapalım, şık ve okunabilir
        .background(
            Color(UIColor.systemBackground)
                .opacity(0.95)
                .ignoresSafeArea(edges: .bottom)
        )
        .accentColor(primaryColor)
    }
}

#Preview {
    MainView()
}
