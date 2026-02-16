//
//  SmartHome/Views/RoomView.swift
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
// MARK: ║      RoomView      ║
// MARK: ╚════════════════════╝
//
// MARK: ╔═══[ TASK #287 – RoomView ]═════════════╗
// MARK: ║ Raumvorschau als eigene View erstellen ║
// MARK: ╚════════════════════════════════════════╝
//
// MARK: ╔═══[ TASK #288 – RoomView Binding ]═════════════╗
// MARK: ║ Schließen der RoomView über Binding und Button ║
// MARK: ╚════════════════════════════════════════════════╝
//
// MARK: ╔═══[ TASK #289 – Design Anpassungen ]═════╗
// MARK: ║ RoomView mit Tiefe, Kontrast und Details ║
// MARK: ╚══════════════════════════════════════════╝
//
// MARK: ╔═══[ TASK #303 – Raumvorschau implementieren ]══════╗
// MARK: ║ Geräte im Raum gruppiert nach Typ visuell anzeigen ║
// MARK: ╚════════════════════════════════════════════════════╝

struct RoomView: View {
    // Binding für den Sichtbarkeits-State aus der Parent-View
    @Binding var isVisible: Bool
    // Geräte-Liste zur reinen Anzeige
    var devices: [SmartDevice]

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Spacer()

                // Schließt die RoomView bei Klick auf das X
                Button {
                    isVisible = false
                } label: {
                    Text("✕")
                        .font(.subheadline.bold())
                        .foregroundStyle(.primary)
                        .frame(width: 28, height: 28)
                        .background(.white.opacity(0.7))
                        .clipShape(Circle())
                }
            }

            // Titel für die Raumvorschau
            Text("Raumvorschau")
                .font(.headline)

            // Oberer Bereich: Lichtgeräte
            HStack(spacing: 14) {
                ForEach(devices) { device in
                    if device.type == .light {
                        VStack(spacing: 4) {
                            Image(systemName: "lamp.ceiling.fill")
                                .imageScale(.large)
                                .foregroundStyle(device.isOn ? .yellow : .black.opacity(0.55))
                            Text(device.name)
                                .font(.caption2)
                        }
                    }
                }
            }

            // Mittlerer Bereich: Thermostate
            HStack(spacing: 14) {
                ForEach(devices) { device in
                    if device.type == .thermostat {
                        VStack(spacing: 4) {
                            Image(systemName: "thermometer.medium")
                                .imageScale(.large)
                                .foregroundStyle(device.isOn ? .red : .black.opacity(0.55))
                            Text(device.name)
                                .font(.caption2)
                        }
                    }
                }
            }

            // Unterer Bereich: Türen/Schlösser
            HStack(spacing: 14) {
                ForEach(devices) { device in
                    if device.type == .lock {
                        VStack(spacing: 4) {
                            Image(systemName: device.isLocked ? "lock.fill" : "lock.open.fill")
                                .imageScale(.large)
                                .foregroundStyle(device.isLocked ? .blue : .green)
                            Text(device.name)
                                .font(.caption2)
                        }
                    }
                }
            }
        }
        // Innenabstand für eine klar erkennbare Kachel
        .padding()
        // Orange Hintergrund, damit die View eindeutig unterscheidbar ist
        .frame(maxWidth: .infinity)
        .background(Color.orange.opacity(0.8))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.white.opacity(0.55), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.14), radius: 10, x: 0, y: 6)
    }
}

#Preview {
    RoomView(
        isVisible: .constant(true),
        devices: [
            SmartDevice(name: "Wohnzimmerlicht", type: .light, isOn: true),
            SmartDevice(name: "Heizung", type: .thermostat, isOn: true),
            SmartDevice(name: "Haustür", type: .lock, isLocked: true)
        ]
    )
}
