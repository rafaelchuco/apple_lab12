import Foundation
import Combine

// Clase ViewModel que se puede observar desde una vista SwiftUI.
final class ViewModel: ObservableObject {
    let model = Model()
}
