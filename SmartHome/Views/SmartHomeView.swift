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
//
// MARK: ╔═══[ TASK #297 – Grid ]══════════════════════════╗
// MARK: ║ Zwischen Listenansicht und Gridansicht wechseln ║
// MARK: ╚═════════════════════════════════════════════════╝
//
// MARK: ╔═══[ TASK #301 – Gerätetyp-Auswahl ]══════════════╗
// MARK: ║ Picker für unterschiedliche Gerätetypen einbauen ║
// MARK: ╚══════════════════════════════════════════════════╝
//
// MARK: ╔═══[ TASK #302 – Finales Hinzufügen ]══════════════════╗
// MARK: ║ Neues Gerät aus Textfeld + ausgewähltem Typ erstellen ║
// MARK: ╚═══════════════════════════════════════════════════════╝
//
// MARK: ╔═══[ TASK #304 – Löschen Funktionalität ]══╗
// MARK: ║   Geräte per UI aus dem Array entfernen   ║
// MARK: ╚═══════════════════════════════════════════╝
//
// MARK: ╔═══[ TASK #309 – SmartDevice View ]════════════╗
// MARK: ║ SmartDeviceView in Liste und Grid integrieren ║
// MARK: ╚═══════════════════════════════════════════════╝
//
// MARK: ╔═══[ TASK #310 – SmartDevice View anzeigen ]═══════╗
// MARK: ║ ForEach mit Binding und SmartDeviceView verwenden ║
// MARK: ╚═══════════════════════════════════════════════════╝
//
// MARK: ╔═══[ TASK #312 – Weitere Geräte ]═════════════════════╗
// MARK: ║ Zusätzliche Gerätetypen in Daten und UI unterstützen ║
// MARK: ╚══════════════════════════════════════════════════════╝

struct SmartHomeView: View {
    // Liste der initialen Smart-Home-Geräte
    @State private var smartDevices: [SmartDevice] = [
        // Lichtgerät im Wohnzimmer
        SmartDevice(name: "Wohnzimmerlicht", type: .light),
        // Thermostat für die Heizung
        SmartDevice(name: "Heizung", type: .thermostat),
        // Schloss an der Haustür
        SmartDevice(name: "Haustür", type: .lock),
        // Zusätzlicher Gerätetyp: Lüfter
        SmartDevice(name: "Schlafzimmerlüfter", type: .fan),
        // Zusätzlicher Gerätetyp: Kamera
        SmartDevice(name: "Eingangskamera", type: .camera),
        // Zusätzlicher Gerätetyp: Steckdose
        SmartDevice(name: "Küchensteckdose", type: .outlet)
    ]

    // State für die aktuelle Eingabe im Textfeld
    @State private var inputText: String = ""
    // State für den Text, der nach Button-Klick angezeigt wird
    @State private var displayedText: String = ""
    // State für das Ein-/Ausblenden der Raumvorschau
    @State private var showRoomPreview: Bool = true
    // State für den Wechsel zwischen Liste und Grid
    @State private var showGridView: Bool = false
    // State für den aktuell ausgewählten Gerätetyp im Picker
    @State private var selectedDeviceType: DeviceType = .light

    // Entfernt ein Gerät anhand seiner eindeutigen ID
    private func removeDevice(withId id: UUID) {
        smartDevices.removeAll { $0.id == id }
    }

