//
//  AnnotationContainer.swift
//  MaskMap
//
//  Created by Hsuan on 2024/5/9.
//

import MapKit
import UIKit

// 用來儲存點擊別的選項後的前一個點擊選項
class CluterAnnotationContainer {
    weak var view: MKAnnotationView?
    var annotaions: [MKAnnotation]?

    init(view: MKAnnotationView? = nil, annotaions: [MKAnnotation]? = nil) {
        self.view = view
        self.annotaions = annotaions
    }
}

class MapItemAnnotationContainer {
    weak var view: MKAnnotationView?
    var text: String?

    init(view: MKAnnotationView? = nil, text: String? = "") {
        self.view = view
        self.text = text
    }
}
