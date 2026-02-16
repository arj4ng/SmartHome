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
    // State für den Wechsel zwischen Liste und Grid
    @State private var showGridView: Bool = false
    // State für den aktuell ausgewählten Gerätetyp im Picker
    @State private var selectedDeviceType: DeviceType = .light

    // Entfernt ein Gerät anhand seiner eindeutigen ID
    private func removeDevice(_ device: SmartDevice) {
        devices.removeAll { $0.id == device.id }
    }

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

                    // Fügt ein neues Gerät mit Name aus Textfeld und Typ aus Picker hinzu
                    Button("Hinzufügen") {
                        // Verhindert leere Gerätenamen
                        guard !inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
                            return
                        }

                        // Erstellt ein neues Gerät anhand der aktuellen Picker-Auswahl
                        let newDevice = SmartDevice(name: inputText, type: selectedDeviceType)
                        devices.append(newDevice)

                        // Feedback-Text aktualisieren und Eingabe zurücksetzen
                        displayedText = "Gerät „\(inputText)“ als \(selectedDeviceType.rawValue) hinzugefügt"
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
                        RoomView(isVisible: $showRoomPreview, devices: devices)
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

                    // Schaltet zwischen Listen- und Grid-Ansicht um
                    Toggle("Grid-Ansicht", isOn: $showGridView)
                        .tint(.blue)
                        .foregroundStyle(.black)

                    // Scrollbarer Bereich für alle Smart-Home-Geräte
                    ScrollView {
                        if showGridView {
                            // Erstellt GridRows per stride, ohne das Array zu verändern
                            Grid(horizontalSpacing: 10, verticalSpacing: 10) {
                                ForEach(Array(stride(from: 0, to: devices.count, by: 2)), id: \.self) { startIndex in
                                    GridRow {
                                        // Erstes Gerät der Zeile
                                        VStack(alignment: .leading, spacing: 6) {
                                            Text(devices[startIndex].name)
                                                .font(.subheadline.weight(.semibold))
                                            Text(devices[startIndex].type.rawValue)
                                                .font(.caption)
                                                .foregroundStyle(Color.black.opacity(0.65))
                                            Button(role: .destructive) {
                                                removeDevice(devices[startIndex])
                                            } label: {
                                                Image(systemName: "trash")
                                                    .font(.caption)
                                            }
                                        }
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 10)
                                        .background(Color.white)
                                        .clipShape(RoundedRectangle(cornerRadius: 10))

                                        // Zweites Gerät nur wenn Index gültig ist
                                        if startIndex + 1 < devices.count {
                                            VStack(alignment: .leading, spacing: 6) {
                                                Text(devices[startIndex + 1].name)
                                                    .font(.subheadline.weight(.semibold))
                                                Text(devices[startIndex + 1].type.rawValue)
                                                    .font(.caption)
                                                    .foregroundStyle(Color.black.opacity(0.65))
                                                Button(role: .destructive) {
                                                    removeDevice(devices[startIndex + 1])
                                                } label: {
                                                    Image(systemName: "trash")
                                                        .font(.caption)
                                                }
                                            }
                                            .frame(maxWidth: .infinity, alignment: .leading)
                                            .padding(.horizontal, 12)
                                            .padding(.vertical, 10)
                                            .background(Color.white)
                                            .clipShape(RoundedRectangle(cornerRadius: 10))
                                        } else {
                                            // Leere Zelle bei ungerader Geräteanzahl
                                            Color.clear
                                        }
                                    }
                                }
                            }
                        } else {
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
                                        Button(role: .destructive) {
                                            removeDevice(device)
                                        } label: {
                                            Image(systemName: "trash")
                                        }
                                    }
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 10)
                                    .background(Color.white)
                                    .clipShape(RoundedRectangle(cornerRadius: 10))
                                }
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
