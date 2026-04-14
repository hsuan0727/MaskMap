//
//  MaskListTableViewCell.swift
//  MaskMap
//
//  Created by Hsuan on 2024/5/2.
//

import UIKit

class MaskListTableViewCell: UITableViewCell {
    private lazy var cardView = UIView()
    private lazy var nameLabel = UILabel()
    private lazy var pharmacyNameLabel = UILabel()
    private lazy var phoneLabel = UILabel()
    private lazy var pharmacyPhoneLabel = UILabel()
    private lazy var addressLabel = UILabel()
    private lazy var pharmacyAddressLabel = UILabel()
    private lazy var addressStackView = UIStackView()
    private lazy var adultLabel = UILabel()
    private lazy var pharmacyAdultLabel = UILabel()
    private lazy var childLabel = UILabel()
    private lazy var pharmacyChildLabel = UILabel()
    private lazy var availableLabel = UILabel()
    private lazy var pharmacyAvailableLabel = UILabel()
    private lazy var availableStackView = UIStackView()
    private lazy var updateLabel = UILabel()
    private lazy var pharmacyUpdateLabel = UILabel()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        self.setupUI()
    }

    @available(*, unavailable)
    required init?(coder _: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupUI() {
        selectionStyle = .none
        backgroundColor = UIColor(red: 255 / 255, green: 255 / 255, blue: 255 / 255, alpha: 1)
        self.setNameLabel()
        self.setPhoneLabel()
        self.setAddressLabel()
        self.setAdultLabel()
        self.setChildLabel()
        self.setAvailableLabel()
        self.setUpdateLabel()
        self.setCardView()
    }

    private func setNameLabel() {
        self.nameLabel.textColor = UIColor(red: 65 / 255, green: 70 / 255, blue: 77 / 255, alpha: 1)
        // #colorLiteral(red: 0.2549019754, green: 0.2745098174, blue: 0.3019607961, alpha: 1) //深灰
        self.nameLabel.text = "名稱"
        self.nameLabel.contentMode = .center
        self.nameLabel.font = UIFont.systemFont(ofSize: 16)

        self.pharmacyNameLabel.textColor = UIColor(red: 18 / 255, green: 23 / 255, blue: 142 / 255, alpha: 1)
        // #colorLiteral(red: 0.07042504499, green: 0.08858668472, blue: 0.5581732693, alpha: 1) //藍
        self.pharmacyNameLabel.font = UIFont.systemFont(ofSize: 16)
        self.pharmacyNameLabel.contentMode = .center

        self.cardView.addSubview(self.nameLabel)
        self.nameLabel.snp.makeConstraints { make in
            make.top.left.equalToSuperview().offset(16)
        }

        self.cardView.addSubview(self.pharmacyNameLabel)
        self.pharmacyNameLabel.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(16)
            make.left.equalTo(self.nameLabel.snp.right).offset(10)
        }
    }

    private func setPhoneLabel() {
        self.phoneLabel.textColor = UIColor(red: 65 / 255, green: 70 / 255, blue: 77 / 255, alpha: 1)
        // #colorLiteral(red: 0.2549019754, green: 0.2745098174, blue: 0.3019607961, alpha: 1) 深灰
        self.phoneLabel.text = "電話"
        self.phoneLabel.contentMode = .center
        self.phoneLabel.font = UIFont.systemFont(ofSize: 16)

        self.pharmacyPhoneLabel.textColor = UIColor(red: 0 / 255, green: 0 / 255, blue: 0 / 255, alpha: 1)
        // #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1) 黑
        self.pharmacyPhoneLabel.font = UIFont.systemFont(ofSize: 16)
        self.pharmacyPhoneLabel.contentMode = .center

        self.cardView.addSubview(self.phoneLabel)
        self.phoneLabel.snp.makeConstraints { make in
            make.top.equalTo(self.nameLabel.snp.bottom).offset(10)
            make.left.equalToSuperview().offset(16)
        }

        self.cardView.addSubview(self.pharmacyPhoneLabel)
        self.pharmacyPhoneLabel.snp.makeConstraints { make in
            make.top.equalTo(self.pharmacyNameLabel.snp.bottom).offset(10)
            make.left.equalTo(self.phoneLabel.snp.right).offset(10)
        }
    }

    private func setAddressLabel() {
        self.addressLabel.textColor = UIColor(red: 65 / 255, green: 70 / 255, blue: 77 / 255, alpha: 1)
        // #colorLiteral(red: 0.2549019754, green: 0.2745098174, blue: 0.3019607961, alpha: 1)深灰
        self.addressLabel.text = "地址"
        self.addressLabel.font = UIFont.systemFont(ofSize: 16)

        self.pharmacyAddressLabel.textColor = UIColor(red: 0 / 255, green: 0 / 255, blue: 0 / 255, alpha: 1)
        // #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
        self.pharmacyAddressLabel.numberOfLines = 0
        self.pharmacyAddressLabel.lineBreakMode = .byWordWrapping
        self.pharmacyAddressLabel.font = UIFont.systemFont(ofSize: 16)

        self.addressStackView.axis = .horizontal
        self.addressStackView.alignment = .top
        self.addressStackView.spacing = 5
        self.addressStackView.addArrangedSubview(self.addressLabel)
        self.addressStackView.addArrangedSubview(self.pharmacyAddressLabel)

        self.cardView.addSubview(self.addressStackView)
        self.addressStackView.snp.makeConstraints { make in
            make.top.equalTo(self.phoneLabel.snp.bottom).offset(10)
            make.left.right.equalToSuperview().inset(16)
        }

        self.addressLabel.snp.makeConstraints { make in
            make.width.equalTo(40)
        }
    }

    private func setAdultLabel() {
        self.adultLabel.textColor = UIColor(red: 65 / 255, green: 70 / 255, blue: 77 / 255, alpha: 1)
        // #colorLiteral(red: 0.2549019754, green: 0.2745098174, blue: 0.3019607961, alpha: 1) 深灰
        self.adultLabel.text = "成人口罩"
        self.adultLabel.font = UIFont.systemFont(ofSize: 16)

        self.pharmacyAdultLabel.textColor = UIColor(red: 233 / 255, green: 0 / 255, blue: 0 / 255, alpha: 1)
        // #colorLiteral(red: 0.9137254902, green: 0, blue: 0, alpha: 1) 紅
        self.pharmacyAdultLabel.font = UIFont.systemFont(ofSize: 16)

        self.cardView.addSubview(self.adultLabel)
        self.adultLabel.snp.makeConstraints { make in
            make.top.equalTo(self.addressStackView.snp.bottom).offset(10)
            make.left.equalToSuperview().offset(16)
        }

        self.cardView.addSubview(self.pharmacyAdultLabel)
        self.pharmacyAdultLabel.snp.makeConstraints { make in
            make.top.equalTo(self.addressStackView.snp.bottom).offset(10)
            make.left.equalTo(self.adultLabel.snp.right).offset(10)
        }
    }

    private func setChildLabel() {
        self.childLabel.textColor = UIColor(red: 65 / 255, green: 70 / 255, blue: 77 / 255, alpha: 1)
        // #colorLiteral(red: 0.2549019754, green: 0.2745098174, blue: 0.3019607961, alpha: 1) 深灰
        self.childLabel.text = "兒童口罩"
        self.childLabel.font = UIFont.systemFont(ofSize: 16)

        self.pharmacyChildLabel.textColor = UIColor(red: 233 / 255, green: 233 / 255, blue: 233 / 255, alpha: 1)
        // #colorLiteral(red: 0.9137254902, green: 0, blue: 0, alpha: 1) 紅
        self.pharmacyChildLabel.font = UIFont.systemFont(ofSize: 16)

        self.cardView.addSubview(self.childLabel)
        self.childLabel.snp.makeConstraints { make in
            make.top.equalTo(self.adultLabel.snp.bottom).offset(10)
            make.left.equalToSuperview().offset(16)
        }

        self.cardView.addSubview(self.pharmacyChildLabel)
        self.pharmacyChildLabel.snp.makeConstraints { make in
            make.top.equalTo(self.pharmacyAdultLabel.snp.bottom).offset(10)
            make.left.equalTo(self.childLabel.snp.right).offset(10)
        }
    }

    private func setAvailableLabel() {
        self.availableLabel.textColor = UIColor(red: 65 / 255, green: 70 / 255, blue: 77 / 255, alpha: 1)
        // #colorLiteral(red: 0.2549019754, green: 0.2745098174, blue: 0.3019607961, alpha: 1)深灰
        self.availableLabel.text = "看診時間"
        self.availableLabel.font = UIFont.systemFont(ofSize: 16)

        self.pharmacyAvailableLabel.textColor = UIColor(red: 0 / 255, green: 0 / 255, blue: 0 / 255, alpha: 1)
        // #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
        self.pharmacyAvailableLabel.font = UIFont.systemFont(ofSize: 16)
        self.pharmacyAvailableLabel.numberOfLines = 0
        self.pharmacyAvailableLabel.lineBreakMode = .byWordWrapping

        self.availableStackView.axis = .horizontal
        self.availableStackView.spacing = 5
        self.availableStackView.alignment = .top
        self.availableStackView.addArrangedSubview(self.availableLabel)
        self.availableStackView.addArrangedSubview(self.pharmacyAvailableLabel)

        self.cardView.addSubview(self.availableStackView)
        self.availableStackView.snp.makeConstraints { make in
            make.top.equalTo(self.childLabel.snp.bottom).offset(10)
            make.left.right.equalToSuperview().inset(16)
        }

        self.availableLabel.snp.makeConstraints { make in
            make.width.equalTo(70)
        }
    }

    private func setUpdateLabel() {
        self.updateLabel.textColor = UIColor(red: 65 / 255, green: 70 / 255, blue: 77 / 255, alpha: 1)
        // #colorLiteral(red: 0.2549019754, green: 0.2745098174, blue: 0.3019607961, alpha: 1) 深灰
        self.updateLabel.text = "更新時間"
        self.updateLabel.font = UIFont.systemFont(ofSize: 16)

        self.pharmacyUpdateLabel.textColor = UIColor(red: 0 / 255, green: 0 / 255, blue: 0 / 255, alpha: 1)
        // #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1) 黑
        self.pharmacyUpdateLabel.font = UIFont.systemFont(ofSize: 16)

        self.cardView.addSubview(self.updateLabel)
        self.updateLabel.snp.makeConstraints { make in
            make.top.equalTo(self.availableStackView.snp.bottom).offset(5)
            make.left.equalToSuperview().offset(16)
        }

        self.cardView.addSubview(self.pharmacyUpdateLabel)
        self.pharmacyUpdateLabel.snp.makeConstraints { make in
            make.top.equalTo(self.availableStackView.snp.bottom).offset(5)
            make.left.equalTo(self.updateLabel.snp.right).offset(10)
            make.bottom.equalToSuperview().offset(-20)
        }
    }

    private func setCardView() {
        self.cardView.backgroundColor = UIColor(red: 186 / 255, green: 198 / 255, blue: 221 / 255, alpha: 0.3)
        // #colorLiteral(red: 0.7294117647, green: 0.7764705882, blue: 0.8666666667, alpha: 0.3)
        self.cardView.layer.cornerRadius = 10

        contentView.addSubview(self.cardView)
        self.cardView.snp.makeConstraints { make in
            make.top.left.equalToSuperview().offset(20)
            make.right.equalToSuperview().offset(-20)
            make.bottom.equalToSuperview()
        }
    }

    func setData(data: Features) {
        self.pharmacyNameLabel.text = data.properties.name // data.name
        self.pharmacyPhoneLabel.text = data.properties.phone // data.phone
        self.pharmacyAddressLabel.text = data.properties.address // data.address
        self.pharmacyAdultLabel.text = "\(data.properties.maskAdult) + 個" // String(data.maskAdult) + "個"
        self.pharmacyChildLabel.text = "\(data.properties.maskChild) + 個" // String(data.maskChild) + "個"
        let components = data.properties.available
            .components(separatedBy: "、") // data.available.components(separatedBy: "、")
        var newlineStr = ""
        for component in components {
            newlineStr += component + "\n"
        }
        self.pharmacyAvailableLabel.text = newlineStr
        self.pharmacyUpdateLabel.text = data.properties.updated // data.updated
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        self.pharmacyNameLabel.text = nil
        self.pharmacyPhoneLabel.text = nil
        self.pharmacyAddressLabel.text = nil
        self.pharmacyAdultLabel.text = nil
        self.pharmacyChildLabel.text = nil
        self.pharmacyAvailableLabel.text = nil
        self.pharmacyUpdateLabel.text = nil
    }
}
