import SwiftUI
import CoreBluetooth

final class BLEScanner: NSObject, ObservableObject, CBCentralManagerDelegate {
    @Published var status = "Bluetooth not started"
    @Published var devices: [String] = []
    private var manager: CBCentralManager!
    func start() { manager = CBCentralManager(delegate: self, queue: .main) }
    func centralManagerDidUpdateState(_ central: CBCentralManager) {
        switch central.state {
        case .poweredOn:
            status = "Bluetooth ready — scanning"
            devices = []
            central.scanForPeripherals(withServices: nil)
        case .poweredOff: status = "Bluetooth is off"
        case .unauthorized: status = "Bluetooth permission not granted"
        default: status = "Bluetooth unavailable"
        }
    }
    func centralManager(_ central: CBCentralManager, didDiscover peripheral: CBPeripheral,
                        advertisementData: [String : Any], rssi RSSI: NSNumber) {
        let name = peripheral.name ?? "Unknown Bluetooth device"
        if !devices.contains(name) { devices.append(name) }
    }
}

struct DeviceView: View {
    @StateObject private var scanner = BLEScanner()
    var body: some View {
        List {
            Section("Bluetooth") {
                Text(scanner.status)
                Button("Scan nearby devices") { scanner.start() }
                ForEach(scanner.devices, id: \.self) { Text($0) }
            }
            Section("Installation status") {
                Text("Not implemented yet")
                    .foregroundStyle(.orange)
                Text("Finding a BLE device does not establish the Mi Band 11 authentication or file-transfer protocol. A tested protocol implementation is required before installing faces or apps.")
                    .font(.footnote).foregroundStyle(.secondary)
            }
        }.navigationTitle("Device")
    }
}
