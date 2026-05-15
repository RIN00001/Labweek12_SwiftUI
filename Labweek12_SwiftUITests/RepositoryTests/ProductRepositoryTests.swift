//
//  ProductRepositoryTests.swift
//  Labweek12_SwiftUI
//
//  Created by student on 15/05/26.
//

import XCTest
@testable import Labweek12_SwiftUI

final class ProductRepositoryTests: XCTestCase {

    func testFetchProductReturnsAvailableProducts() async throws {
        let repository = ProductImplementation()

        let products = try await repository.fetchProducts()

        XCTAssertFalse(products.isEmpty)
        XCTAssertEqual(products.count, 2)
        XCTAssertEqual(products[0].id, "P-1")
        XCTAssertEqual(products[0].name, "Earbuds")
        XCTAssertEqual(products[0].price, 200)
    }

    func testSubmitOrderReturnsSuccessAfterSubmittingValidOrder() async throws {
        let repository = ProductImplementation()
        let product = Product(id: "P-1", name: "Earbuds", price: 200)
        let cart = [
            CartItem(product: product, quantity: 1)
        ]
        let order = Order(items: cart, total: 180)

        let result = try await repository.submitOrder(order)

        XCTAssertTrue(result)
    }
}
