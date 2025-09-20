//
//  Untitled.swift
//  kerilProject
//
//  Created by Kirill Kuznetsov on 20.09.2025.
//

import UIKit

extension UIStackView {
    func addArrangedSubviews(_ views: [UIView]) {
        views.forEach { addArrangedSubview($0) }
    }
}
