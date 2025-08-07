import FirebaseAuth
import FirebaseFirestore
import Foundation

class NewItemViewViewModel: ObservableObject {
    @Published var title = ""
    @Published var dueDate = Date()
    @Published var showAlert = false
    @Published var errorMessage: String?

    private let db = Firestore.firestore()

    var canSave: Bool {
        // Başlık boş olmamalı ve tarih bugün veya sonrası olmalı (günün başından itibaren)
        !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        dueDate >= Calendar.current.startOfDay(for: Date())
    }
    
    func save(completion: ((Bool) -> Void)? = nil) {
        guard canSave else {
            errorMessage = "Lütfen geçerli bir başlık ve bugünden ileri bir tarih seçiniz."
            showAlert = true
            completion?(false)
            return
        }

        guard let uId = Auth.auth().currentUser?.uid else {
            errorMessage = "Kullanıcı bulunamadı. Lütfen tekrar giriş yapınız."
            showAlert = true
            completion?(false)
            return
        }

        let newId = UUID().uuidString
        let newItem = ToDoListItem(
            id: newId,
            title: title.trimmingCharacters(in: .whitespacesAndNewlines),
            dueDate: dueDate.timeIntervalSince1970,
            createdDate: Date().timeIntervalSince1970,
            isDone: false
        )

        db.collection("users")
            .document(uId)
            .collection("todos")
            .document(newId)
            .setData(newItem.asDictionary()) { [weak self] error in
                DispatchQueue.main.async {
                    if let error = error {
                        self?.errorMessage = "Görev kaydedilirken hata oluştu: \(error.localizedDescription)"
                        self?.showAlert = true
                        completion?(false)
                    } else {
                        completion?(true)
                    }
                }
            }
    }
}

