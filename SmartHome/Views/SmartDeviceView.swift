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
            case .light:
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
        }
    }

    // Statusfarbe je nach Gerätetyp
    private var iconColor: Color {
        switch device.type {
        case .light: return device.isOn ? .yellow : .gray
        case .thermostat: return device.isOn ? .red : .gray
        case .lock: return device.isLocked ? .blue : .green
        }
    }
}

#Preview {
    SmartDeviceView(device: .constant(SmartDevice(name: "Wohnzimmer", type: .light)))
}
