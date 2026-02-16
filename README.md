<h1 align="center">🏠 Smart Home App (SwiftUI)</h1>

<p align="center">
  <strong>Built by Arjang Khademi</strong><br>
  <sub>Weekly project (09.02.2026 – 13.02.2026)</sub>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Swift-5-orange?logo=swift" alt="Swift 5" />
  <img src="https://img.shields.io/badge/Framework-SwiftUI-0A84FF" alt="SwiftUI" />
  <img src="https://img.shields.io/badge/Platform-iOS-lightgrey?logo=apple" alt="iOS" />
  <img src="https://img.shields.io/badge/Status-Finished-22c55e" alt="Finished" />
</p>

<hr />

<h2>About This Project</h2>

<p>
This is my Smart Home simulation app I built in SwiftUI.
The goal was not just “make it work”, but also to make it feel interactive and alive:
adding/removing devices, switching views, controlling states, and showing those changes visually in both list/grid and room preview.
</p>

<blockquote>
  <strong>My focus:</strong> clean structure, interactive UI, and visible feedback for every action.
</blockquote>

<h2>What I Implemented</h2>

<table>
  <thead>
    <tr>
      <th>Area</th>
      <th>What I built</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td><strong>Project Setup</strong></td>
      <td>Custom <code>SmartHomeView</code>, cleaned start files, folder structure (<code>Models</code>/<code>Views</code>).</td>
    </tr>
    <tr>
      <td><strong>State & Input</strong></td>
      <td>Text input, add button logic, controlled state updates.</td>
    </tr>
    <tr>
      <td><strong>Room Preview</strong></td>
      <td>Toggleable room preview, close button via <code>@Binding</code>, Path-based 3D room scene.</td>
    </tr>
    <tr>
      <td><strong>Device Model</strong></td>
      <td><code>DeviceType</code> enum + <code>SmartDevice</code> model with defaults and <code>Identifiable</code>.</td>
    </tr>
    <tr>
      <td><strong>Device Types</strong></td>
      <td>Light, Thermostat, Lock, Outlet, Fan, Camera.</td>
    </tr>
    <tr>
      <td><strong>Device Controls</strong></td>
      <td>Per-type controls in <code>SmartDeviceView</code>: Toggle, Slider, Lock button, Camera button.</td>
    </tr>
    <tr>
      <td><strong>Views</strong></td>
      <td>Switch between List and Grid, both fully interactive with bindings.</td>
    </tr>
    <tr>
      <td><strong>Delete Flow</strong></td>
      <td>Delete devices from UI (updates list/grid + room preview immediately).</td>
    </tr>
    <tr>
      <td><strong>Visual Feedback</strong></td>
      <td>Reactive icons using <code>symbolEffect</code>, thermostat gauge (blue→red gradient).</td>
    </tr>
    <tr>
      <td><strong>UI Polish</strong></td>
      <td>Improved contrast, scrollable layout, more readable controls.</td>
    </tr>
  </tbody>
</table>

<h2>Feature Highlights</h2>

<ul>
  <li>➕ Add new devices by name and selected type</li>
  <li>🧭 Picker-based device type selection</li>
  <li>🗑️ Remove devices directly from list/grid cards</li>
  <li>🔁 Switch between <strong>List View</strong> and <strong>Grid View</strong></li>
  <li>🎛️ Device-specific controls in custom <code>SmartDeviceView</code></li>
  <li>🏠 Room preview with grouped zones and 3D-style path layout</li>
  <li>🌡️ Thermostat gauge in room preview with blue→red tint gradient</li>
  <li>✨ Animated icons that react to device interactions</li>
</ul>

<h2>Tech Stack</h2>

<pre><code>Language:   Swift 5
UI:         SwiftUI
IDE:        Xcode
Architecture: State-driven SwiftUI views + model structs
</code></pre>

<h2>Project Structure</h2>

<pre><code>SmartHome/
├── Models/
│   ├── SmartDevice.swift
│   └── SmartHomeState.swift
├── Views/
│   ├── SmartHomeView.swift
│   ├── SmartDeviceView.swift
│   └── RoomView.swift
└── SmartHomeApp.swift
</code></pre>

<h2>How To Run</h2>

<ol>
  <li>Open <code>SmartHome.xcodeproj</code> in Xcode.</li>
  <li>Select scheme: <code>SmartHome</code>.</li>
  <li>Choose an iOS Simulator (e.g. iPhone 16 Pro).</li>
  <li>Press <kbd>⌘</kbd> + <kbd>R</kbd> to run.</li>
</ol>

<h2>Ticket Timeline (Implemented)</h2>

<details>
  <summary><strong>Show completed ticket flow</strong></summary>
  <br/>
  <table>
    <tr><td><code>#285</code></td><td>Project setup + SmartHomeView start</td></tr>
    <tr><td><code>#286</code></td><td>TextField with state + button</td></tr>
    <tr><td><code>#287</code></td><td>RoomView and toggle visibility</td></tr>
    <tr><td><code>#288</code></td><td>RoomView close via binding</td></tr>
    <tr><td><code>#289</code></td><td>Design improvements</td></tr>
    <tr><td><code>#293</code></td><td>Device model + enum</td></tr>
    <tr><td><code>#294</code></td><td>Initial device array</td></tr>
    <tr><td><code>#295</code></td><td>Device listing</td></tr>
    <tr><td><code>#296</code></td><td>Add button logic for devices</td></tr>
    <tr><td><code>#297</code></td><td>List/Grid switch with stride grid rows</td></tr>
    <tr><td><code>#301</code></td><td>Device type picker</td></tr>
    <tr><td><code>#302</code></td><td>Final add flow (name + selected type)</td></tr>
    <tr><td><code>#303</code></td><td>Room preview implementation</td></tr>
    <tr><td><code>#304</code></td><td>Delete functionality</td></tr>
    <tr><td><code>#305</code></td><td>Complex 3D room preview with paths</td></tr>
    <tr><td><code>#309</code></td><td>SmartDeviceView component</td></tr>
    <tr><td><code>#310</code></td><td>Show SmartDeviceView using bindings</td></tr>
    <tr><td><code>#311</code></td><td>Temperature gauge in room</td></tr>
    <tr><td><code>#312</code></td><td>More device types</td></tr>
    <tr><td><code>#313</code></td><td>Reactive icons with symbolEffect</td></tr>
  </table>
</details>

<h2>Notes</h2>

<p>
I intentionally kept the code highly state-driven and component-based so future tasks (automation rules, persistence, networking, real IoT) can be added without rewriting the core UI.
</p>

<p align="center">
  <strong>Thanks for checking out my project.</strong><br/>
  <sub>Built with SwiftUI, coffee, and way too many simulator runs ☕</sub>
</p>
