import Foundation

// Clase que contiene la lista de contactos.
class Model {
    var contacts: [Contact]

    init() {
        contacts = [
            Contact(name: "Juan Leon", phone: "939393939", email: "xxxxx@gmail.com"),
            Contact(name: "Jaime Gomez", phone: "93655555", email: "xxxxx@gmail.com"),
            Contact(name: "Jaime Farfan", phone: "93346765", email: "xxxx@gmail.com"),
            Contact(name: "Silvia Montoya", phone: "93346765", email: "xxxx@gmail.com"),
            Contact(name: "Elliot Garamendi", phone: "93346765", email: "xxxx@gmail.com")
        ]
    }
}

// Estructura que representa un contacto individual.
struct Contact: Identifiable {
    let id = UUID()
    let name: String
    let phone: String
    let email: String
}
