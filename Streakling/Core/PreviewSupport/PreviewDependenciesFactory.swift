import Foundation
import SwiftData

/// Builds an in-memory `AppDependencies` graph for use in `#Preview` blocks only.
@MainActor
enum PreviewDependenciesFactory {
    static func make() -> AppDependencies {
        let schema = Schema(AppSchema.allModels)
        let configuration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)
        guard let container = try? ModelContainer(for: schema, configurations: [configuration]) else {
            fatalError("Could not create in-memory preview ModelContainer")
        }
        return AppDependencies(modelContext: container.mainContext)
    }
}
