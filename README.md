<div align="center">

<h1>🏠 SmartHome</h1>

<h3>Interactive Smart Home Simulator</h3>

<p>
A native SwiftUI control center combining interactive device management,
reactive interface updates and a custom perspective-based room visualization.
</p>

<p>
  <img src="https://img.shields.io/badge/Swift-F05138?style=for-the-badge&logo=swift&logoColor=white" alt="Swift">
  <img src="https://img.shields.io/badge/SwiftUI-007AFF?style=for-the-badge&logo=swift&logoColor=white" alt="SwiftUI">
  <img src="https://img.shields.io/badge/iOS-111111?style=for-the-badge&logo=apple&logoColor=white" alt="iOS">
  <img src="https://img.shields.io/badge/Xcode-147EFB?style=for-the-badge&logo=xcode&logoColor=white" alt="Xcode">
</p>

<p>
  <img src="https://img.shields.io/badge/Version-1.0-007AFF?style=flat-square" alt="Version">
  <img src="https://img.shields.io/badge/iOS-18.0+-111111?style=flat-square" alt="iOS Version">
  <img src="https://img.shields.io/badge/Device_Types-6-F59E0B?style=flat-square" alt="Device Types">
  <img src="https://img.shields.io/badge/State-Reactive-22C55E?style=flat-square" alt="State">
  <img src="https://img.shields.io/badge/Dependencies-None-64748B?style=flat-square" alt="Dependencies">
  <img src="https://img.shields.io/badge/Mode-Simulation-007AFF?style=flat-square" alt="Simulation">
</p>

<p>
  <a href="#overview">Overview</a> ·
  <a href="#features">Features</a> ·
  <a href="#supported-devices">Devices</a> ·
  <a href="#room-visualization">Room Visualization</a> ·
  <a href="#architecture">Architecture</a> ·
  <a href="#getting-started">Getting Started</a>
</p>

</div>

---

## Overview

**SmartHome** is a native iOS smart home simulation developed during my mobile application development training at Syntax Institut in February 2026.

The project explores how a single source of application state can drive multiple interactive interface components simultaneously.

Users can create and remove virtual smart home devices, control their individual properties, switch between presentation layouts and observe corresponding changes in a graphical room preview.

The application operates entirely locally without requiring physical IoT hardware, network connectivity or external services.

<div align="center">

| Device Types | Initial Devices | Presentation Layouts | External Dependencies |
|:---:|:---:|:---:|:---:|
| **6** | **6** | **2** | **0** |

</div>

## Features

<table>
<tr>
<td width="50%" valign="top">

### 🎛️ Interactive Device Control

- Device-specific control components
- Power toggles
- Temperature adjustment
- Lock and unlock actions
- Camera activation state

</td>
<td width="50%" valign="top">

### 🏠 Room Visualization

- Programmatically constructed room
- Perspective-inspired geometry
- Device-specific placement zones
- Reactive status indicators
- Temperature gauges

</td>
</tr>
<tr>
<td valign="top">

### ➕ Device Management

- Dynamic device creation
- User-defined device names
- Type selection through Picker
- UUID-based identification
- Device removal

</td>
<td valign="top">

### 🔄 Flexible Layouts

- Vertical list presentation
- Two-column grid presentation
- Shared device state
- Reusable control components
- Scrollable dashboard

</td>
</tr>
<tr>
<td valign="top">

### ✨ Visual Feedback

- Animated SF Symbols
- State-dependent icon colors
- Lock status icon transitions
- Camera status indicators
- Blue-to-red temperature gradient

</td>
<td valign="top">

### ⚡ Reactive State

- SwiftUI @State
- Bidirectional @Binding
- Binding-based collection rendering
- Automatic interface updates
- Shared state across visual components

</td>
</tr>
</table>

## Supported Devices

The application supports six virtual device categories, each with its own interaction model and visual feedback.

| Device | Control | State | Active / Status Color |
|---|---|---|---|
| 💡 Light | Toggle | On / Off | Yellow |
| 🌡️ Thermostat | Slider | 10–30 °C | Temperature gradient |
| 🔒 Lock | Button | Locked / Unlocked | Blue / Green |
| 🔌 Outlet | Toggle | On / Off | Orange |
| 🌀 Fan | Toggle | On / Off | Cyan |
| 📷 Camera | Button | Active / Inactive | Red / Gray |

