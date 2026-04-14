//
//  ClusterAnnotationView.swift
//  MaskMap
//
//  Created by Hsuan on 2024/4/25.
//

import Foundation
import MapKit
import SnapKit

class ClusterAnnotationView: MKAnnotationView {

    override var annotation: MKAnnotation? {
        didSet {
            guard let cluster = annotation as? MKClusterAnnotation else { return }
            let rect = CGRect(x: 0, y: 0, width: 40, height: 40)
            image = UIGraphicsImageRenderer.image(for: cluster.memberAnnotations, in: rect, clickStatus: .normal)
        }

    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        let annotations = (annotation as? MKClusterAnnotation)?
            .memberAnnotations ?? []
        let rect = CGRect(x: 0, y: 0, width: 40, height: 40)
        image = selected ? UIGraphicsImageRenderer.image(for: annotations, in: rect, clickStatus: .tapped) :
            UIGraphicsImageRenderer.image(for: annotations, in: rect, clickStatus: .normal)
    }
}

class ClusterItem: MKClusterAnnotation {

    var image: UIImage = .init()
    var featuresList: [Features]

    init(data: [Features], memberAnnotations: [MKAnnotation]) {
        self.featuresList = data

        let rect = CGRect(x: 0, y: 0, width: 40, height: 40)
        self.image = UIGraphicsImageRenderer.image(for: memberAnnotations, in: rect, clickStatus: .normal)
        super.init(memberAnnotations: memberAnnotations)
    }
}
