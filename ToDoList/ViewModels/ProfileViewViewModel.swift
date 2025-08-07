import FirebaseAuth
import FirebaseFirestore
import Foundation

class ProfileViewViewModel: ObservableObject {
    @Published var user: User?
    @Published var errorMessage: String?
    
    init() {
        fetchUser()
    }
    
    func fetchUser() {
        guard let userId = Auth.auth().currentUser?.uid else {
            errorMessage = "Kullanıcı oturumu bulunamadı."
            return
        }
        
        let db = Firestore.firestore()
        db.collection("users").document(userId).getDocument { [weak self] snapshot, error in
            guard let self = self else { return }
            
            if let error = error {
                DispatchQueue.main.async {
                    self.errorMessage = "Veri alınırken hata oluştu: \(error.localizedDescription)"
                }
                return
            }
            
            guard let snapshot = snapshot, snapshot.exists, let data = snapshot.data() else {
                DispatchQueue.main.async {
                    self.errorMessage = "Kullanıcı verisi bulunamadı."
                    self.logOut()
                }
                return
            }
            
            DispatchQueue.main.async {
                self.user = User(
                    id: data["id"] as? String ?? "",
                    name: data["name"] as? String ?? "",
                    email: data["email"] as? String ?? "",
                    joined: data["joined"] as? TimeInterval ?? 0
                )
                self.errorMessage = nil
            }
        }
    }
    
    func logOut() {
        do {
            try Auth.auth().signOut()
            DispatchQueue.main.async {
                NotificationCenter.default.post(name: Notification.Name("UserDidLogout"), object: nil)
            }
        } catch {
            DispatchQueue.main.async {
                self.errorMessage = "Çıkış yaparken hata oluştu: \(error.localizedDescription)"
            }
        }
    }
}
