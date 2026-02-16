//
//  SmartHome/Views/SmartDeviceView.swift
//  SmartHome
//
//  Created by Arjang Khademi on 11.02.2026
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
// MARK: ║   SmartDeviceView  ║
// MARK: ╚════════════════════╝
//
// MARK: ╔═══[ TASK #309 – SmartDevice View ]════════╗
// MARK: ║ Geräteansicht mit typabhängiger Steuerung ║
// MARK: ╚═══════════════════════════════════════════╝
//
// MARK: ╔═══[ TASK #312 – Weitere Geräte ]═══════════════════╗
// MARK: ║ Zusätzliche Gerätetypen in der Geräte-View steuern ║
// MARK: ╚════════════════════════════════════════════════════╝
//
// MARK: ╔═══[ TASK #313 – Reagierende Icons ]════════════╗
// MARK: ║ Icons über symbolEffect bei Aktionen animieren ║
// MARK: ╚════════════════════════════════════════════════╝

struct SmartDeviceView: View {
    // Binding auf ein einzelnes Gerät zum Anzeigen und Bearbeiten
    @Binding var device: SmartDevice

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            // Kopfbereich mit Icon, Name und Gerätetyp
            HStack(spacing: 10) {
                Image(systemName: iconName)
                    .imageScale(.large)
                    .foregroundStyle(iconColor)
                    .symbolEffect(.bounce, value: symbolTrigger)

                VStack(alignment: .leading, spacing: 2) {
                    Text(device.name)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(Color.black.opacity(0.9))
                    Text(device.type.rawValue)
                        .font(.caption)
                        .foregroundStyle(Color.black.opacity(0.65))
                }
            }

            // Steuerungselemente je nach Gerätetyp
            switch device.type {
            case .light, .outlet, .fan:
                Toggle("An", isOn: $device.isOn)
                    .tint(.yellow)
                    .foregroundStyle(Color.black.opacity(0.9))
            case .thermostat:
                VStack(alignment: .leading, spacing: 6) {
                    Slider(value: $device.temperature, in: 10...30, step: 0.5)
                        .tint(.red)
                    Text("\(device.temperature, specifier: "%.1f") °C")
                        .font(.caption)
                        .foregroundStyle(Color.black.opacity(0.72))
                }
            case .lock:
                Button(device.isLocked ? "Entsperren" : "Verriegeln") {
                    device.isLocked.toggle()
                }
                .buttonStyle(.bordered)
                .tint(device.isLocked ? .blue : .green)
            case .camera:
                Button(device.isOn ? "Kamera deaktivieren" : "Kamera aktivieren") {
                    device.isOn.toggle()
                }
                .buttonStyle(.bordered)
                .tint(device.isOn ? .red : .gray)
            }
        }
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }

    // Symbol je nach Gerätetyp
    private var iconName: String {
        switch device.type {
        case .light: return "lightbulb.fill"
        case .thermostat: return "thermometer.medium"
        case .lock: return device.isLocked ? "lock.fill" : "lock.open.fill"
        case .outlet: return "powerplug.fill"
        case .fan: return "fanblades.fill"
        case .camera: return device.isOn ? "video.fill" : "video.slash.fill"
        }
    }

    // Statusfarbe je nach Gerätetyp
    private var iconColor: Color {
        switch device.type {
        case .light: return device.isOn ? .yellow : .gray
        case .thermostat: return device.isOn ? .red : .gray
        case .lock: return device.isLocked ? .blue : .green
        case .outlet: return device.isOn ? .orange : .gray
        case .fan: return device.isOn ? .cyan : .gray
        case .camera: return device.isOn ? .red : .gray
        }
    }

    // Trigger für Symbol-Animation bei Statusänderungen
    private var symbolTrigger: String {
        switch device.type {
        case .light, .outlet, .fan, .camera:
            return "\(device.type.rawValue)-\(device.isOn)"
        case .thermostat:
            return "\(device.type.rawValue)-\(Int(device.temperature * 10))"
        case .lock:
            return "\(device.type.rawValue)-\(device.isLocked)"
        }
    }
}

#Preview {
    SmartDeviceView(device: .constant(SmartDevice(name: "Wohnzimmer", type: .light)))
}
