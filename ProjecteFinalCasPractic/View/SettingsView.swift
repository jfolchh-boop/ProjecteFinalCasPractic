//
//  SettingsView.swift
//  ProjecteFinalCasPractic
//
//  Created by Josep Folch on 12/12/26.
//

import SwiftUI

struct SettingsView: View {
    @AppStorage("appAppearance") private var appearance = "system"

    var body: some View {
        Form {
            Picker("Aparença", selection: $appearance) {
                Text("Sistema").tag("system")
                Text("Clar").tag("light")
                Text("Fosc").tag("dark")
            }
        }
        .navigationTitle("Preferències")
    }
}
