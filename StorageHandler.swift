import Foundation

class StorageHandler {
    private let fileURL = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0].appendingPathComponent("inventory_v1.json")
    
    // [REQUIREMENT: Exception Handling (Do-Try-Catch)]
    func save(assets: [Asset]) {
        do {
            let data = try JSONEncoder().encode(assets)
            try data.write(to: fileURL)
            print(" -> [System] Auto-save successful.")
        } catch {
            print(" -> [Error] Failed to save data: \(error.localizedDescription)")
        }
    }
    
    // [REQUIREMENT: Concurrency (Async/Await)]
    func performCloudBackup() async {
        print(" -> [Background] Starting cloud backup...")
        // Simulating a network delay
        try? await Task.sleep(nanoseconds: 2 * 1_000_000_000) 
        print(" -> [Background] Backup Complete. Data synced to remote server.")
    }
}