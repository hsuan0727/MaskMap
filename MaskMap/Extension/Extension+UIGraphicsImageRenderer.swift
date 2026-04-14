//
//  Extension+UIGraphicsImageRenderer.swift
//  MaskMap
//
//  Created by Hsuan on 2024/5/15.
//

import MapKit
import UIKit

extension UIGraphicsImageRenderer {
    static func image(for annotations: [MKAnnotation], in rect: CGRect, clickStatus: ClickItemStatus) -> UIImage {
        let renderer = UIGraphicsImageRenderer(size: rect.size)

        let totalCount = annotations.count
        let countText = "\(totalCount)"

        return renderer.image { _ in
            UIBezierPath(ovalIn: rect).fill()
            switch clickStatus {
            case .normal:
                UIColor(red: 254 / 255, green: 200 / 255, blue: 28 / 255, alpha: 1).setFill()
            // #colorLiteral(red: 0.9960784314, green: 0.7843137255, blue: 0.1098039216, alpha: 1).setFill() // 黃
            case .tapped:
                UIColor(red: 18 / 255, green: 23 / 255, blue: 142 / 255, alpha: 1).setFill()
                // #colorLiteral(red: 0.07042504499, green: 0.08858668472, blue: 0.5581732693, alpha: 1).setFill() // 藍
            }

            let piePath = UIBezierPath()
            piePath.addArc(
                withCenter: CGPoint(x: 20, y: 20),
                radius: 20,
                startAngle: 0,
                endAngle: (CGFloat.pi * 2.0 * CGFloat(totalCount)) / CGFloat(totalCount),
                clockwise: true
            )
            piePath.addLine(to: CGPoint(x: 20, y: 20))
            piePath.close()
            piePath.fill()
            UIColor(red: 255 / 255, green: 255 / 255, blue: 255 / 255, alpha: 1).setFill()
            // #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1).setFill() 白
            UIBezierPath(ovalIn: CGRect(x: 8, y: 8, width: 24, height: 24)).fill()

            countText.drawForCluster(in: rect)
        }
    }
}
