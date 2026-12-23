import Foundation

public struct LooseInkPalette: Codable, Sendable, Equatable {
    public let canvas: String
    public let surface: String
    public let text: String
    public let secondary: String
    public let action: String
    public let onAction: String
    public let success: String
    public let danger: String
}

public struct LooseInkGeometry: Codable, Sendable, Equatable {
    public let grid: Int
    public let controlRadius: Int
    public let panelRadius: Int
    public let touchTarget: Int
}

public struct LooseInkMotionMs: Codable, Sendable, Equatable {
    public let press: Int
    public let state: Int
    public let enter: Int
    public let sheet: Int
    public let reduced: Int
}

public struct LooseInkBrandInk: Codable, Sendable, Equatable {
    public let ink: String
    public let paper: String
}

public struct LooseInkTokens: Codable, Sendable, Equatable {
    public let light: LooseInkPalette
    public let dark: LooseInkPalette
    public let geometry: LooseInkGeometry
    public let motionMs: LooseInkMotionMs
    public let easeOut: [Double]
    public let brand: LooseInkBrandInk
}

public struct LooseInkProduct: Codable, Sendable, Equatable {
    public let name: String
    public let tile: String
}

public enum DADGBrandError: Error {
    case missingResource(String)
}

public enum DADGBrand {
    public static func loadTokens() throws -> LooseInkTokens {
        guard let url = Bundle.module.url(forResource: "tokens", withExtension: "json") else {
            throw DADGBrandError.missingResource("tokens.json")
        }
        let data = try Data(contentsOf: url)
        return try JSONDecoder().decode(LooseInkTokens.self, from: data)
    }

    public static func loadCatalog() throws -> [String: LooseInkProduct] {
        guard let url = Bundle.module.url(forResource: "catalog", withExtension: "json") else {
            throw DADGBrandError.missingResource("catalog.json")
        }
        let data = try Data(contentsOf: url)
        return try JSONDecoder().decode([String: LooseInkProduct].self, from: data)
    }
}
