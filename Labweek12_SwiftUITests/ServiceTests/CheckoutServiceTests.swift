//
//  CheckoutServiceTests.swift
//  Labweek12_SwiftUI
//
//  Created by student on 15/05/26.
//

import XCTest
@testable import Labweek12_SwiftUI

final class CheckoutServiceTests: XCTestCase {

    func testCalculateTotalComputesTotalPriceFromCartItemsOnly() {
        let repository = MockProductRepository()
        let service = CheckoutService(repository: repository)
        let product = Product(id: "P-1", name: "Earbuds", price: 200)

        let cart = [
            CartItem(product: product, quantity: 2)
        ]

        let total = service.calculateTotal(cart: cart)

        XCTAssertEqual(total, 400)
    }

    func testApplyDiscountAboveThresholdAppliesDiscount() {
        let repository = MockProductRepository()
        let service = CheckoutService(repository: repository)

        let discountedTotal = service.applyDiscount(total: 200)

        XCTAssertEqual(discountedTotal, 180)
    }

    func testApplyDiscountBelowThresholdDoesNotApplyDiscount() {
        let repository = MockProductRepository()
        let service = CheckoutService(repository: repository)

        let discountedTotal = service.applyDiscount(total: 100)

        XCTAssertEqual(discountedTotal, 100)
    }

    func testCheckoutSuccessfullyProcessesValidCart() async throws {
        let repository = MockProductRepository()
        let service = CheckoutService(repository: repository)
        let product = Product(id: "P-1", name: "Earbuds", price: 200)

        let cart = [
            CartItem(product: product, quantity: 1)
        ]

        let result = try await service.checkout(cart: cart)

        XCTAssertTrue(result)
    }

    func testCheckoutFailsEmptyCartThrowsError() async {
        let repository = MockProductRepository()
        let service = CheckoutService(repository: repository)

        do {
            _ = try await service.checkout(cart: [])
            XCTFail("Expected checkout to throw an error for empty cart")
        } catch {
            let nsError = error as NSError
            XCTAssertEqual(nsError.domain, "CheckoutError")
            XCTAssertEqual(nsError.code, 400)
        }
    }

    func testCheckoutFailsRepositoryFailsReturnsFalse() async throws {
        let repository = MockProductRepository()
        repository.shouldFailSubmit = true

        let service = CheckoutService(repository: repository)
        let product = Product(id: "P-1", name: "Earbuds", price: 200)

        let cart = [
            CartItem(product: product, quantity: 1)
        ]

        let result = try await service.checkout(cart: cart)

        XCTAssertFalse(result)
    }

    func testCalculateShippingFeeStandardReturnsPredefinedFee() {
        let repository = MockProductRepository()
        let service = CheckoutService(repository: repository)

        let fee = service.calculateShippingFee(method: .standard)

        XCTAssertEqual(fee, 50)
    }

    func testCalculateShippingFeeExpressReturnsPredefinedFee() {
        let repository = MockProductRepository()
        let service = CheckoutService(repository: repository)

        let fee = service.calculateShippingFee(method: .express)

        XCTAssertEqual(fee, 150)
    }

    func testCheckoutWithShippingIncludesShippingFee() async throws {
        let repository = MockProductRepository()
        let service = CheckoutService(repository: repository)
        let product = Product(id: "P-1", name: "Earbuds", price: 100)

        let cart = [
            CartItem(product: product, quantity: 1)
        ]

        let result = try await service.checkout(cart: cart, shippingMethod: .standard)

        XCTAssertTrue(result)
        XCTAssertEqual(repository.submittedOrder?.total, 150)
    }

    func testCheckoutWithShippingDiscountAppliedBeforeShipping() async throws {
        let repository = MockProductRepository()
        let service = CheckoutService(repository: repository)
        let product = Product(id: "P-1", name: "Earbuds", price: 200)

        let cart = [
            CartItem(product: product, quantity: 1)
        ]

        let result = try await service.checkout(cart: cart, shippingMethod: .standard)

        XCTAssertTrue(result)
        XCTAssertEqual(repository.submittedOrder?.total, 230)
    }

    func testCheckoutWithShippingCallsRepository() async throws {
        let repository = MockProductRepository()
        let service = CheckoutService(repository: repository)
        let product = Product(id: "P-1", name: "Earbuds", price: 200)

        let cart = [
            CartItem(product: product, quantity: 1)
        ]

        _ = try await service.checkout(cart: cart, shippingMethod: .express)

        XCTAssertTrue(repository.submitOrderCalled)
        XCTAssertNotNil(repository.submittedOrder)
    }
}
