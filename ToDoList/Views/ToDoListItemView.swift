import SwiftUI

struct ToDoListItemView: View {
    @State var item: ToDoListItem
    @StateObject var viewModel = ToDoListItemViewViewModel()
    
    var body: some View {
        HStack(spacing: 16) {
            Button {
                toggleDone()
            } label: {
                Image(systemName: item.isDone ? "checkmark.circle.fill" : "circle")
                    .font(.system(size: 24, weight: .semibold))
                    .foregroundStyle(item.isDone ? .green : .gray.opacity(0.5))
                    .scaleEffect(item.isDone ? 1.05 : 1.0)
                    .animation(.spring(response: 0.3, dampingFraction: 0.7), value: item.isDone)
            }
            .buttonStyle(.plain)
            
            VStack(alignment: .leading, spacing: 6) {
                Text(item.title)
                    .font(.title3.weight(.semibold))
                    .foregroundColor(item.isDone ? .gray.opacity(0.8) : .primary)
                    .strikethrough(item.isDone, color: .gray.opacity(0.7))
                
                Text(Date(timeIntervalSince1970: item.dueDate), format: .dateTime.month(.abbreviated).day().hour().minute())
                    .font(.subheadline)
                    .foregroundColor(.secondary.opacity(0.9))
            }
            
            Spacer()
            
            Circle()
                .fill(priorityColor)
                .frame(width: 8, height: 8)
                .padding(.trailing, 8)
        }
        .padding(.vertical, 12)
        .padding(.horizontal, 16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(.ultraThinMaterial)
                .shadow(color: .black.opacity(0.05), radius: 4, x: 0, y: 2)
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.primary.opacity(0.1), lineWidth: 1)
                )
        )
        .contentShape(Rectangle())
        .contextMenu {
            Button {
                toggleDone()
            } label: {
                Label(item.isDone ? "Mark as Incomplete" : "Mark as Done", systemImage: item.isDone ? "circle" : "checkmark.circle")
            }
        }
    }
    
    private func toggleDone() {
        withAnimation(.easeInOut(duration: 0.25)) {
            item.isDone.toggle()
            viewModel.toggleIsDone(item: item)
        }
    }
    
    private var priorityColor: Color {
        .blue.opacity(0.6)
    }
}
