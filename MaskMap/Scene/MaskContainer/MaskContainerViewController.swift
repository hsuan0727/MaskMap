//
//  MaskContainerViewController.swift
//  MaskMap
//
//  Created by Hsuan on 2024/4/29.
//

import SnapKit
import UIKit

enum ShowPage {
    case showMap
    case showDetailList
}

class MaskContainerViewController: BaseViewController {
    private lazy var maskMapVC = MaskMapViewController(response: MaskDataResponse())
    private lazy var maskDetailListVC = MaskListViewController()
    private lazy var viewModel = MaskContainerViewModel()

    override func viewDidLoad() {
        super.viewDidLoad()
        self.bindViewModel()
        self.getMaskDataApi()
    }

    private func bindViewModel() {
        self.viewModel.$isLoading
            .receive(on: RunLoop.main)
            .sink { [weak self] isLoading in
                if isLoading {
                    self?.activityIndicator.startAnimating()
                } else {
                    self?.activityIndicator.stopAnimating()
                }
            }.store(in: &cancellables)

        self.viewModel.maskDataResponse
            .receive(on: RunLoop.main)
            .sink { [weak self] data in
                self?.setUI(response: data)
            }.store(in: &cancellables)
    }

    private func getMaskDataApi() {
        Task {
            await self.viewModel.callMaskDataApi()
        }
    }

    private func setUI(response: MaskDataResponse) {
        self.setMaskMapVC(response: response)
        self.setMaskDetailVC(response: response)
    }

    private func setMaskMapVC(response: MaskDataResponse) {
        // 創第一個口罩vc
        self.maskMapVC = MaskMapViewController(response: response)
        addChild(self.maskMapVC)
        view.addSubview(self.maskMapVC.view)
        self.maskMapVC.view.snp.makeConstraints { make in
            make.top.left.right.bottom.equalToSuperview()
        }
        self.maskMapVC.view.isHidden = false // 初始先秀出
        self.maskMapVC.didMove(toParent: self)
        self.maskMapVC.showMaskDetailClosure = { [weak self] pushPage in
            self?.showNowVC(showPage: pushPage)
        }
    }

    private func setMaskDetailVC(response: MaskDataResponse) {
        // 創第二個列表頁vc
        self.maskDetailListVC = MaskListViewController(response: response)
        addChild(self.maskDetailListVC)
        view.addSubview(self.maskDetailListVC.view)
        self.maskDetailListVC.view.snp.makeConstraints { make in
            make.top.left.right.bottom.equalToSuperview()
        }
        self.maskDetailListVC.view.isHidden = true // 初始先隱藏
        self.maskDetailListVC.didMove(toParent: self)
        self.maskDetailListVC.showMaskMapClosure = { [weak self] pushPage in
            self?.showNowVC(showPage: pushPage)
        }
    }

    private func showNowVC(showPage: ShowPage) {
        switch showPage {
        case .showMap:
            self.maskMapVC.view.isHidden = false
            self.maskDetailListVC.view.isHidden = true
        case .showDetailList:
            self.maskMapVC.view.isHidden = true
            self.maskDetailListVC.view.isHidden = false
        }
    }
}
