import SwiftUI

struct RegisterView: View {
    @StateObject private var viewModel = RegisterViewViewModel()
    @Environment(\.dismiss) private var dismiss
    @StateObject private var keyboard = KeyboardResponder()
    
    enum Field: Hashable {
        case name, email, password
    }
    
    @FocusState private var focusedField: Field?
    
    var body: some View {
        ZStack {
            Color(.systemGroupedBackground)
                .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 0) {
                    Text("Kayıt Ol")
                        .font(.largeTitle)
                        .bold()
                        .padding(.top, 40)
                    
                    if let errorMessage = viewModel.errorMessage {
                        Text(errorMessage)
                            .foregroundColor(.red)
                            .padding()
                    }
                    
                    VStack(spacing: 20) {
                        // Name Field
                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                Image(systemName: "person")
                                    .foregroundColor(.secondary)
                                    .frame(width: 20)
                                Text("Tam İsim")
                                    .font(.subheadline.weight(.medium))
                                    .foregroundColor(.secondary)
                                Spacer()
                            }
                            
                            TextField("Adınızı girin", text: $viewModel.name)
                                .textFieldStyle(.plain)
                                .autocorrectionDisabled()
                                .textContentType(.name)
                                .padding()
                                .background(.background)
                                .cornerRadius(12)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(viewModel.name.isEmpty ? .gray.opacity(0.2) : .accentColor.opacity(0.5), lineWidth: 1)
                                )
                                .shadow(color: .black.opacity(0.05), radius: 2, x: 0, y: 2)
                                .animation(.easeInOut(duration: 0.2), value: viewModel.name.isEmpty)
                                .focused($focusedField, equals: .name)
                                .submitLabel(.next)
                                .onSubmit {
                                    focusedField = .email
                                }
                        }
                        .padding(.horizontal, 24)
                        
                        // Email Field
                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                Image(systemName: "envelope")
                                    .foregroundColor(.secondary)
                                    .frame(width: 20)
                                Text("E-Posta")
                                    .font(.subheadline.weight(.medium))
                                    .foregroundColor(.secondary)
                                Spacer()
                            }
                            
                            TextField("email@example.com", text: $viewModel.email)
                                .textFieldStyle(.plain)
                                .textInputAutocapitalization(.never)
                                .autocorrectionDisabled()
                                .keyboardType(.emailAddress)
                                .textContentType(.emailAddress)
                                .padding()
                                .background(.background)
                                .cornerRadius(12)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(viewModel.email.isEmpty ? .gray.opacity(0.2) : .accentColor.opacity(0.5), lineWidth: 1)
                                )
                                .shadow(color: .black.opacity(0.05), radius: 2, x: 0, y: 2)
                                .animation(.easeInOut(duration: 0.2), value: viewModel.email.isEmpty)
                                .focused($focusedField, equals: .email)
                                .submitLabel(.next)
                                .onSubmit {
                                    focusedField = .password
                                }
                        }
                        .padding(.horizontal, 24)
                        
                        // Password Field
                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                Image(systemName: "lock")
                                    .foregroundColor(.secondary)
                                    .frame(width: 20)
                                Text("Şifre")
                                    .font(.subheadline.weight(.medium))
                                    .foregroundColor(.secondary)
                                Spacer()
                            }
                            
                            SecureField("Şifrenizi girin", text: $viewModel.password)
                                .textFieldStyle(.plain)
                                .textContentType(.newPassword)
                                .padding()
                                .background(.background)
                                .cornerRadius(12)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(viewModel.password.isEmpty ? .gray.opacity(0.2) : .accentColor.opacity(0.5), lineWidth: 1)
                                )
                                .shadow(color: .black.opacity(0.05), radius: 2, x: 0, y: 2)
                                .animation(.easeInOut(duration: 0.2), value: viewModel.password.isEmpty)
                                .focused($focusedField, equals: .password)
                                .submitLabel(.done)
                                .onSubmit {
                                    focusedField = nil
                                }
                            
                            if !viewModel.password.isEmpty {
                                PasswordStrengthView(password: viewModel.password)
                                    .transition(.opacity.combined(with: .slide))
                            }
                        }
                        .padding(.horizontal, 24)
                        
                        // Register Button
                        Button {
                            viewModel.register()
                        } label: {
                            Text("Kayıt Ol")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color("AppPrimaryColor"))
                                .foregroundColor(.white)
                                .font(.headline)
                                .cornerRadius(12)
                                .padding(.horizontal, 24)
                        }
                        .padding(.top, 20)
                    }
                    
                    Spacer(minLength: 50)
                }
                .padding(.bottom, keyboard.currentHeight)
                .animation(.easeOut(duration: 0.25), value: keyboard.currentHeight)
                .padding(.bottom, 30)
            }
        }
    }
}

struct RegisterView_Previews: PreviewProvider {
    static var previews: some View {
        RegisterView()
            .preferredColorScheme(.light)
        RegisterView()
            .preferredColorScheme(.dark)
    }
}
