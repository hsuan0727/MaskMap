//
//  MapItem.swift
//  MaskMap
//
//  Created by Hsuan on 2024/4/25.
//

import MapKit

class MapItem: NSObject, MKAnnotation {
    let coordinate: CLLocationCoordinate2D
    var image: UIImage = .init()
    var features: Features

    init(data: Features) {
        let latRand = data.geometry.latitude ?? 0.0
        let lonRand = data.geometry.longitude ?? 0.0
        let location = CLLocationCoordinate2D(latitude: latRand, longitude: lonRand)
        self.coordinate = location
        self.features = data

        let size = CGSize(width: 80, height: 45)
        self.image = UIImage
            .imageWithText(text: data.properties.name, clickItemStatus: .normal, size: size) ?? UIImage()
    }
}