### Temperature Control

The thermostat supports a temperature range of 10–30 °C with increments of 0.5 °C.

```swift
Slider(
    value: $device.temperature,
    in: 10...30,
    step: 0.5
)
```

The selected temperature is displayed numerically in the device card and visually through a gradient gauge in the room preview.

### Initial Device Configuration

The application launches with six predefined devices.

| Device Name | Type | Initial State |
|---|---|---|
| Wohnzimmerlicht | Light | Off |
| Heizung | Thermostat | 20 °C |
| Haustür | Lock | Locked |
| Schlafzimmerlüfter | Fan | Off |
| Eingangskamera | Camera | Inactive |
| Küchensteckdose | Outlet | Off |

## Room Visualization

One of the project's central features is a custom graphical representation of a smart home room.

The scene is constructed using native SwiftUI shapes, paths and layered views rather than a static room image or external rendering engine.

```mermaid
flowchart TD
    ROOM["RoomView"]

    ROOM --> SCENE["Room Scene"]

    SCENE --> WALL["Back & Side Walls"]
    SCENE --> FLOOR["Perspective Floor"]
    SCENE --> CARPET["Carpet Geometry"]
    SCENE --> OVERLAY["Device Overlay"]

    OVERLAY --> LIGHTS["Lighting Zone"]
    OVERLAY --> TEMP["Thermostat Zone"]
    OVERLAY --> EXTRAS["Outlet / Fan / Camera Zone"]
    OVERLAY --> LOCKS["Lock Zone"]
```

### Scene Composition

The room combines four primary visual layers.

```swift
ZStack {
    backWall
    floorPath
    carpetPath
    deviceOverlay
}
.frame(width: 350, height: 220)
```

| Layer | Implementation |
|---|---|
| Back wall | RoundedRectangle |
| Side wall | Custom polygon Path |
| Floor | Perspective polygon Path |
| Carpet | Custom polygon Path |
| Devices | Dynamic SwiftUI view composition |

### Custom Geometry

The perspective-inspired floor is drawn using explicit coordinates.

```swift
Path { path in
    path.move(to: CGPoint(x: 100, y: 170))
    path.addLine(to: CGPoint(x: 300, y: 170))
    path.addLine(to: CGPoint(x: 280, y: 210))
    path.addLine(to: CGPoint(x: 50, y: 212))
    path.closeSubpath()
}
```

The result is a layered, pseudo-3D room representation built entirely with 2D SwiftUI drawing primitives.

### Reactive Room Indicators

The room visualization receives the current device collection and renders devices according to their type and state.

```mermaid
flowchart LR
    ACTION["User Interaction"]
    STATE["Device State"]
    CARD["Device Card"]
    ROOM["Room Preview"]

    ACTION --> STATE
    STATE --> CARD
    STATE --> ROOM
```

Turning on a light, changing a thermostat temperature or unlocking a door updates the corresponding visual representation.

Adding or removing devices also changes the contents of the room preview.

### Temperature Gauge

```swift
Gauge(value: device.temperature, in: 10...30) {
    Text("Temperatur")
} currentValueLabel: {
    Text("\(Int(device.temperature))°")
}
.gaugeStyle(.accessoryLinearCapacity)
.tint(
    LinearGradient(
        colors: [.blue, .red],
        startPoint: .leading,
        endPoint: .trailing
    )
)
```

The gauge provides a visual representation of the current temperature using a cold-to-warm color gradient.

## Architecture

SmartHome follows a lightweight, state-driven SwiftUI architecture.

The root view owns the device collection, while reusable child components receive either bindings for interactive editing or values for presentation.

```mermaid
flowchart TD
    APP["SmartHomeApp"]
    HOME["SmartHomeView"]

    APP --> HOME

    HOME --> STATE["@State: Device Collection"]
    HOME --> INPUT["Device Creation Form"]
    HOME --> LAYOUT["Layout Selection"]

    INPUT --> STATE

    STATE --> LIST["List Presentation"]
    STATE --> GRID["Grid Presentation"]
    STATE --> ROOM["RoomView"]

    LIST --> CARD["SmartDeviceView"]
    GRID --> CARD

    CARD -->|"@Binding updates"| STATE

    MODEL["SmartDevice"]
    TYPE["DeviceType"]

    MODEL --> TYPE
    STATE --> MODEL
```

