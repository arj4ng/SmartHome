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
//
// MARK: ╔═══[ TASK #294 – Geräte Array hinzufügen ]═══════╗
// MARK: ║ SmartDevice-Array mit drei Startgeräten anlegen ║
// MARK: ╚═════════════════════════════════════════════════╝
//
// MARK: ╔═══[ TASK #295 – Geräte auflisten ]═══════════════╗
// MARK: ║ SmartDevice-Liste scrollbar mit ForEach anzeigen ║
// MARK: ╚══════════════════════════════════════════════════╝
//
// MARK: ╔═══[ TASK #296 – Hinzufügen Button ]═════════╗
// MARK: ║ Button fügt neues Light-Gerät ins Array ein ║
// MARK: ╚═════════════════════════════════════════════╝

struct SmartHomeView: View {
    // Liste der initialen Smart-Home-Geräte
    @State private var devices: [SmartDevice] = [
        // Lichtgerät im Wohnzimmer
        SmartDevice(name: "Wohnzimmerlicht", type: .light),
        // Thermostat für die Heizung
        SmartDevice(name: "Heizung", type: .thermostat),
        // Schloss an der Haustür
        SmartDevice(name: "Haustür", type: .lock)
    ]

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

                    // Fügt ein neues Light-Gerät mit dem Eingabetext als Namen hinzu
                    Button("Hinzufügen") {
                        // Verhindert leere Gerätenamen
                        guard !inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
                            return
                        }

                        // Erstellt ein neues Lichtgerät und hängt es an die Liste an
                        let newDevice = SmartDevice(name: inputText, type: .light)
                        devices.append(newDevice)

                        // Feedback-Text aktualisieren und Eingabe zurücksetzen
                        displayedText = "Gerät „\(inputText)“ hinzugefügt"
                        inputText = ""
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

                    // Scrollbarer Bereich für alle Smart-Home-Geräte
                    ScrollView {
                        VStack(spacing: 10) {
                            // Listet alle Geräte über ihre Identität (id) auf
                            ForEach(devices) { device in
                                HStack {
                                    // Gerätename
                                    Text(device.name)
                                        .font(.subheadline.weight(.semibold))

                                    Spacer()

                                    // Gerätetyp als lesbarer rawValue-Text
                                    Text(device.type.rawValue)
                                        .font(.caption)
                                        .foregroundStyle(Color.black.opacity(0.65))
                                }
                                .padding(.horizontal, 12)
                                .padding(.vertical, 10)
                                .background(Color.white)
                                .clipShape(RoundedRectangle(cornerRadius: 10))
                            }
                        }
                    }
                    .frame(maxHeight: 180)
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
