//
//  ProductImplementation.swift
//  Labweek12_SwiftUI
//
//  Created by student on 15/05/26.
//

import Foundation

class ProductImplementation: ProductRepository {
    func fetchProducts() async throws -> [Product] {
        return [
            Product(id: "P-1", name: "Earbuds", price: 200),
            Product(id: "P-2", name: "Charger Macbook", price: 300)
        ]
    }

    func submitOrder(_ order: Order) async throws -> Bool {
        return true
    }
}
