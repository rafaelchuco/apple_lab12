//
//  ContentView.swift
//  apple_lab12_01
//
//  Created by Rafael Diego Chuco Yantas on 1/06/26.
//

import SwiftUI
import Combine

class BadCounter: ObservableObject {
    var count = 0
}

class GoodCounter: ObservableObject {
    @Published var count = 0
}

struct ContentView: View {
    var body: some View {
        ExamplePublishedView()
    }
}

struct ExamplePublishedView: View {
    @StateObject private var badCounter = BadCounter()
    @StateObject private var goodCounter = GoodCounter()

    var body: some View {
        VStack(spacing: 28) {
            VStack(spacing: 12) {
                Text("Sin @Published")
                    .font(.headline)

                Text("Count: \(badCounter.count)")
                    .font(.title2)

                Button("Add") {
                    badCounter.count += 1
                }
                .buttonStyle(.bordered)
            }

            Divider()

            VStack(spacing: 12) {
                Text("Con @Published")
                    .font(.headline)

                Text("Count: \(goodCounter.count)")
                    .font(.title2)

                Button("Add") {
                    goodCounter.count += 1
                }
                .buttonStyle(.borderedProminent)
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
