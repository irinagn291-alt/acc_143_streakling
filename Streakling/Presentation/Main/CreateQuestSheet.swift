import SwiftUI

struct CreateQuestSheet: View {
    @Binding var questName: String
    let isSaving: Bool
    let errorMessage: String?
    let onSave: () -> Void
    let onCancel: () -> Void

    var body: some View {
        NavigationStack {
            Form {
                Section("Stage Name") {
                    TextField("e.g. \"Reading\"", text: $questName)
                }
                if let errorMessage {
                    Text(errorMessage)
                        .font(.caption)
                        .foregroundStyle(.red)
                }
            }
            .navigationTitle("New Quest")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel", action: onCancel)
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Create", action: onSave)
                        .disabled(questName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || isSaving)
                }
            }
        }
    }
}

#Preview {
    CreateQuestSheet(
        questName: .constant(""),
        isSaving: false,
        errorMessage: nil,
        onSave: {},
        onCancel: {}
    )
}
