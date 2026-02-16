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

struct RoomView: View {
    // Binding für den Sichtbarkeits-State aus der Parent-View
    @Binding var isVisible: Bool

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

            // Platzhalter-Info für den Raum
            Text("Wohnzimmer")
                .font(.subheadline)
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
    RoomView(isVisible: .constant(true))
}
