import SwiftUI

struct ContactList: View {
    @EnvironmentObject private var viewModel: ViewModel

    var body: some View {
        NavigationView {
            List(viewModel.model.contacts) { contact in
                VStack(alignment: .leading, spacing: 6) {
                    Text(contact.name)
                        .font(.headline)
                        .foregroundColor(.blue)

                    Text(contact.email)
                        .font(.subheadline)
                        .foregroundColor(.gray)

                    Text(contact.phone)
                        .font(.subheadline)
                        .foregroundColor(.green)
                }
                .padding(.vertical, 8)
            }
            .navigationTitle("Lista de Contactos")
        }
    }
}

#Preview {
    ContactList()
        .environmentObject(ViewModel())
}
