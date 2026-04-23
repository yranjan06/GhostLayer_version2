# GhostPrompt 👻
> **The Invisible Teleprompter for macOS**

GhostPrompt is a high-performance, privacy-focused teleprompter application for macOS. It allows presenters to read scripts directly over their camera or content without the teleprompter window being visible to the audience during screen shares or recordings.

![GhostPrompt Banner](.github_resource/github-header-banner.png)

## 🌟 Key Features

### 🔒 True Privacy (Invisibility)
*   **Screen-Share Invisible**: Using native macOS APIs (`sharingType = .none`), the teleprompter window is completely invisible to Zoom, Google Meet, OBS, and standard screenshot tools.
*   **Panic Hide**: Instantly hide the overlay and disable privacy protection with a single global hotkey (`Cmd+Shift+H`).

### 🖱️ Click-Through Mode
*   **Transparent Interaction**: Work on apps *behind* your script. When Click-Through is enabled, the prompter becomes a non-interactive "ghost" layer, letting you click and type in your main presentation or IDE.

### 📱 Remote Control System
*   **Web-Based Remote**: Control your script from any device (Phone, Tablet, or another Laptop) on the same Wi-Fi network.
*   **Real-Time Sync**: Changes to the script or speed on your phone are reflected instantly on the Mac via WebSockets.
*   **Director Mode**: Let someone else manage your script and speed while you focus on the delivery.

---

## ⌨️ Global Hotkeys

Control GhostPrompt even when it's not focused or when Click-Through is enabled.

| Shortcut | Action |
| :--- | :--- |
| `Cmd + Shift + H` | **Show / Hide** entire overlay |
| `Cmd + Shift + P` | Toggle **Privacy Mode** (Invisibility) |
| `Cmd + Shift + C` | Toggle **Click-Through** Mode |
| `Cmd + Shift + Space` | **Play / Pause** scrolling |
| `Arrow Up / Down` | Increase / Decrease **Scroll Speed** |

---

## 🚀 Getting Started

### Prerequisites
*   **macOS 11.0+**
*   **Flutter SDK** (for development)

### Installation
1.  **Clone the Repo**:
    ```bash
    git clone https://github.com/yourusername/GhostLayer_version2.git
    ```
2.  **Install Dependencies**:
    ```bash
    flutter pub get
    cd macos && pod install && cd ..
    ```
3.  **Run in Debug Mode** (Recommended for full feature access):
    ```bash
    flutter run -d macos --debug
    ```

### Using the Remote Control
1.  Launch GhostPrompt.
2.  The app will display a local IP (e.g., `http://192.168.1.15:8080/control`).
3.  Open this link on your smartphone.
4.  Type or paste your script and hit **Play**.

---

## 🏗️ Architecture

*   **Flutter**: Cross-platform UI and state management.
*   **Swift (macOS)**: Native window manipulation (sharing types, mouse event ignoring).
*   **Shelf Server**: Built-in HTTP and WebSocket server for remote control.
*   **Provider**: Reactive state management across services.

---

## 🔧 Technical Details

*   **Invisibility**: Implemented via `NSWindow.sharingType = .none` in the native macOS Runner.
*   **Scrolling**: Smooth 60fps scrolling engine with exponential speed scaling for natural control.
*   **Remote UI**: Mobile-optimized HTML controller served directly from the app's internal assets.

---

## 📜 License
MIT License - see [LICENSE](LICENSE) for details.

---
**Built with ❤️ for presenters who want to look professional.**
