import SwiftUI

struct LoginView: View {
    
    @StateObject var viewModel = LoginViewViewModel()
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Header
                HeaderView(
                    title: "Görevler",
                    subtitle: "İşe koyul",
                    angle: 15,
                    background: Color("AppPrimaryColor")
                )
                .padding(.bottom, 32) // Reduced bottom padding for tighter layout
                
                // Form
                VStack(spacing: 16) { // Reduced spacing for a more compact form
                    // Error Message
                    if !viewModel.errorMessage.isEmpty {
                        HStack(alignment: .center, spacing: 8) {
                            Image(systemName: "exclamationmark.triangle.fill")
                                .foregroundColor(.red)
                            Text(viewModel.errorMessage)
                                .font(.system(.subheadline, weight: .medium))
                                .multilineTextAlignment(.leading)
                            Spacer()
                        }
                        .padding()
                        .background(Color.red.opacity(0.15))
                        .cornerRadius(12)
                        .padding(.horizontal, 16) // Unified padding
                        .transition(.opacity.animation(.easeInOut(duration: 0.3)))
                    }
                    
                    // Email Field
                    VStack(alignment: .leading, spacing: 8) {
                        Text("E-Posta")
                            .font(.system(.subheadline, weight: .medium))
                            .foregroundColor(.secondary)
                        
                        TextField("E-Posta adresinizi girin", text: $viewModel.email)
                            .textFieldStyle(PlainTextFieldStyle())
                            .autocapitalization(.none)
                            .keyboardType(.emailAddress)
                            .padding()
                            .background(Color(.systemBackground))
                            .cornerRadius(12)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                            )
                            .shadow(color: .black.opacity(0.05), radius: 2, x: 0, y: 2)
                    }
                    .padding(.horizontal, 16)
                    
                    // Password Field
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Şifre")
                            .font(.system(.subheadline, weight: .medium))
                            .foregroundColor(.secondary)
                        
                        SecureField("Şifrenizi girin", text: $viewModel.password)
                            .textFieldStyle(PlainTextFieldStyle())
                            .padding()
                            .background(Color(.systemBackground))
                            .cornerRadius(12)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                            )
                            .shadow(color: .black.opacity(0.05), radius: 2, x: 0, y: 2)
                    }
                    .padding(.horizontal, 16)
                    
                    // Login Button - Düzeltilmiş boyut
                    TLButton(
                        title: "Giriş Yap",
                        background: Color("AppPrimaryColor")
                    ) {
                        viewModel.login()
                    }
                    .frame(height: 48) // Sadece yükseklik belirtildi
                    .padding(.horizontal, 16) // Yatay padding
                    .padding(.top, 16) // Üst padding
                    .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
                }
                .padding(.horizontal, 8) // Outer padding for the form
                
                Spacer()
                
                // Create Account Section
                VStack(spacing: 12) {
                    Text("Yeni misin?")
                        .font(.system(size: 16, weight: .regular))
                        .foregroundColor(.secondary)
                    
                    NavigationLink(
                        destination: RegisterView(),
                        label: {
                            Text("Hesap oluştur")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(Color("AppPrimaryColor"))
                                .padding(.vertical, 8)
                                .padding(.horizontal, 16)
                        }
                    )
                    .buttonStyle(PlainButtonStyle())
                }
                .padding(.bottom, 32)
            }
            .ignoresSafeArea(.keyboard, edges: .bottom)
            .background(Color(.systemBackground))
            .animation(.easeInOut(duration: 0.3), value: viewModel.errorMessage)
        }
    }
}

#Preview {
    LoginView()
}
