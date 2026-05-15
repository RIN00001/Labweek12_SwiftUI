//
//  ProductRepositories.swift
//  Labweek12_SwiftUI
//
//  Created by student on 15/05/26.
//

import Foundation

protocol ProductRepository {
    func fetchProducts() async throws -> [Product]
    func submitOrder(_ order: Order) async throws -> Bool
}
