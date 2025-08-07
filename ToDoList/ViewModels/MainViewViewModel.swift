import FirebaseAuth
import FirebaseFirestore
import Foundation

class MainViewViewModel: ObservableObject {
    @Published var currentUserId: String = ""
    private var handler: AuthStateDidChangeListenerHandle?
    
    init() {
        handler = Auth.auth().addStateDidChangeListener { [weak self] _, user in
            guard let self = self else { return }
            self.currentUserId = user?.uid ?? ""
            
            if let uid = user?.uid {
                self.checkAndAddWelcomeTask(forUserId: uid)
            }
        }
    }
    
    public var isSignedIn: Bool {
        return Auth.auth().currentUser != nil
    }
    
    private func checkAndAddWelcomeTask(forUserId uId: String) {
        let db = Firestore.firestore()
        let todosRef = db.collection("users").document(uId).collection("todos")
        
        todosRef.getDocuments { snapshot, error in
            if let error = error {
                print("Error fetching todos: \(error.localizedDescription)")
                return
            }
            
            if let snapshot = snapshot, snapshot.documents.isEmpty {
                // Görevler boşsa Hoşgeldiniz görevini ekle
                let welcomeId = UUID().uuidString
                let welcomeTask = ToDoListItem(
                    id: welcomeId,
                    title: "Hoşgeldiniz! Bu sizin ilk göreviniz.",
                    dueDate: Date().addingTimeInterval(86400).timeIntervalSince1970,
                    createdDate: Date().timeIntervalSince1970,
                    isDone: false
                )
                
                todosRef.document(welcomeId).setData(welcomeTask.asDictionary()) { err in
                    if let err = err {
                        print("Error adding welcome task: \(err.localizedDescription)")
                    } else {
                        print("Welcome task added successfully.")
                    }
                }
            }
        }
    }
}
