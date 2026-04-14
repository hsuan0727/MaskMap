//
//  BaseViewController.swift
//  MaskMap
//
//  Created by Hsuan on 2024/5/2.
//

import Combine
import UIKit

class BaseViewController: UIViewController {
    @Published var activityIndicatorText: String = "資料載入中"
    var cancellables: [AnyCancellable] = []

    lazy var activityIndicator = UIActivityIndicatorView()

    override func viewDidLoad() {
        super.viewDidLoad()
        self.setUI()
    }

    private func setUI() {
        self.setActivityIndicator()
    }

    private func setActivityIndicator() {
        self.activityIndicator.style = .large
        let loadingTextLabel = UILabel()
        loadingTextLabel.textColor = .white
        loadingTextLabel.text = self.activityIndicatorText // "登入中"
        loadingTextLabel.font = UIFont.systemFont(ofSize: 15)
        loadingTextLabel.sizeToFit()
        self.activityIndicator.center = CGPoint(
            x: self.activityIndicator.center.x + 45,
            y: self.activityIndicator.center.y + 90
        )
        self.activityIndicator.addSubview(loadingTextLabel)
        self.activityIndicator.color = UIColor(red: 255 / 255, green: 255 / 255, blue: 255 / 255, alpha: 1)
        self.activityIndicator.setContentHuggingPriority(UILayoutPriority(750), for: .horizontal)
        self.activityIndicator.setContentHuggingPriority(UILayoutPriority(750), for: .vertical)

        view.addSubview(self.activityIndicator)
        self.activityIndicator.snp.makeConstraints { make in
            make.centerX.centerY.equalToSuperview()
            make.width.equalTo(90)
            make.height.equalTo(100)
        }
    }
}
