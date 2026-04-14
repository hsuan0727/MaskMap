//
//  MaskMapViewController.swift
//  MaskMap
//
//  Created by Hsuan on 2024/4/25.
//

import MapKit
import SnapKit
import UIKit

enum ClickItemStatus {
    case normal
    case tapped
}

class MaskMapViewController: UIViewController {
    private lazy var mapView = MKMapView()
    private var detailListButton = UIButton()
    private var myLocationButton = UIButton()
    private var userCircleButton = UIButton()
    var showMaskDetailClosure: ((ShowPage) -> Void)?
    private var maskDataResponse: MaskDataResponse = .init()
    weak var maskMapDetailViewController: MaskMapDetailViewController? // 持有下一頁的vc

    private var isDrawingCircle = false // 用於判斷是否點擊繪圖按鈕
    private var panGesture = UIPanGestureRecognizer()
    private var pathCoordinate: [CLLocationCoordinate2D] = [] // 存取圈選路線的經緯度，用於點擊刪除mapview上所繪的圖(經緯度)
    private var isCompleteCircle = false // 用於判斷是否已經圈選了一個範圍
    private var allAnnotations: [MKAnnotation] = [] // 儲存用於比對手勢結束時是否在圈選範圍內，這裡是一開始儲存的所有item view
    private var circleAnnotations: [MKAnnotation] = [] // 用於儲存被圈選範圍內的item view，為了要秀圈選的item view
    private var visibleAnnotations = [MKAnnotation]() // 存取目前畫面上的可視範圍的annotations

    init(response: MaskDataResponse) {
        super.init(nibName: nil, bundle: nil)
        self.maskDataResponse = response
        print(response.features.first as Any)
    }

    @available(*, unavailable)
    required init?(coder _: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        self.setUI()
        self.registerGesture()
    }

    private func setUI() {
        self.setMapView()
        self.setDetailListButton()
        self.setMyLocationButton()
        self.setCircleButton()
    }

