//
//  MaskListViewController.swift
//  MaskMap
//
//  Created by Hsuan on 2024/4/29.
//

import UIKit

class MaskListViewController: UIViewController {
    private var maskMapButton = UIButton()
    var showMaskMapClosure: ((ShowPage) -> Void)?

    private var maskDataResponse: MaskDataResponse = .init()
    private var maskListTableView = UITableView()

    init(response: MaskDataResponse) {
        super.init(nibName: nil, bundle: nil)
        self.maskDataResponse = response
    }

    init() {
        super.init(nibName: nil, bundle: nil)
    }

    @available(*, unavailable)
    required init?(coder _: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        self.setUI()
    }

    private func setUI() {
        self.setMaskListTableview()
        self.setMaskMapButton()
    }

    private func setMaskListTableview() {
        self.maskListTableView.delegate = self
        self.maskListTableView.dataSource = self
        self.maskListTableView.backgroundColor = UIColor(red: 186 / 255, green: 198 / 255, blue: 221 / 255, alpha: 1)
        // #colorLiteral(red: 0.7294117647, green: 0.7764705882, blue: 0.8666666667, alpha: 1)
        self.maskListTableView.separatorStyle = .none
        self.maskListTableView.register(
            MaskListTableViewCell.self,
            forCellReuseIdentifier: String(describing: MaskListTableViewCell.self)
        )

        view.addSubview(self.maskListTableView)
        self.maskListTableView.snp.makeConstraints { make in
            make.top.left.right.bottom.equalToSuperview()
        }
    }

    private func setMaskMapButton() {
        self.maskMapButton.setTitle("地圖頁", for: .normal)
        self.maskMapButton.backgroundColor = UIColor(red: 255 / 255, green: 255 / 255, blue: 255 / 255, alpha: 1)
        self.maskMapButton.setTitleColor(.black, for: .normal)
        self.maskMapButton.layer.cornerRadius = 10
        self.maskMapButton.layer.shadowColor = UIColor.black.cgColor
        self.maskMapButton.layer.shadowRadius = 2
        self.maskMapButton.layer.shadowOffset = CGSize(width: 0, height: 2)
        self.maskMapButton.layer.shadowOpacity = 0.6
        self.maskMapButton.titleLabel?.font = UIFont.systemFont(ofSize: 14)
        self.maskMapButton.addTarget(self, action: #selector(self.tapMaskMap), for: .touchUpInside)

        view.addSubview(self.maskMapButton)
        self.maskMapButton.snp.makeConstraints { make in
            make.bottom.equalToSuperview().inset(70)
            make.left.equalToSuperview().offset(20)
            make.height.equalTo(40)
            make.width.equalTo(70)
        }
    }

    @objc
    private func tapMaskMap() {
        print("地圖頁按鈕")
        if let closure = showMaskMapClosure {
            closure(.showMap)
        }
    }
}

// MARK: UITableViewDelegate, UITableViewDataSource

extension MaskListViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_: UITableView, numberOfRowsInSection _: Int) -> Int {
        self.maskDataResponse.features.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: "\(MaskListTableViewCell.self)",
            for: indexPath
        ) as? MaskListTableViewCell else { return UITableViewCell() }
        let rowData = self.maskDataResponse.features[indexPath.row]
        cell.setData(data: rowData)
        return cell
    }
}
