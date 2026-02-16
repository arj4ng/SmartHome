//
//  SmartHome/Views/SmartHomeView.swift
//  SmartHome
//
//  Created by Arjang Khademi on 09.02.2026
/*
  ╔════════════════════════════════════════════════════════╗
  ║  █████╗ ██████╗      ██╗ ██╗  ██╗ ███╗   ██╗  ██████╗  ║
  ║ ██╔══██╗██╔══██╗     ██║ ██║  ██║ ████╗  ██║ ██╔════╝  ║
  ║ ███████║██████╔╝     ██║ ███████║ ██╔██╗ ██║ ██║  ███╗ ║
  ║ ██╔══██║██╔══██╗██   ██║ ╚════██║ ██║╚██╗██║ ██║   ██║ ║
  ║ ██║  ██║██║  ██║╚█████╔╝      ██║ ██║ ╚████║ ╚██████╔╝ ║
  ║ ╚═╝  ╚═╝╚═╝  ╚═╝ ╚════╝       ╚═╝ ╚═╝  ╚═══╝  ╚═════╝  ║
  ╚═════════════════════════════════════════ [ DEV TAG ] ══╝
*/

import SwiftUI

// MARK: ╔══ [ SmartHome ] ═══╗
// MARK: ║   SmartHomeView    ║
// MARK: ╚════════════════════╝
//
// MARK: ╔═══[ TASK #286 – Textfeld mit State ]═════╗
// MARK: ║ Eingabe erfassen und per Button anzeigen ║
// MARK: ╚══════════════════════════════════════════╝

struct SmartHomeView: View {
    // State für die aktuelle Eingabe im Textfeld
    @State private var inputText: String = ""
    // State für den Text, der nach Button-Klick angezeigt wird
    @State private var displayedText: String = ""

    var body: some View {
        VStack(spacing: 16) {
            // Titel der Ansicht
            Text("Smart Home")
                .font(.largeTitle.bold())

            // Eingabefeld für beliebigen Nutzertext
            TextField("Text eingeben", text: $inputText)
                .textFieldStyle(.roundedBorder)

            // Übernimmt die aktuelle Eingabe in den Anzeige-State
            Button("Hinzufügen") {
                displayedText = inputText
            }
            .buttonStyle(.borderedProminent)

            // Zeigt den zuletzt übernommenen Text unter dem Button
            Text(displayedText)
                .foregroundStyle(.secondary)
        }
        // Innenabstand für die gesamte Task-UI
        .padding()
    }
}

#Preview {
    SmartHomeView()
}
