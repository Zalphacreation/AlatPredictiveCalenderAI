//
//  HelperStructs.swift
//  AlatPredictiveAiCalender
//
//  Created by Aliyu Khalifa on 01/12/2025.
//

import SwiftUI


// Assume this is defined globally or in a separate model file
//struct PaymentInfo: Hashable {
//    let title: String
//    let subtitle: String
//    let amount: String
//}

// Extension for corner radius on specific corners (required by ConfirmPaymentView):
//extension View {
//    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
//        clipShape( RoundedCorner(radius: radius, corners: corners) )
//    }
//}

struct RoundedCorner: Shape {
    var radius: CGFloat = 10.0
    var corners: UIRectCorner = .allCorners

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath( roundedRect: rect,
                                 byRoundingCorners: corners,
                                 cornerRadii: CGSize(width: radius, height: radius) )
        return Path(path.cgPath)
    }
}
//struct HelperStructs_Previews: PreviewProvider {
//    static var previews: some View {
//        HelperStructs()
//    }
//}
