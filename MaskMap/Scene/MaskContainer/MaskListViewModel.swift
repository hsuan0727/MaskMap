//
//  MaskListViewModel.swift
//  MaskMap
//
//  Created by Hsuan on 2024/4/30.
//

import Combine
import Foundation

class MaskContainerViewModel {
    @Published var isLoading = false // 畫面中間的loading
    var maskDataResponse = PassthroughSubject<MaskDataResponse, Never>()

    func callMaskDataApi() async {
        self.isLoading = true
        do {
            let result = try await ApiManger.shared.getMaskData()
            switch result {
            case let .success(data):
                self.maskDataResponse.send(data)
            case let .failure(error):
                print("Fetch failed: \(error.localizedDescription)")
            }
            self.isLoading = false
        } catch {
            print("Error: \(error)")
            self.isLoading = false
        }
    }
}
