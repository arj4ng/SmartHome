//
//  SmartHome/Models/SmartDevice.swift
//  SmartHome
//
//  Created by Arjang Khademi on 10.02.2026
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

import Foundation

// MARK: ╔══ [ SmartHome ] ═══╗
// MARK: ║    SmartDevice     ║
// MARK: ╚════════════════════╝
//
// MARK: ╔═══[ TASK #293 – Model erstellen ]════════════╗
// MARK: ║ Enum DeviceType + Struct SmartDevice anlegen ║
// MARK: ╚══════════════════════════════════════════════╝

// Unterschiedliche Gerätetypen im Smart Home
enum DeviceType {
    // Repräsentiert ein Lichtgerät
    case light
    // Repräsentiert ein Thermostatgerät
    case thermostat
    // Repräsentiert ein Schlossgerät
    case lock
}

// Datenmodell für ein einzelnes Smart-Home-Gerät
struct SmartDevice: Identifiable {
    // Eindeutige Identifikation für Listen/Zuordnung
    let id: UUID = UUID()
    // Anzeigename des Geräts
    var name: String
    // Typ des Geräts
    var type: DeviceType
    // Ein-/Aus-Status, standardmäßig aus
    var isOn: Bool = false
    // Temperaturwert, standardmäßig 20 Grad
    var temperature: Double = 20
    // Schlossstatus, standardmäßig verriegelt
    var isLocked: Bool = true
}
