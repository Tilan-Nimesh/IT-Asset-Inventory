import Foundation

class ReportService {
    
    static func runAnalytics(assets: [Asset]) {
        print("\n--- ANALYTICS REPORT ---")
        
        // [REQUIREMENT: Functional Programming - Filter]
        let deployedAssets = assets.filter { asset in
            if case .deployed = asset.status { return true }
            return false
        }
        print("1. Currently Deployed Items: \(deployedAssets.count)")
        
        // [REQUIREMENT: Functional Programming - Map]
        let assetNames = assets.map { $0.name }
        print("2. Catalog: \(assetNames.joined(separator: ", "))")
        
        // [REQUIREMENT: Functional Programming - Reduce]
        let totalSpend = assets.reduce(0.0) { result, asset in
            return result + asset.purchasePrice
        }
        print("3. Total Historical Spend: $\(totalSpend)")
    }
}