### Component Responsibilities

| Component | Responsibility |
|---|---|
| SmartHomeApp | Application lifecycle and root scene |
| SmartHomeView | Device collection, input and layout state |
| SmartDeviceView | Device-specific controls and visual feedback |
| RoomView | Graphical room representation |
| SmartDevice | Individual device identity and properties |
| DeviceType | Supported device categories |
| SmartHomeState | Earlier standalone room-state model |

The current dashboard uses the SmartDevice collection as its primary state source. SmartHomeState remains in the project as an earlier model and is not actively used by the final dashboard.

## State Management

The project demonstrates the distinction between state ownership and state access in SwiftUI.

### State Ownership

The main dashboard owns the mutable device collection.

```swift
@State private var smartDevices: [SmartDevice] = [
    SmartDevice(name: "Wohnzimmerlicht", type: .light),
    SmartDevice(name: "Heizung", type: .thermostat),
    SmartDevice(name: "Haustür", type: .lock)
]
```

The example above is shortened for readability. The complete implementation initializes all six device categories.

### Bidirectional Bindings

Individual device cards receive bindings to the corresponding device.

```swift
struct SmartDeviceView: View {
    @Binding var device: SmartDevice
}
```

The list presentation passes these bindings directly from the parent collection.

```swift
ForEach($smartDevices) { $device in
    SmartDeviceView(device: $device)
}
```

This allows child components to modify the original device state without maintaining separate copies of interactive properties.

### State Update Flow

```mermaid
sequenceDiagram
    actor User
    participant Card as SmartDeviceView
    participant State as SmartHomeView State
    participant Room as RoomView

    User->>Card: Change device property
    Card->>State: Update through Binding
    State-->>Card: Refresh device presentation
    State-->>Room: Render updated device collection
    Room-->>User: Display visual feedback
```

### Presentation State

| State Property | Purpose |
|---|---|
| smartDevices | Device collection |
| inputText | New device name |
| displayedText | Device creation feedback |
| selectedDeviceType | Selected category |
| showRoomPreview | Room visibility |
| showGridView | List or grid selection |

Room visibility is also controlled through a binding, allowing RoomView to close itself while updating the parent toggle.

## Data Models

### DeviceType

Device categories are represented through a strongly typed enumeration.

```swift
enum DeviceType: String, CaseIterable, Identifiable {
    case light = "Licht"
    case thermostat = "Thermostat"
    case lock = "Schloss"
    case outlet = "Steckdose"
    case fan = "Lüfter"
    case camera = "Kamera"

    var id: Self { self }
}
```

CaseIterable allows the device type picker to generate its options directly from the enumeration.

### SmartDevice

Each virtual device has a unique identifier and mutable properties.

```swift
struct SmartDevice: Identifiable {
    let id: UUID = UUID()
    var name: String
    var type: DeviceType
    var isOn: Bool = false
    var temperature: Double = 20
    var isLocked: Bool = true
}
```

### Model Relationships

```mermaid
classDiagram
    class DeviceType {
        <<enumeration>>
        light
        thermostat
        lock
        outlet
        fan
        camera
    }

    class SmartDevice {
        +UUID id
        +String name
        +DeviceType type
        +Bool isOn
        +Double temperature
        +Bool isLocked
    }

    class SmartHomeView {
        smartDevices
        inputText
        selectedDeviceType
        showRoomPreview
        showGridView
        removeDevice()
    }

    class SmartDeviceView {
        device
        iconName
        iconColor
        symbolTrigger
    }

    class RoomView {
        isVisible
        devices
        roomScene
        deviceOverlay
    }

    SmartDevice --> DeviceType
    SmartHomeView "1" --> "*" SmartDevice
    SmartDeviceView --> SmartDevice
    RoomView --> SmartDevice
    SmartHomeView --> SmartDeviceView
    SmartHomeView --> RoomView
```

## Device Management

### Creating Devices

Users enter a device name and select a category from a menu-based Picker.

