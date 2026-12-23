import Testing
@testable import DADGBrand

@Test func tokensLoadWithBrandInkAndPalettes() throws {
    let tokens = try DADGBrand.loadTokens()
    #expect(tokens.brand.ink == "#092F43")
    #expect(tokens.brand.paper == "#FFF8E5")
    #expect(tokens.light.action == "#005BC5")
    #expect(tokens.dark.action == "#38BDF8")
    #expect(tokens.geometry.touchTarget == 44)
}

@Test func catalogLoadsProducts() throws {
    let catalog = try DADGBrand.loadCatalog()
    #expect(catalog.count >= 20)
    #expect(catalog["dadg"]?.name == "DADG")
    #expect(catalog["check-in"]?.tile == "#FFE28A")
}
