//
//  CheckoutService+Shipping.swift
//  Labweek12_SwiftUI
//
//  Created by student on 15/05/26.
//

import Foundation

extension CheckoutService {
    func calculateShippingFee(method: ShippingMethod) -> Double {
        switch method {
        case .standard:
            return 50
        case .express:
            return 150
        }
    }

    func checkout(cart: [CartItem], shippingMethod: ShippingMethod) async throws -> Bool {
        let discountedTotal = applyDiscount(total: calculateTotal(cart: cart))
        let finalTotal = discountedTotal + calculateShippingFee(method: shippingMethod)

        guard discountedTotal > 0 else {
            throw NSError(domain: "CheckoutError", code: 400)
        }

        let order = Order(items: cart, total: finalTotal)
        return try await repository.submitOrder(order)
    }
}