```mermaid
flowchart TD
    START["Enter Device Name"]
    START --> TYPE["Select Device Type"]
    TYPE --> ADD["Tap Add"]
    ADD --> VALID{"Non-empty Name?"}

    VALID -->|No| STOP["Reject Input"]
    VALID -->|Yes| CREATE["Create SmartDevice"]

    CREATE --> APPEND["Append to Collection"]
    APPEND --> UPDATE["Refresh Dashboard & Room"]
    UPDATE --> CLEAR["Clear Input Field"]
```

Whitespace-only names are rejected before creating a device.

### Removing Devices

Devices are removed using their unique UUID rather than their display name.

```swift
private func removeDevice(withId id: UUID) {
    smartDevices.removeAll { $0.id == id }
}
```

This allows multiple devices with identical display names to remain independently identifiable.

## Dynamic Layouts

The same device collection can be presented through two different layouts.

<table>
<tr>
<td width="50%" valign="top">

### List Mode

- Vertical presentation
- Binding-based ForEach
- Full-width device controls
- Individual delete actions

</td>
<td width="50%" valign="top">

### Grid Mode

- Two-column presentation
- Dynamic GridRow generation
- Shared interactive components
- Empty final cell for odd device counts

</td>
</tr>
</table>

Grid rows are generated by iterating over collection indices in steps of two.

```swift
Array(
    stride(
        from: 0,
        to: smartDevices.count,
        by: 2
    )
)
```

Switching layouts does not recreate the underlying device collection or intentionally reset device properties.

## Animated Visual Feedback

Device icons respond to changes in their associated state using native SF Symbol effects.

```swift
Image(systemName: iconName)
    .imageScale(.large)
    .foregroundStyle(iconColor)
    .symbolEffect(.bounce, value: symbolTrigger)
```

The animation trigger is derived from the relevant device property.

| Device Category | Animation Trigger |
|---|---|
| Light | Power state |
| Outlet | Power state |
| Fan | Power state |
| Camera | Activation state |
| Thermostat | Temperature value |
| Lock | Lock state |

This provides visual feedback without requiring custom animation assets.

## Visual Design

The dashboard combines a light background with white control surfaces and device-specific accent colors.

| Design Element | Implementation |
|---|---|
| Background | Ice-blue linear gradient |
| Device cards | White rounded rectangles |
| Card outlines | Low-opacity black strokes |
| Room container | Translucent orange surface |
| Primary action | Blue prominent button |
| Room visibility | Green toggle accent |
| Layout selection | Blue toggle accent |
| Iconography | SF Symbols |
| Room depth | Layered paths and shadows |

The interface prioritizes readable controls, clear visual hierarchy and immediate state feedback.

## SwiftUI Concepts

| Concept | Application |
|---|---|
| @State | Parent-owned application state |
| @Binding | Bidirectional child component updates |
| Identifiable | Device identity |
| CaseIterable | Dynamic category selection |
| UUID | Unique device identifiers |
| ForEach | Dynamic collection rendering |
| Grid / GridRow | Two-column device presentation |
| Picker | Device category selection |
| Toggle | Binary device controls |
| Slider | Temperature adjustment |
| Gauge | Visual temperature representation |
| Path | Custom room geometry |
| ZStack | Layered graphical composition |
| symbolEffect | State-triggered icon animation |
| Conditional rendering | Device-specific controls |
| SwiftUI Previews | Component-level development |

## Technology Stack

| Technology | Purpose |
|---|---|
| Swift | Application programming language |
| SwiftUI | Declarative interface development |
| Foundation | UUID and data modeling |
| SF Symbols | System iconography |
| Core Graphics geometry | Path coordinates |
| UIKit system colors | Adaptive room surface colors |
| Xcode | Development and build environment |

### Build Configuration

| Property | Value |
|---|---|
| Application version | 1.0 |
| Deployment target | iOS 18.0 |
| Device families | iPhone and iPad |
| Swift language mode | 5.0 |
| Interface framework | SwiftUI |
| External dependencies | None identified |
| Network requirements | None |
| Physical hardware requirements | None |

## Project Structure

```text
SmartHome/
│
├── SmartHome.xcodeproj/
│
├── SmartHome/
│   ├── SmartHomeApp.swift
│   │
│   ├── Models/
│   │   ├── SmartDevice.swift
│   │   └── SmartHomeState.swift
│   │
│   ├── Views/
│   │   ├── SmartHomeView.swift
│   │   ├── SmartDeviceView.swift
│   │   └── RoomView.swift
│   │
│   ├── Assets.xcassets/
│   │   ├── AppIcon.appiconset/
│   │   ├── AccentColor.colorset/
│   │   └── Room.imageset/
│   │
│   └── Preview Content/
│
├── .gitignore
└── README.md
```

