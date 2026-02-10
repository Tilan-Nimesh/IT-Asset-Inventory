import Foundation

// Global instances
let manager = InventoryManager()
var isRunning = true

print("=== SWIFT VAULT: IT ASSET MANAGER ===")

while isRunning {
    print("\nMENU:")
    print("1. Add Hardware (Laptop/Server)")
    print("2. Add Software License")
    print("3. List All Assets")
    print("4. Device Handover (Deploy to User)")
    print("5. Device Takeover (Return to Stock)")
    print("6. Run Financial Audit")
    print("7. Run Analytics")
    print("8. Export to CSV (Excel)")
    print("9. Exit")
    
    print("Select option: ", terminator: "")
    
    if let input = readLine(), let choice = Int(input) {
        
        switch choice {
        case 1:
            print("Enter Name: ", terminator: "")
            let name = readLine() ?? "Unknown"
            print("Enter Price: ", terminator: "")
            let price = Double(readLine() ?? "0") ?? 0.0
            print("Enter Serial Number: ", terminator: "")
            let serial = readLine() ?? "SN-000"
            
            let hw = Hardware(name: name, price: price, serial: serial)
            manager.addAsset(hw)
            
        case 2:
            print("Enter Software Name: ", terminator: "")
            let name = readLine() ?? "Unknown"
            print("Enter Price: ", terminator: "")
            let price = Double(readLine() ?? "0") ?? 0.0
            
            let sw = Software(name: name, price: price, key: "KEY-123", limit: 5)
            manager.addAsset(sw)
            
        case 3:
            manager.listAssets()
            
        case 4: // HANDOVER
            manager.listAssets()
            print("Enter Index to Handover: ", terminator: "")
            if let idxStr = readLine(), let idx = Int(idxStr) {
                print("Handover to User (Name): ", terminator: "")
                let user = readLine() ?? "Employee"
                // Adjust for 0-based index (User types 1, we need 0)
                manager.deployAsset(index: idx - 1, user: user) 
            }

        case 5: // TAKEOVER
            manager.listAssets()
            print("Enter Index to Takeover (Return): ", terminator: "")
            if let idxStr = readLine(), let idx = Int(idxStr) {
                manager.returnAsset(index: idx - 1)
            }

        case 6:
            FinanceEngine.generateFinancialReport(assets: manager.getAssets())
            
        case 7:
            print("Initiating background backup...", terminator: "")
            // [CONCURRENCY REQUIREMENT]
            Task {
                await StorageHandler().performCloudBackup()
            }
            Thread.sleep(forTimeInterval: 2.0) // Just for visual effect
            print("\nDone.")

        case 8:
            print("Exporting to Excel (CSV)...")
            manager.exportToCSV()

        case 9:
            isRunning = false
            print("Exiting...")
            
        default:
            print("Invalid option.")
        }
        
    } else {
        print("Please enter a valid number.")
    }
}