    private func registerGesture() {
        self.panGesture = UIPanGestureRecognizer(target: self, action: #selector(self.panGesture(sender:)))
        self.panGesture.delegate = self
        self.mapView.addGestureRecognizer(self.panGesture)
    }

    private func setMapView() {
        let _ = LocationService.shared  // 開始定位
        
        self.mapView = MKMapView(frame: CGRect(
            x: 0,
            y: 0,
            width: UIScreen.main.bounds.width,
            height: UIScreen.main.bounds.height
        ))

        // 一開始先設定在使用者的位置
        self.tapUserLocation()

        self.mapView.register(
            MapItemAnnotationView.self,
            forAnnotationViewWithReuseIdentifier: MKMapViewDefaultAnnotationViewReuseIdentifier
        )

        self.mapView.register(
            ClusterAnnotationView.self,
            forAnnotationViewWithReuseIdentifier: MKMapViewDefaultClusterAnnotationViewReuseIdentifier
        )

        self.mapView.delegate = self

        for model in makePharmacyCoordinates(self.maskDataResponse) {
            let annotation = MapItem(data: model)
            self.mapView.addAnnotation(annotation)
            self.allAnnotations.append(annotation) // 先存起來後面重新放入資料時使用
        }

        view.addSubview(self.mapView)
        self.mapView.snp.makeConstraints { make in
            make.top.bottom.left.right.equalToSuperview()
        }
    }

    private func setButtonShadow(button: UIButton, image: UIImage? = UIImage()) {
        button.backgroundColor = UIColor(red: 255 / 255, green: 255 / 255, blue: 255 / 255, alpha: 1)
        button.setTitleColor(.black, for: .normal)
        button.layer.cornerRadius = 10
        button.layer.shadowColor = UIColor.black.cgColor
        button.layer.shadowRadius = 2
        button.layer.shadowOffset = CGSize(width: 0, height: 2)
        button.layer.shadowOpacity = 0.6
        button.titleLabel?.font = UIFont.systemFont(ofSize: 14)
        button.setImage(image, for: .normal)
        button.imageView?.contentMode = .scaleAspectFit
        var config = button.configuration ?? UIButton.Configuration.plain()
        config.contentInsets = NSDirectionalEdgeInsets(top: 8.0, leading: 8.0, bottom: 8.0, trailing: 8.0)
        button.configuration = config
    }

    private func setDetailListButton() {
        self.setButtonShadow(button: self.detailListButton)
        self.detailListButton.setTitle("列表頁", for: .normal)
        self.detailListButton.addTarget(self, action: #selector(self.tapDetailList), for: .touchUpInside)

        view.addSubview(self.detailListButton)
        self.detailListButton.snp.makeConstraints { make in
            make.bottom.equalToSuperview().inset(70)
            make.left.equalToSuperview().offset(20)
            make.height.equalTo(40)
            make.width.equalTo(70)
        }
    }

    private func setMyLocationButton() {
        let image = UIImage(resource: .iconNavigation)
        self.setButtonShadow(
            button: self.myLocationButton,
            image: image
        )
        self.myLocationButton.layer.cornerRadius = 18
        self.myLocationButton.addTarget(self, action: #selector(self.tapUserLocation), for: .touchUpInside)

        view.addSubview(self.myLocationButton)
        self.myLocationButton.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(120)
            make.right.equalToSuperview().offset(-20)
            make.width.height.equalTo(36)
        }
    }

    private func setCircleButton() {
        let image = UIImage(resource: .iconUserCheck)
        self.setButtonShadow(
            button: self.userCircleButton,
            image: image
        )
        self.userCircleButton.layer.cornerRadius = 18
        self.userCircleButton.addTarget(self, action: #selector(self.tapUserCircle), for: .touchUpInside)

        view.addSubview(self.userCircleButton)
        self.userCircleButton.snp.makeConstraints { make in
            make.top.equalTo(self.myLocationButton.snp.bottom).offset(10)
            make.right.equalToSuperview().offset(-20)
            make.width.height.equalTo(36)
        }
    }

    @objc
    private func tapUserLocation() {
        print("目前使用者位置")
        let lat = LocationService.shared.manager.location?.coordinate.latitude ?? DefaultDataObject.shared.latitude
        let lon = LocationService.shared.manager.location?.coordinate.longitude ?? DefaultDataObject.shared.lontitude
        let centerCoordinate = CLLocationCoordinate2D(latitude: lat, longitude: lon)
        let span = MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
        let region = MKCoordinateRegion(center: centerCoordinate, span: span)
        self.mapView.setRegion(region, animated: false)
        self.mapView.showsUserLocation = true
    }

    @objc
    private func tapUserCircle(_ sender: UIButton) {
        print("點擊圈選")
        let image = sender.isSelected ? UIImage(resource: .iconUserCheck) : UIImage(resource: .iconUserX)
        self.userCircleButton.setImage(image, for: .normal)

        switch sender.isSelected {
        case true:
            self.mapView.isScrollEnabled = true
            for overlay in self.mapView.overlays { // 把圈選在地圖上的線跟多邊形圖全部清掉
                self.mapView.removeOverlay(overlay)
            }
            self.isCompleteCircle = false
            self.mapView.removeAnnotations(self.circleAnnotations) // 清除被圈選的範圍
            // 再把一開始存的全部資料放入
            for model in self.allAnnotations {
                self.mapView.addAnnotation(model)
            }
        case false:
            self.mapView.isScrollEnabled = false

            let rect = self.mapView.visibleMapRect // 儲存可視範圍的annotations
            self.visibleAnnotations = self.mapView.annotations(in: rect).compactMap { $0 as? MKAnnotation }
            self.mapView.removeAnnotations(self.mapView.annotations)
        }
        sender.isSelected.toggle()
        self.isDrawingCircle.toggle()

        self.pathCoordinate = [] // 把畫好儲存的圖都清掉 不然會從停下的點繼續畫
        let polygon = MKPolygon(coordinates: &self.pathCoordinate, count: self.pathCoordinate.count)
        self.mapView.addOverlay(polygon)
    }

    @objc
    func panGesture(sender: UIPanGestureRecognizer) {
        let location = sender.location(in: self.mapView)
        let coordinate = self.mapView.convert(location, toCoordinateFrom: self.mapView)
        self.pathCoordinate.append(coordinate)

        switch sender.state {
        case .began:
            self.handlePanBegan()
        case .changed:
            self.handlePanChanged()
        case .ended:
            self.handlePanEnded()
        default:
            break
        }
    }

    private func handlePanBegan() {
        if self.pathCoordinate.count > 1 { // 有數量代表已經畫過圖了
            self.mapView.isScrollEnabled = true
            self.isCompleteCircle = true
        }
    }

    private func handlePanChanged() {
        if !self.isCompleteCircle {
            self.drawPolyline()
        }
    }

    private func handlePanEnded() {
        if !self.isCompleteCircle {
            self.drawPolygon()
            self.updateAnnotations() // 記錄圈起的item
        }
    }

    private func drawPolyline() {
        let polyline = MKPolyline(coordinates: pathCoordinate, count: pathCoordinate.count)
        self.mapView.addOverlay(polyline)
    }

    private func drawPolygon() {
        let polygon = MKPolygon(coordinates: pathCoordinate, count: pathCoordinate.count)
        self.mapView.addOverlay(polygon)
    }

    private func updateAnnotations() {
        var saveShowMKPoints: [MKMapPoint] = []
        var circleCoordinates: [CLLocationCoordinate2D] = []

        if let polygon = mapView.overlays.last as? MKPolygon,
           let render = mapView.renderer(for: polygon) as? MKPolygonRenderer
        {
            let annotations = self.visibleAnnotations
            for annotation in annotations {
                let mapPoint = MKMapPoint(annotation.coordinate)
                let point = render.point(for: mapPoint)
                if render.path.contains(point) {
                    saveShowMKPoints.append(mapPoint)
                }
            }
        }

        circleCoordinates = saveShowMKPoints.map(\.coordinate) // MKMapPoint轉成CLLocationCoordinate2D

        for model in compareCoordinates(coordinates: circleCoordinates) {
            let annotation = MapItem(data: model)
            self.mapView.addAnnotation(annotation)
            self.circleAnnotations.append(annotation)
        }
    }

    @objc
    private func tapDetailList() {
        print("列表頁按鈕")
        if let closure = showMaskDetailClosure {
            closure(.showDetailList)
        }
    }

    private func UsertapLocation(lat: Double, lon: Double) {
        print("使用者點擊位置")
        let centerCoordinate = CLLocationCoordinate2D(latitude: lat, longitude: lon)
        let span = MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
        let region = MKCoordinateRegion(center: centerCoordinate, span: span)
        self.mapView.setRegion(region, animated: false)
        self.mapView.showsUserLocation = true
    }
}

// MARK: MKMapViewDelegate

extension MaskMapViewController: MKMapViewDelegate {
    func mapView(_ mapView: MKMapView, viewFor annotation: MKAnnotation) -> MKAnnotationView? {
        switch annotation {
        case is MKClusterAnnotation:
            let clusterView = mapView.dequeueReusableAnnotationView(
                withIdentifier: MKMapViewDefaultClusterAnnotationViewReuseIdentifier,
                for: annotation
            )
            return clusterView
        case is MapItem:
            let annotationView = mapView.dequeueReusableAnnotationView(
                withIdentifier: MKMapViewDefaultAnnotationViewReuseIdentifier,
                for: annotation
            )
            return annotationView
        case is MKPointAnnotation:
            let pointAnnotation = mapView.dequeueReusableAnnotationView(withIdentifier: "landmark", for: annotation)
            return pointAnnotation
        case is MKUserLocation:
            return MKUserLocationView()
        default:
            return MKPinAnnotationView()
        }
    }

    func mapView(_: MKMapView, rendererFor overlay: MKOverlay) -> MKOverlayRenderer {
        switch overlay {
        case is MKPolyline:
            if let routePolyline = overlay as? MKPolyline {
                let renderer = MKPolylineRenderer(polyline: routePolyline)
                renderer.strokeColor = UIColor.blue.withAlphaComponent(0.5)
                renderer.lineWidth = 1
                return renderer
            }
        case is MKPolygon:
            if let polygon = overlay as? MKPolygon {
                let renderer = MKPolygonRenderer(polygon: polygon)
                renderer.fillColor = .blue.withAlphaComponent(0.5)
                renderer.strokeColor = .blue
                renderer.lineWidth = 1
                return renderer
            }
        default:
            break
        }
        return MKOverlayRenderer(overlay: overlay)
    }

    func mapView(_: MKMapView, didSelect view: MKAnnotationView) {
        var featuresList = [Features]()
        switch view {
        case is ClusterAnnotationView: // 叢集資料
            if let featuresList = (view.annotation as? MKClusterAnnotation)?.memberAnnotations
                .compactMap({ ($0 as? MapItem)?.features })
            {
                presentModal(featuresList: featuresList)
            }
        case is MapItemAnnotationView: // 單一地標
            guard let features = (view.annotation as? MapItem)?.features else { return }
            featuresList.append(features)
            presentModal(featuresList: featuresList) // 跳頁
        default:
            break
        }
    }

    func mapView(_: MKMapView, didDeselect _: MKAnnotationView) {
        // 收起彈出的詳細頁
        self.maskMapDetailViewController?.dismiss(animated: true, completion: nil)
    }
}

extension MaskMapViewController {
    private func compareCoordinates(coordinates: [CLLocationCoordinate2D]) -> [Features] {
        // 比對是否在圈選範圍內
        var featuresList = [Features]()

        for annotation in self.visibleAnnotations {
            let latRand = String(format: "%.6f", annotation.coordinate.latitude)
            let lonRand = String(format: "%.6f", annotation.coordinate.longitude)

            for coordinate in coordinates {
                let formatlat = String(format: "%.6f", coordinate.latitude)
                let formatlon = String(format: "%.6f", coordinate.longitude)
                if latRand == formatlat, lonRand == formatlon,
                   let features = (annotation as? MapItem)?.features
                {
                    featuresList.append(features)
                }
            }
        }

        return featuresList
    }

    private func makePharmacyCoordinates(_ response: MaskDataResponse) -> [Features] {
        // api來的資料整理
        var featuresList = [Features]()

        for index in response.features {
            featuresList.append(index)
        }
        return featuresList
    }

    private func presentModal(featuresList: [Features]) {
        let detailVC = MaskMapDetailViewController()
        detailVC.delegate = self
        self.maskMapDetailViewController = detailVC
        detailVC.updateDataAndReloadTableView(detailList: featuresList)
        let nav = UINavigationController(rootViewController: detailVC)
        present(nav, animated: true)
            // ios16以上可以設定彈出的高度
            if let sheet = nav.sheetPresentationController {
                sheet.detents = [.medium(), .large()]
                // sheet.prefersScrollingExpandsWhenScrolledToEdge = false
                // 將prefersScrollingExpandsWhenScrolledToEdge 設定為 false 以便能夠以中等高度滾動內容。
                sheet.largestUndimmedDetentIdentifier = .medium
                // 將largestUndimmedDetentIdentifier 設定為medium，這樣在畫面一半時背景就不會變黑變暗
                sheet.preferredCornerRadius = 30.0 // 圓角
                sheet.prefersGrabberVisible = true
            }

        
    }
}

// MARK: NotifyPageClosedDelegate

extension MaskMapViewController: NotifyPageClosedDelegate {
    func maskDetailClosed() {
        // 把之前點的變回原本的樣子，收起彈出視窗時，item要變回原本的顏色(黃色)
        if let selectedAnnotation = mapView.selectedAnnotations.first {
            self.mapView.deselectAnnotation(selectedAnnotation, animated: true)
        }
    }
}

// MARK: UIGestureRecognizerDelegate

extension MaskMapViewController: UIGestureRecognizerDelegate {
    func gestureRecognizer(
        _ gestureRecognizer: UIGestureRecognizer,
        shouldRecognizeSimultaneouslyWith _: UIGestureRecognizer
    ) -> Bool {
        // 檢查是否為地圖的手勢
        if gestureRecognizer == self.panGesture, self.isDrawingCircle { // isDrawingCircle要有按按鈕才能畫圖
            // 如果是兩個 GestureRecognizer，則返回 true，允許同時識別
            return true
        } else {
            // 如果不是兩個 UIPanGestureRecognizer，則返回 false，不允許同時識別
            return false
        }
    }
}
