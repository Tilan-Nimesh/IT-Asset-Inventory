import Foundation

class FinanceEngine {
    // [REQUIREMENT: Structured Programming - Static Helper Methods]
    
    static func generateFinancialReport(assets: [Asset]) {
        print("\n--- FINANCIAL AUDIT ---")
        
        var totalInitial = 0.0
        var totalCurrent = 0.0
        
        for asset in assets {
            let current = asset.calculateCurrentValue()
            totalInitial += asset.purchasePrice
            totalCurrent += current
            
            // formatting to 2 decimal places
            let loss = asset.purchasePrice - current
            print("\(asset.name): Bought $\(String(format: "%.2f", asset.purchasePrice)) -> Now $\(String(format: "%.2f", current)) (Loss: $\(String(format: "%.2f", loss)))")
        }
        
        print("-----------------------")
        print("Total Portfolio Value: $\(String(format: "%.2f", totalCurrent))")
    }
}