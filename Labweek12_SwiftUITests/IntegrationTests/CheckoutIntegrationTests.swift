//
//  CheckoutIntegrationTests.swift
//  Labweek12_SwiftUI
//
//  Created by student on 15/05/26.
//

import XCTest
@testable import Labweek12_SwiftUI

final class CheckoutIntegrationTests: XCTestCase {

    func testCheckOutFullFlowProcessesValidCartAndReturnsSuccess() async throws {
        let repository = ProductImplementation()
        let service = CheckoutService(repository: repository)

        let products = try await service.getProducts()

        XCTAssertFalse(products.isEmpty)

        let cart = [
            CartItem(product: products[0], quantity: 1)
        ]

        let result = try await service.checkout(cart: cart)

        XCTAssertTrue(result)
    }
}
