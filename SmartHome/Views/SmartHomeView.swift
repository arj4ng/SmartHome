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
//
// MARK: ╔═══[ TASK #289 – Design Anpassungen ]════════╗
// MARK: ║ Gesamtbild durch visuelle Details aufwerten ║
// MARK: ╚═════════════════════════════════════════════╝

struct SmartHomeView: View {
    // State für die aktuelle Eingabe im Textfeld
    @State private var inputText: String = ""
    // State für den Text, der nach Button-Klick angezeigt wird
    @State private var displayedText: String = ""
    // State für das Ein-/Ausblenden der Raumvorschau
    @State private var showRoomPreview: Bool = true

    var body: some View {
        ZStack {
            // Sanfter Hintergrundverlauf für mehr Tiefe
            LinearGradient(
                colors: [Color.blue.opacity(0.12), Color.white, Color.orange.opacity(0.12)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 18) {
                // Titelbereich mit zusätzlicher Unterzeile für visuelle Hierarchie
                VStack(spacing: 4) {
                    Text("Smart Home")
                        .font(.largeTitle.bold())

                    Text("Steuerzentrale")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                // Inhalt in einer Card mit Schatten für bessere Lesbarkeit
                VStack(spacing: 14) {
                    // Eingabefeld für beliebigen Nutzertext
                    TextField("Text eingeben", text: $inputText)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 10)
                        .background(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                        .foregroundColor(.black)
                        .textFieldStyle(.roundedBorder)

                    // Übernimmt die aktuelle Eingabe in den Anzeige-State
                    Button("Hinzufügen") {
                        displayedText = inputText
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.blue)

                    // Zeigt den zuletzt übernommenen Text unter dem Button
                    Text(displayedText.isEmpty ? "Noch kein Text hinzugefügt" : displayedText)
                        .foregroundStyle(Color.black.opacity(0.6))
                        .frame(maxWidth: .infinity, alignment: .leading)

                    // MARK: ╔═══[ TASK #287 – RoomView ]══════════════╗
                    // MARK: ║ RoomView per Toggle anzeigen/ausblenden ║
                    // MARK: ╚═════════════════════════════════════════╝

                    // RoomView wird nur angezeigt, wenn der Toggle aktiv ist
                    if showRoomPreview {
                        RoomView(isVisible: $showRoomPreview)
                    } else {
                        // Platzhalter bei ausgeblendeter Vorschau
                        Text("Raumvorschau ist ausgeblendet")
                            .foregroundStyle(Color.black.opacity(0.6))
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }

                    // Schaltet die Anzeige der RoomView ein oder aus
                    Toggle("Raumvorschau anzeigen", isOn: $showRoomPreview)
                        .tint(.green)
                        .foregroundStyle(.black)
                }
                .padding(18)
                .background(.white.opacity(0.88))
                .foregroundStyle(.black)
                .clipShape(RoundedRectangle(cornerRadius: 20))
                .shadow(color: .black.opacity(0.08), radius: 14, x: 0, y: 8)
            }
            .padding()
        }
    }
}

#Preview {
    SmartHomeView()
}
