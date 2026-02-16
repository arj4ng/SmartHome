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
//
// MARK: ╔═══[ TASK #305 – Komplexe Raumvorschau ]═════════════╗
// MARK: ║ Path-basierte 3D-Raumdarstellung mit Geräte-Overlay ║
// MARK: ╚═════════════════════════════════════════════════════╝
//
// MARK: ╔═══[ TASK #311 – Temperatur Anzeige ]═══════════════╗
// MARK: ║ Thermostat in der Raumansicht als Gauge darstellen ║
// MARK: ╚════════════════════════════════════════════════════╝
//
// MARK: ╔═══[ TASK #312 – Weitere Geräte ]════════════════════╗
// MARK: ║ Zusätzliche Gerätetypen in der Raumansicht anzeigen ║
// MARK: ╚═════════════════════════════════════════════════════╝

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

            roomScene
        }
        // Innenabstand für eine klar erkennbare Kachel
        .padding()
        // Orange Hintergrund, damit die View eindeutig unterscheidbar ist
        .frame(maxWidth: .infinity)
        .background(Color.orange.opacity(0.35))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.white.opacity(0.55), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.14), radius: 10, x: 0, y: 6)
    }

    // Zusammengesetzte Szene für die komplexe 3D-Raumvorschau
    private var roomScene: some View {
        ZStack {
            backWall
            floorPath
            carpetPath
            deviceOverlay
        }
        .frame(width: 350, height: 220)
        .background(Color(UIColor.systemGroupedBackground))
        .cornerRadius(12)
        .shadow(radius: 5)
    }

    // Rückwand inklusive Seitenwand
    private var backWall: some View {
        RoundedRectangle(cornerRadius: 10)
            .fill(Color(UIColor.systemGray5))
            .frame(height: 200)
            .overlay(
                HStack {
                    Spacer()
                    Path { path in
                        path.move(to: CGPoint(x: 10, y: 40))
                        path.addLine(to: CGPoint(x: 60, y: 0))
                        path.addLine(to: CGPoint(x: 60, y: 150))
                        path.addLine(to: CGPoint(x: 10, y: 190))
                        path.closeSubpath()
                    }
                    .fill(Color(UIColor.systemGray4))
                    .frame(width: 70, height: 200)
                }
            )
            .padding(.horizontal, 25)
    }

    // Bodenfläche
    private var floorPath: some View {
        Path { path in
            path.move(to: CGPoint(x: 100, y: 170))
            path.addLine(to: CGPoint(x: 300, y: 170))
            path.addLine(to: CGPoint(x: 280, y: 210))
            path.addLine(to: CGPoint(x: 50, y: 212))
            path.closeSubpath()
        }
        .fill(Color(UIColor.systemGray4))
    }

    // Teppichfläche
    private var carpetPath: some View {
        Path { path in
            path.move(to: CGPoint(x: 160, y: 170))
            path.addLine(to: CGPoint(x: 270, y: 170))
            path.addLine(to: CGPoint(x: 255, y: 195))
            path.addLine(to: CGPoint(x: 145, y: 195))
            path.closeSubpath()
        }
        .fill(Color.orange.opacity(0.45))
    }

    // Geräteebene im Raum
    private var deviceOverlay: some View {
        VStack(spacing: 8) {
            lightsRow
            thermostatsRow
            extrasRow
            Spacer()
            locksRow
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
    }

    private var lightsRow: some View {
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
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var thermostatsRow: some View {
        HStack(spacing: 14) {
            ForEach(devices) { device in
                if device.type == .thermostat {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(device.name)
                            .font(.caption2)
                            .foregroundStyle(.black.opacity(0.75))

                        Gauge(value: device.temperature, in: 10...30) {
                            Text("Temperatur")
                        } currentValueLabel: {
                            Text("\(Int(device.temperature))°")
                                .font(.caption2)
                        }
                        .gaugeStyle(.accessoryLinearCapacity)
                        .tint(
                            LinearGradient(
                                colors: [.blue, .red],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(width: 120)
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .center)
    }

    private var locksRow: some View {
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
        .frame(maxWidth: .infinity, alignment: .trailing)
    }

    private var extrasRow: some View {
        HStack(spacing: 14) {
            ForEach(devices) { device in
                if device.type == .outlet || device.type == .fan || device.type == .camera {
                    VStack(spacing: 4) {
                        Image(systemName: roomIconName(for: device))
                            .imageScale(.large)
                            .foregroundStyle(roomIconColor(for: device))
                        Text(device.name)
                            .font(.caption2)
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .center)
    }

    private func roomIconName(for device: SmartDevice) -> String {
        switch device.type {
        case .outlet:
            return "powerplug.fill"
        case .fan:
            return "fanblades.fill"
        case .camera:
            return device.isOn ? "video.fill" : "video.slash.fill"
        default:
            return "questionmark.circle"
        }
    }

    private func roomIconColor(for device: SmartDevice) -> Color {
        switch device.type {
        case .outlet:
            return device.isOn ? .orange : .gray
        case .fan:
            return device.isOn ? .cyan : .gray
        case .camera:
            return device.isOn ? .red : .gray
        default:
            return .gray
        }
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
