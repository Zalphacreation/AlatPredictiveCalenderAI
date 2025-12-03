//
//  PaymentInfo.swift
//  AlatPredictiveAiCalender
//
//  Created by Aliyu Khalifa on 01/12/2025.
//
//
//import SwiftUI
//struct PaymentInfo {
//    let title: String
//    let subtitle: String
//    let amount: String
//}
struct PaymentInfo: Hashable, Equatable {
    let title: String
    let subtitle: String
    let amount: String
  //  let accountNumber: String

    // Add these conformance methods
    static func == (lhs: PaymentInfo, rhs: PaymentInfo) -> Bool {
        return lhs.title == rhs.title &&
               lhs.subtitle == rhs.subtitle &&
               lhs.amount == rhs.amount
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(title)
        hasher.combine(subtitle)
        hasher.combine(amount)
    }
}
