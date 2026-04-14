//
//  MapItemAnnotationView.swift
//  MaskMap
//
//  Created by Hsuan on 2024/4/25.
//

import Foundation
import MapKit

class MapItemAnnotationView: MKAnnotationView {
    override var annotation: MKAnnotation? {
        didSet {
            guard let mapItem = annotation as? MapItem else { return }
            clusteringIdentifier = "MapItemAnnotationView"
            image = mapItem.image
            self.centerOffset = CGPoint(x: 0, y: -21) // 將尖角移至經緯度上
        }
    }

    override func setSelected(_ selected: Bool, animated _: Bool) {
        let text = (annotation as? MapItem)?.features.properties.name ?? ""
        let size = CGSize(width: 80, height: 45)
        // 點擊變深藍色
        let selectedImage = UIImage.imageWithText(text: text, clickItemStatus: .tapped, size: size) ?? UIImage()
        let unSelectedImage = UIImage.imageWithText(text: text, clickItemStatus: .normal, size: size) ?? UIImage()
        image = selected ? selectedImage : unSelectedImage
    }
}
