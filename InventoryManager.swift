import Foundation

class InventoryManager {
    private var assets: [Asset] = []
    private let storage = StorageHandler()
    
    // Observer Pattern: Automatically saves whenever the array changes
    var onInventoryChange: (() -> Void)?
    
    func addAsset(_ asset: Asset) {
        assets.append(asset)
        storage.save(assets: assets)
        print(" -> [Success] Added \(asset.name)")
    }
    
    func listAssets() {
        if assets.isEmpty {
            print("Inventory is empty.")
        } else {
            for (index, asset) in assets.enumerated() {
                print("\(index + 1). \(asset.details())")
            }
        }
    }
    
    func getAssets() -> [Asset] {
        return assets
    }
    
    // HANDOVER Logic
    func deployAsset(index: Int, user: String) {
        guard index >= 0 && index < assets.count else {
            print(" -> [Error] Invalid Index")
            return
        }
        assets[index].status = .deployed(assignedTo: user, location: "Main Office")
        storage.save(assets: assets)
        print(" -> [Handover] Asset deployed to \(user).")
    }
    
    // TAKEOVER Logic (New)
    func returnAsset(index: Int) {
        guard index >= 0 && index < assets.count else {
            print(" -> [Error] Invalid Index")
            return
        }
        let asset = assets[index]
        if case .deployed(let user, _) = asset.status {
            assets[index].status = .inStock
            storage.save(assets: assets)
            print(" -> [Takeover] Success: \(asset.name) returned from \(user).")
        } else {
            print(" -> [Error] Item is not currently deployed.")
        }
    }

    // CSV EXPORT Logic (New)
    func exportToCSV() {
        var csvText = "ID,Name,Type,Price,Status\n"
        for asset in assets {
            let type = (asset is Hardware) ? "Hardware" : "Software"
            var statusString = "Unknown"
            switch asset.status {
            case .inStock: statusString = "In Stock"
            case .deployed(let user, _): statusString = "Deployed: \(user)"
            case .maintenance: statusString = "Maintenance"
            case .retired: statusString = "Retired"
            }
            csvText.append("\(asset.id),\(asset.name),\(type),\(asset.purchasePrice),\(statusString)\n")
        }
        
        // Save to Documents
        if let dir = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first {
            let fileURL = dir.appendingPathComponent("Inventory_Export.csv")
            try? csvText.write(to: fileURL, atomically: true, encoding: .utf8)
            print(" -> [Success] Exported to: \(fileURL.path)")
        }
    }
}