//
//  CheckoutService.swift
//  Labweek12_SwiftUI
//
//  Created by student on 15/05/26.
//

import Foundation

class CheckoutService {
    let repository: ProductRepository

    init(repository: ProductRepository) {
        self.repository = repository
    }

    func calculateTotal(cart: [CartItem]) -> Double {
        cart.reduce(0) { $0 + $1.product.price * Double($1.quantity) }
    }

    func applyDiscount(total: Double) -> Double {
        return total > 100 ? total * 0.9 : total
    }

    func checkout(cart: [CartItem]) async throws -> Bool {
        let total = applyDiscount(total: calculateTotal(cart: cart))

        guard total > 0 else {
            throw NSError(domain: "CheckoutError", code: 400)
        }

        let order = Order(items: cart, total: total)
        return try await repository.submitOrder(order)
    }

    func getProducts() async throws -> [Product] {
        try await repository.fetchProducts()
    }
}
