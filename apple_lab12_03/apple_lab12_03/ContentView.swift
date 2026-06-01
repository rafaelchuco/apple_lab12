import SwiftUI

// Vista principal que muestra la lista de contactos.
struct ContentView: View {
    @EnvironmentObject private var viewModel: ViewModel

    var body: some View {
        ContactList()
            .environmentObject(viewModel)
    }
}

#Preview {
    ContentView()
        .environmentObject(ViewModel())
}