    var body: some View {
        ZStack {
            // Kontrastreicher, heller Hintergrund für bessere Lesbarkeit
            LinearGradient(
                colors: [Color(red: 0.90, green: 0.94, blue: 0.99), Color(red: 0.96, green: 0.97, blue: 0.99)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 18) {
                    // Titelbereich mit zusätzlicher Unterzeile für visuelle Hierarchie
                    VStack(spacing: 4) {
                        Text("Smart Home")
                            .font(.largeTitle.bold())
                            .foregroundStyle(Color.black.opacity(0.9))

                        Text("Steuerzentrale")
                            .font(.subheadline)
                            .foregroundStyle(Color.black.opacity(0.7))
                    }

                    // Inhalte frei auf der Seite ohne begrenzende Card
                    VStack(spacing: 14) {
                    // Eingabefeld für beliebigen Nutzertext
                    TextField("Text eingeben", text: $inputText)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 10)
                        .background(Color.white)
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color.black.opacity(0.15), lineWidth: 1)
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                        .foregroundColor(.black)
                        .textFieldStyle(.plain)

                    // Picker für die Auswahl des Gerätetyps
                    Picker("Gerätetyp", selection: $selectedDeviceType) {
                        // Iteriert über alle Enum-Fälle
                        ForEach(DeviceType.allCases) { deviceType in
                            // Zeigt den Typ im Menü und bindet ihn als Auswahlwert
                            Text(deviceType.rawValue)
                                .tag(deviceType)
                        }
                    }
                    .pickerStyle(.menu)
                    .tint(.black)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 10)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.white)
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.black.opacity(0.15), lineWidth: 1)
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 10))

                    // Fügt ein neues Gerät mit Name aus Textfeld und Typ aus Picker hinzu
                    Button("Hinzufügen") {
                        // Verhindert leere Gerätenamen
                        guard !inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
                            return
                        }

                        // Erstellt ein neues Gerät anhand der aktuellen Picker-Auswahl
                        let newDevice = SmartDevice(name: inputText, type: selectedDeviceType)
                        smartDevices.append(newDevice)

                        // Feedback-Text aktualisieren und Eingabe zurücksetzen
                        displayedText = "Gerät „\(inputText)“ als \(selectedDeviceType.rawValue) hinzugefügt"
                        inputText = ""
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.blue)

                    // Zeigt den zuletzt übernommenen Text unter dem Button
                    Text(displayedText.isEmpty ? "Noch kein Text hinzugefügt" : displayedText)
                        .foregroundStyle(Color.black.opacity(0.78))
                        .frame(maxWidth: .infinity, alignment: .leading)

                    // MARK: ╔═══[ TASK #287 – RoomView ]══════════════╗
                    // MARK: ║ RoomView per Toggle anzeigen/ausblenden ║
                    // MARK: ╚═════════════════════════════════════════╝

                    // RoomView wird nur angezeigt, wenn der Toggle aktiv ist
                    if showRoomPreview {
                        RoomView(isVisible: $showRoomPreview, devices: smartDevices)
                    } else {
                        // Platzhalter bei ausgeblendeter Vorschau
                        Text("Raumvorschau ist ausgeblendet")
                            .foregroundStyle(Color.black.opacity(0.78))
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }

                    // Schaltet die Anzeige der RoomView ein oder aus
                    Toggle("Raumvorschau anzeigen", isOn: $showRoomPreview)
                        .tint(.green)
                        .foregroundStyle(.black)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 10)
                        .background(Color.white)
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color.black.opacity(0.12), lineWidth: 1)
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 10))

                    // Schaltet zwischen Listen- und Grid-Ansicht um
                    Toggle("Grid-Ansicht", isOn: $showGridView)
                        .tint(.blue)
                        .foregroundStyle(.black)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 10)
                        .background(Color.white)
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color.black.opacity(0.12), lineWidth: 1)
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 10))

                    // Gerätebereich ohne feste Rahmenhöhe, damit genug Platz vorhanden ist
                    VStack(spacing: 10) {
                        if showGridView {
                            // Erstellt GridRows per stride, ohne das Array zu verändern
                            Grid(horizontalSpacing: 10, verticalSpacing: 10) {
                                ForEach(Array(stride(from: 0, to: smartDevices.count, by: 2)), id: \.self) { startIndex in
                                    GridRow {
                                        // Erstes Gerät der Zeile
                                        VStack(alignment: .trailing, spacing: 6) {
                                            SmartDeviceView(device: $smartDevices[startIndex])
                                            Button(role: .destructive) {
                                                removeDevice(withId: smartDevices[startIndex].id)
                                            } label: {
                                                Image(systemName: "trash")
                                                    .font(.caption)
                                            }
                                        }
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 10)
                                        .background(Color.white)
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 10)
                                                .stroke(Color.black.opacity(0.10), lineWidth: 1)
                                        )
                                        .clipShape(RoundedRectangle(cornerRadius: 10))

                                        // Zweites Gerät nur wenn Index gültig ist
                                        if startIndex + 1 < smartDevices.count {
                                            VStack(alignment: .trailing, spacing: 6) {
                                                SmartDeviceView(device: $smartDevices[startIndex + 1])
                                                Button(role: .destructive) {
                                                    removeDevice(withId: smartDevices[startIndex + 1].id)
                                                } label: {
                                                    Image(systemName: "trash")
                                                        .font(.caption)
                                                }
                                            }
                                            .frame(maxWidth: .infinity, alignment: .leading)
                                            .padding(.horizontal, 12)
                                            .padding(.vertical, 10)
                                            .background(Color.white)
                                            .overlay(
                                                RoundedRectangle(cornerRadius: 10)
                                                    .stroke(Color.black.opacity(0.10), lineWidth: 1)
                                            )
                                            .clipShape(RoundedRectangle(cornerRadius: 10))
                                        } else {
                                            // Leere Zelle bei ungerader Geräteanzahl
                                            Color.clear
                                        }
                                    }
                                }
                            }
                        } else {
                            // Listet alle Geräte über Bindings auf
                            ForEach($smartDevices) { $device in
                                HStack(alignment: .top, spacing: 8) {
                                    SmartDeviceView(device: $device)
                                    Button(role: .destructive) {
                                        removeDevice(withId: device.id)
                                    } label: {
                                        Image(systemName: "trash")
                                    }
                                }
                            }
                        }
                    }
                    .padding(10)
                    .background(Color.white.opacity(0.92))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.black.opacity(0.10), lineWidth: 1)
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    .foregroundStyle(.black)
                }
                .padding()
            }
        }
    }
}

#Preview {
    SmartHomeView()
}
