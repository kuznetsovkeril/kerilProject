//
//  UIView+add.swift
//  kerilProject
//
//  Created by Kirill Kuznetsov on 20.09.2025.
//

import UIKit

extension UIView {
    func addSubviews(_ views: [UIView]) {
        views.forEach { addSubview($0) }
    }
}
