import SwiftUI

struct ProfileView: View {
    @StateObject private var viewModel = ProfileViewViewModel()
    @State private var showLogoutConfirmation = false
    
    private let primaryColor = Color("AppPrimaryColor")
    
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    colors: [primaryColor.opacity(0.15), Color(UIColor.systemBackground)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 30) {
                        if let errorMessage = viewModel.errorMessage {
                            Text(errorMessage)
                                .font(.system(size: 14, weight: .medium, design: .rounded))
                                .foregroundColor(.white)
                                .padding(10)
                                .background(Color.red.opacity(0.9))
                                .cornerRadius(12)
                                .padding(.horizontal, 24)
                                .shadow(radius: 6)
                        }
                        
                        if let user = viewModel.user {
                            profile(user: user)
                                .padding(.horizontal, 24)
                                .padding(.top, 40)
                        } else {
                            ProgressView("Profil Yükleniyor...")
                                .progressViewStyle(CircularProgressViewStyle(tint: primaryColor))
                                .padding(.top, 150)
                        }
                    }
                    .padding(.bottom, 50)
                }
            }
            .navigationTitle("Hesabım")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Hesabım")
                        .font(.system(size: 22, weight: .bold, design: .rounded))
                        .foregroundColor(primaryColor)
                }
            }
            .alert("Çıkış Yap", isPresented: $showLogoutConfirmation) {
                Button("İptal", role: .cancel) { }
                Button("Çıkış Yap", role: .destructive) {
                    viewModel.logOut()
                }
            } message: {
                Text("Hesabınızdan çıkış yapmak istediğinize emin misiniz?")
            }
            .onAppear {
                viewModel.fetchUser()
            }
        }
    }
    
    @ViewBuilder
    func profile(user: User) -> some View {
        VStack(spacing: 32) {
            // Şık avatar, gölge ve degrade arka plan
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [primaryColor.opacity(0.4), primaryColor.opacity(0.1)],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .frame(width: 110, height: 110)
                    .shadow(color: primaryColor.opacity(0.3), radius: 8, x: 0, y: 4)
                
                Image(systemName: "person.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 60, height: 60)
                    .foregroundColor(primaryColor)
            }
            
            // Kullanıcı bilgileri kartı - hafif gölge ve köşeler
            VStack(spacing: 20) {
                ProfileInfoRow(title: "İsim", value: user.name)
                Divider()
                ProfileInfoRow(title: "E-Posta", value: user.email)
                Divider()
                ProfileInfoRow(
                    title: "Üyelik Tarihi",
                    value: Date(timeIntervalSince1970: user.joined)
                        .formatted(.dateTime.locale(Locale(identifier: "tr_TR")))
                )
            }
            .padding(24)
            .background(Color(UIColor.secondarySystemBackground))
            .cornerRadius(20)
            .shadow(color: primaryColor.opacity(0.15), radius: 10, x: 0, y: 5)
            
            // Modern çıkış butonu - dolgu, hafif gölge, yuvarlak
            Button {
                showLogoutConfirmation = true
            } label: {
                Text("Çıkış Yap")
                    .font(.system(size: 17, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(
                        LinearGradient(
                            colors: [primaryColor, primaryColor.opacity(0.8)],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(30)
                    .shadow(color: primaryColor.opacity(0.5), radius: 8, x: 0, y: 4)
            }
        }
    }
}

struct ProfileInfoRow: View {
    let title: String
    let value: String
    
    var body: some View {
        HStack {
            Text(title)
                .font(.system(size: 15, weight: .medium, design: .rounded))
                .foregroundColor(.secondary)
            Spacer()
            Text(value)
                .font(.system(size: 15, weight: .semibold, design: .rounded))
                .foregroundColor(.primary)
                .multilineTextAlignment(.trailing)
        }
    }
}

#Preview {
    ProfileView()
}