## Development Milestones

The project was developed incrementally through a series of educational implementation tasks.

| Stage | Implementation |
|---|---|
| Foundation | Application setup and initial dashboard |
| State | Text input and interactive controls |
| Room preview | Visibility state and child bindings |
| Modeling | Device structures and enumerations |
| Device management | Dynamic creation and removal |
| Layouts | List and grid presentation |
| Visualization | Path-based perspective room |
| Modularization | Reusable device control component |
| Expansion | Additional device categories |
| Feedback | Temperature gauges and animated symbols |
| Refinement | Improved contrast and layout readability |

<details>
<summary><strong>Original implementation ticket timeline</strong></summary>

<br>

| Ticket | Implementation |
|---|---|
| #285 | Project setup |
| #286 | Text input and state |
| #287 | Room preview |
| #288 | Room visibility binding |
| #289 | Visual design improvements |
| #293 | Device model and enumeration |
| #294 | Initial device collection |
| #295 | Device listing |
| #296 | Device creation |
| #297 | List and grid layouts |
| #301 | Device type picker |
| #302 | Completed device creation flow |
| #303 | Reactive room preview |
| #304 | Device removal |
| #305 | Path-based room visualization |
| #309 | Reusable SmartDeviceView |
| #310 | Binding-based device rendering |
| #311 | Temperature gauge |
| #312 | Additional device categories |
| #313 | Reactive symbol animations |

</details>

## Getting Started

### Requirements

- macOS with a compatible Xcode installation
- Xcode 16 or newer
- iOS 18 SDK or newer
- Compatible iPhone or iPad simulator

### Installation

```bash
git clone https://github.com/arj4ng/SmartHome.git
cd SmartHome
open SmartHome.xcodeproj
```

Select the SmartHome scheme and an available iOS simulator.

Press **Cmd + R** to build and run the application.

No API keys, package installation, backend configuration or physical smart home devices are required.

### Exploring the Application

1. Toggle the living room light.
2. Adjust the thermostat temperature.
3. Observe the corresponding room indicators.
4. Lock or unlock the front door.
5. Create a new device using the name field and type picker.
6. Switch between list and grid presentation.
7. Remove an existing device.
8. Hide and reopen the room preview.

## Development Progression

| Project | Primary Focus |
|---|---|
| [SwiftUI Resume](https://github.com/arj4ng/SwiftUI-Resume) | Declarative layouts and reusable visual components |
| **SmartHome** | **Interactive state, bindings and custom visualization** |

SmartHome builds upon the interface composition concepts introduced in SwiftUI Resume by adding mutable application data, bidirectional state updates and synchronized visual representations.

## Potential Improvements

- Persistent device storage using SwiftData
- Dedicated observable device management layer
- Adaptive room geometry for different screen sizes
- Identity-based grid rendering
- Improved handling of large device collections
- Device renaming and editing
- Multiple rooms and device groups
- Automation rules and schedules
- Independent thermostat power controls
- Accessibility and Dynamic Type improvements
- Localization
- Automated unit and UI testing
- Optional HomeKit or Matter integration

## Project Scope

SmartHome is an educational smart home simulation.

All devices and their properties exist locally within application state. Camera controls simulate activation status and do not access a physical camera or video stream. Lock controls do not operate physical security hardware.

The room visualization is a perspective-inspired 2D composition rather than a real-time 3D rendering engine.

Device changes are not persisted across application restarts. No HomeKit, Matter, Bluetooth, MQTT or external IoT integration is currently implemented.

---

<div align="center">

<h3>Designed & Developed by Arjang Khademi</h3>

<p>Software Development · UI/UX Design · Creative Technology</p>

<a href="https://github.com/arj4ng">
  <img src="https://img.shields.io/badge/GitHub-arj4ng-111111?style=for-the-badge&logo=github&logoColor=white" alt="GitHub">
</a>

<p><sub>Built with Swift & SwiftUI · February 2026</sub></p>

</div>
