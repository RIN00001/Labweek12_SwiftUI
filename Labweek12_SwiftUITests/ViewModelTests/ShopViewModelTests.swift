//
//  ShopViewModelTests.swift
//  Labweek12_SwiftUI
//
//  Created by student on 15/05/26.
//

import XCTest
@testable import Labweek12_SwiftUI

@MainActor
final class ShopViewModelTests: XCTestCase {

    func testLoadProductSuccessfullyStoresProductsInViewModel() async {
        let repository = MockProductRepository()
        let service = CheckoutService(repository: repository)
        let viewModel = ShopViewModel(service: service)

        await viewModel.loadProducts()

        XCTAssertFalse(viewModel.products.isEmpty)
        XCTAssertEqual(viewModel.products.count, 2)
        XCTAssertEqual(viewModel.products[0].name, "Earbuds")
        XCTAssertFalse(viewModel.isLoading)
        XCTAssertNil(viewModel.error)
    }

    func testAddToCartQuantityIncreasedForExistingProduct() {
        let repository = MockProductRepository()
        let service = CheckoutService(repository: repository)
        let viewModel = ShopViewModel(service: service)
        let product = Product(id: "P-1", name: "Earbuds", price: 200)

        viewModel.addToCart(product: product)
        viewModel.addToCart(product: product)

        XCTAssertEqual(viewModel.cart.count, 1)
        XCTAssertEqual(viewModel.cart[0].quantity, 2)
    }

    func testClearsCartAfterCheckout() async {
        let repository = MockProductRepository()
        let service = CheckoutService(repository: repository)
        let viewModel = ShopViewModel(service: service)
        let product = Product(id: "P-1", name: "Earbuds", price: 200)

        viewModel.addToCart(product: product)

        await viewModel.checkout()

        XCTAssertTrue(viewModel.cart.isEmpty)
    }
}
