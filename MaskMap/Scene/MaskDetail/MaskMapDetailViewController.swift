//
//  MaskMapDetailViewController.swift
//  MaskMap
//
//  Created by Hsuan on 2024/5/6.
//

import SnapKit
import UIKit

protocol NotifyPageClosedDelegate: AnyObject {
    func maskDetailClosed()
}

class MaskMapDetailViewController: UIViewController {
    private var detailTableView = UITableView()
    weak var delegate: NotifyPageClosedDelegate?
    private var detailList = [Features]() {
        didSet {
            self.detailTableView.reloadData()
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view
            .backgroundColor = UIColor(
                red: 254 / 255,
                green: 255 / 255,
                blue: 253 / 255,
                alpha: 1
            ) // #colorLiteral(red: 0.9184583209, green: 1, blue: 0.9939619598, alpha: 1)
        self.setUI()
        navigationController?.presentationController?.delegate = self // 細節頁手勢往下滑時要通知前一頁顏色要變回原本未點擊的顏色
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }

    init() {
        super.init(nibName: nil, bundle: nil)
    }

    func updateDataAndReloadTableView(detailList: [Features]) { // [Properties]) {
        self.detailList = detailList
    }

    @available(*, unavailable)
    required init?(coder _: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setUI() {
        self.setTableView()
    }

    private func setTableView() {
        self.detailTableView.delegate = self
        self.detailTableView.dataSource = self
        self.detailTableView.separatorStyle = .none
        self.detailTableView.backgroundColor = UIColor(red: 255 / 255, green: 255 / 255, blue: 255 / 255, alpha: 1)
        self.detailTableView.register(
            MaskListTableViewCell.self,
            forCellReuseIdentifier: String(describing: MaskListTableViewCell.self)
        )

        view.addSubview(self.detailTableView)
        self.detailTableView.snp.makeConstraints { make in
            make.top.bottom.left.right.equalToSuperview()
        }
    }
}

// MARK: UITableViewDelegate, UITableViewDataSource

extension MaskMapDetailViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_: UITableView, numberOfRowsInSection _: Int) -> Int {
        return self.detailList.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: "\(MaskListTableViewCell.self)",
            for: indexPath
        ) as? MaskListTableViewCell else { return UITableViewCell() }
        cell.setData(data: self.detailList[indexPath.row])
        return cell
    }
}

// MARK: UIAdaptivePresentationControllerDelegate

extension MaskMapDetailViewController: UIAdaptivePresentationControllerDelegate {
    func presentationControllerDidDismiss(_: UIPresentationController) {
        // 頁面完全關閉時會觸發
        print("全部詳細頁關閉")
        self.delegate?.maskDetailClosed()
    }
}
