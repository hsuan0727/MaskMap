//
//  MaskMapModel.swift
//  MaskMap
//
//  Created by Hsuan on 2024/5/3.
//

import Foundation
import MapKit

struct MaskMapModel {
    var pharmacyName: String
    var maskAdultCount: Int
    var maskChild: Int
    var coordinates = CLLocationCoordinate2D()
}
