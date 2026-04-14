//
//  Extension+UIImage.swift
//  MaskMap
//
//  Created by Hsuan on 2024/5/17.
//

import Foundation
import UIKit

extension UIImage {
    // 將文字字符串轉換為圖片
    static func imageWithText(text: String, clickItemStatus: ClickItemStatus, size: CGSize) -> UIImage? {
        // 建UIView
        let containerView = UIView(frame: CGRect(origin: .zero, size: size))
        var textColor: UIColor
        switch clickItemStatus {
        case .normal:
            containerView.backgroundColor = UIColor(red: 254 / 255, green: 200 / 255, blue: 28 / 255, alpha: 1)
            // containerView.backgroundColor = #colorLiteral(red: 0.9960784314, green: 0.7843137255, blue: 0.1078543918,
            // alpha: 1) //黃
            textColor = .black
        case .tapped:
            containerView.backgroundColor = UIColor(red: 18 / 255, green: 23 / 255, blue: 142 / 255, alpha: 1)
            // #colorLiteral(red: 0.07042504499, green: 0.08858668472, blue: 0.5581732693, alpha: 1) //藍

            textColor = .white
        }
        // containerView.layer.cornerRadius = 7

        // 建立文字屬性
        let textAttributes: [NSAttributedString.Key: Any] = [
            .font: UIFont.systemFont(ofSize: 14),
            .foregroundColor: textColor
        ]

        // 建帶有屬性的NSAttributedString
        let attributedString = NSAttributedString(string: text, attributes: textAttributes)

        // 將UILabel加到view裡
        let label = UILabel(frame: containerView.bounds)
        label.attributedText = attributedString
        label.textAlignment = .center
        label.numberOfLines = 0
        containerView.addSubview(label)

        let chatBubblePath = UIBezierPath()
        chatBubblePath.move(to: CGPoint(x: size.width / 2, y: size.height))
        chatBubblePath.addLine(to: CGPoint(x: size.width / 2 - 5, y: size.height - 5))
        chatBubblePath.addLine(to: CGPoint(x: 0, y: size.height - 5))
        chatBubblePath.addLine(to: CGPoint(x: .zero, y: 0))
        chatBubblePath.addLine(to: CGPoint(x: size.width, y: 0))
        chatBubblePath.addLine(to: CGPoint(x: size.width, y: size.height - 5))
        chatBubblePath.addLine(to: CGPoint(x: size.width / 2 + 5, y: size.height - 5))
        chatBubblePath.close()

        let chatBubbleLayer = CAShapeLayer()
        chatBubbleLayer.path = chatBubblePath.cgPath

        containerView.layer.mask = chatBubbleLayer

        UIGraphicsBeginImageContextWithOptions(containerView.bounds.size, false, 0)
        guard let context = UIGraphicsGetCurrentContext() else { return nil }
        containerView.layer.render(in: context)
        let image = UIGraphicsGetImageFromCurrentImageContext()

        UIGraphicsEndImageContext()

        return image
    }
}
