import Foundation

// [REQUIREMENT: Enums & State Management]
enum AssetStatus: Codable, Equatable {
    case inStock
    case deployed(assignedTo: String, location: String)
    case maintenance(reason: String)
    case retired
}

// [REQUIREMENT: Abstract Data Types / Protocols]
protocol Valuatable {
    func calculateCurrentValue() -> Double
}

// [REQUIREMENT: Object-Oriented Programming - Base Class]
class Asset: Codable, Identifiable, Valuatable {
    let id: UUID
    let name: String
    var status: AssetStatus
    let purchasePrice: Double
    let purchaseDate: Date
    
    // Define keys for saving to JSON
    private enum CodingKeys: String, CodingKey {
        case id, name, status, purchasePrice, purchaseDate
    }

    init(name: String, price: Double) {
        self.id = UUID()
        self.name = name
        self.status = .inStock
        self.purchasePrice = price
        self.purchaseDate = Date()
    }
    
    var ageInYears: Double {
        return Date().timeIntervalSince(purchaseDate) / 31536000
    }

    func calculateCurrentValue() -> Double {
        return purchasePrice
    }
    
    func details() -> String {
        return "ID: \(id.uuidString.prefix(8)) | Name: \(name) | Status: \(status)"
    }
    
    // [FIX]: Manual Decoding for Base Class
    required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(UUID.self, forKey: .id)
        self.name = try container.decode(String.self, forKey: .name)
        self.status = try container.decode(AssetStatus.self, forKey: .status)
        self.purchasePrice = try container.decode(Double.self, forKey: .purchasePrice)
        self.purchaseDate = try container.decode(Date.self, forKey: .purchaseDate)
    }
    
    // [FIX]: Manual Encoding for Base Class
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id)
        try container.encode(name, forKey: .name)
        try container.encode(status, forKey: .status)
        try container.encode(purchasePrice, forKey: .purchasePrice)
        try container.encode(purchaseDate, forKey: .purchaseDate)
    }
}

// [REQUIREMENT: Inheritance]
class Hardware: Asset {
    let serialNumber: String
    
    private enum CodingKeys: String, CodingKey {
        case serialNumber
    }
    
    init(name: String, price: Double, serial: String) {
        self.serialNumber = serial
        super.init(name: name, price: price)
    }
    
    // [FIX]: Required Initializer for Subclass
    required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.serialNumber = try container.decode(String.self, forKey: .serialNumber)
        try super.init(from: decoder) // Call parent decoder
    }
    
    // [FIX]: Override Encode for Subclass
    override func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(serialNumber, forKey: .serialNumber)
        try super.encode(to: encoder)
    }
    
    override func calculateCurrentValue() -> Double {
        return purchasePrice * pow(0.85, ageInYears)
    }
    
    override func details() -> String {
        return super.details() + " | SN: \(serialNumber)"
    }
}

class Software: Asset {
    let licenseKey: String
    let maxInstalls: Int
    var currentInstalls: Int = 0
    
    private enum CodingKeys: String, CodingKey {
        case licenseKey, maxInstalls, currentInstalls
    }
    
    init(name: String, price: Double, key: String, limit: Int) {
        self.licenseKey = key
        self.maxInstalls = limit
        super.init(name: name, price: price)
    }
    
    // [FIX]: Required Initializer for Subclass
    required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.licenseKey = try container.decode(String.self, forKey: .licenseKey)
        self.maxInstalls = try container.decode(Int.self, forKey: .maxInstalls)
        self.currentInstalls = try container.decode(Int.self, forKey: .currentInstalls)
        try super.init(from: decoder)
    }
    
    override func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(licenseKey, forKey: .licenseKey)
        try container.encode(maxInstalls, forKey: .maxInstalls)
        try container.encode(currentInstalls, forKey: .currentInstalls)
        try super.encode(to: encoder)
    }
    
    var isCompliant: Bool {
        return currentInstalls <= maxInstalls
    }
}