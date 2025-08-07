import SwiftUI

struct NewItemView: View {
    
    @StateObject private var viewModel = NewItemViewViewModel()
    @Binding var newItemPresented: Bool
    
    private let primaryColor = Color("AppPrimaryColor")
    
    var body: some View {
        NavigationView {
            VStack(spacing: 32) {
                
                // Başlık
                Text("Yeni Görev")
                    .font(.system(size: 34, weight: .bold, design: .rounded))
                    .foregroundColor(primaryColor)
                    .padding(.top, 40)
                
                VStack(spacing: 24) {
                    // Görev Başlığı alanı
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Görev Başlığı")
                            .font(.system(size: 16, weight: .semibold, design: .rounded))
                            .foregroundColor(.secondary)
                        TextField("Görev Başlığı", text: $viewModel.title)
                            .padding()
                            .background(Color(UIColor.secondarySystemBackground))
                            .cornerRadius(12)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(viewModel.title.isEmpty ? Color.red.opacity(0.7) : Color.clear, lineWidth: 1.5)
                            )
                            .textInputAutocapitalization(.sentences)
                            .disableAutocorrection(false)
                    }
                    
                    // Bitiş Tarihi Picker
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Bitiş Tarihi")
                            .font(.system(size: 16, weight: .semibold, design: .rounded))
                            .foregroundColor(.secondary)
                        DatePicker(
                            "",
                            selection: $viewModel.dueDate,
                            in: Date()...,
                            displayedComponents: [.date, .hourAndMinute]
                        )
                        .datePickerStyle(.compact)
                        .labelsHidden()
                        .padding()
                        .background(Color(UIColor.secondarySystemBackground))
                        .cornerRadius(12)
                    }
                }
                .padding()
                .background(Color(UIColor.systemBackground))
                .cornerRadius(20)
                .shadow(color: primaryColor.opacity(0.15), radius: 10, x: 0, y: 5)
                .padding(.horizontal, 24)
                
                // Kaydet Butonu
                Button {
                    if viewModel.canSave {
                        viewModel.save()
                        newItemPresented = false
                    } else {
                        viewModel.showAlert = true
                    }
                } label: {
                    Text("Oluştur")
                        .font(.system(size: 18, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(
                            LinearGradient(
                                colors: viewModel.canSave
                                ? [primaryColor, primaryColor.opacity(0.8)]
                                : [Color.gray.opacity(0.5), Color.gray.opacity(0.3)],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(30)
                        .shadow(color: viewModel.canSave ? primaryColor.opacity(0.5) : Color.clear, radius: 8, x: 0, y: 4)
                }
                .disabled(!viewModel.canSave)
                .padding(.horizontal, 24)
                
                Spacer()
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("İptal") {
                        newItemPresented = false
                    }
                    .foregroundColor(primaryColor)
                }
            }
            .alert(isPresented: $viewModel.showAlert) {
                Alert(
                    title: Text("Hata"),
                    message: Text("Lütfen görev başlığını giriniz ve bitiş tarihini bugün veya ileri bir tarih olarak seçiniz."),
                    dismissButton: .default(Text("Tamam"))
                )
            }
            .background(
                LinearGradient(
                    colors: [primaryColor.opacity(0.1), Color(UIColor.systemGroupedBackground)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
            )
        }
    }
}

#Preview {
    NewItemView(newItemPresented: .constant(true))
}
