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
//
// MARK: ╔═══[ TASK #295 – Geräte auflisten ]══════╗
// MARK: ║ DeviceType mit rawValue für Textausgabe ║
// MARK: ╚═════════════════════════════════════════╝
//
// MARK: ╔═══[ TASK #301 – Gerätetyp-Auswahl ]════════════════╗
// MARK: ║ DeviceType für Picker mit CaseIterable vorbereiten ║
// MARK: ╚════════════════════════════════════════════════════╝
//
// MARK: ╔═══[ TASK #312 – Weitere Geräte ]═══════════════════════╗
// MARK: ║ Neue Smart-Home-Gerätetypen ergänzen und bereitstellen ║
// MARK: ╚════════════════════════════════════════════════════════╝

// Unterschiedliche Gerätetypen im Smart Home
enum DeviceType: String, CaseIterable, Identifiable {
    // Repräsentiert ein Lichtgerät
    case light = "Licht"
    // Repräsentiert ein Thermostatgerät
    case thermostat = "Thermostat"
    // Repräsentiert ein Schlossgerät
    case lock = "Schloss"
    // Repräsentiert eine smarte Steckdose
    case outlet = "Steckdose"
    // Repräsentiert einen Lüfter
    case fan = "Lüfter"
    // Repräsentiert eine Kamera
    case camera = "Kamera"

    // Identifizierer für Picker/ForEach mit Enum-Werten
    var id: Self { self }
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
