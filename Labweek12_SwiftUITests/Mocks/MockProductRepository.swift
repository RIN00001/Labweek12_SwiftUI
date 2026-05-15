//
//  MockProductrepository.swift
//  Labweek12_SwiftUI
//
//  Created by student on 15/05/26.
//

import Foundation
@testable import Labweek12_SwiftUI

class MockProductRepository: ProductRepository {
    var shouldFailFetch = false
    var shouldFailSubmit = false
    var submitOrderCalled = false
    var submittedOrder: Order?

    var products: [Product] = [
        Product(id: "P-1", name: "Earbuds", price: 200),
        Product(id: "P-2", name: "Charger Macbook", price: 300)
    ]

    func fetchProducts() async throws -> [Product] {
        if shouldFailFetch {
            throw NSError(domain: "FetchError", code: 500)
        }

        return products
    }

    func submitOrder(_ order: Order) async throws -> Bool {
        submitOrderCalled = true
        submittedOrder = order

        if shouldFailSubmit {
            return false
        }

        return true
    }
}
