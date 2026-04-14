//
//  ApiManger.swift
//  MaskMap
//
//  Created by Hsuan on 2024/4/30.
//

import Alamofire
import Foundation

// class ApiManger {
//    static let shared = ApiManger()
//
//
//    private func requestApi(url:String,completion: @escaping (Result<Data, Error>) -> Void) {
//        print(url)
//        let request = AF.request(url,method: .get).response(queue: .global()) { response in
//            switch response.result {
//            case .success(let data):
//                guard let data = data else {return}
//                completion(.success(data))
//            case .failure(let error):
//                completion(.failure(error))
//            }
//        }
//    }
//
// }

class ApiManger {
    static let shared = ApiManger()

    private func request<T: Decodable>(url: String, of type: T.Type) async throws -> T {
        // 使用 withCheckedThrowingContinuation 函數的主要用途是在異步中處理可能的錯誤，以及確保異步函數能夠正確地catch和處理這些錯誤
        return try await withCheckedThrowingContinuation { continuation in
            AF.request(url).responseDecodable(of: type) { response in
                switch response.result {
                case let .success(data):
                    continuation.resume(returning: data)
                case let .failure(error):
                    // 異步函數中，如果出現錯誤，應該使用 resume(throwing:) 方法來拋出錯誤，而不是直接抛出。這樣可以確保錯誤能夠被catch成功並正確地傳遞给使用方。
                    continuation.resume(throwing: error)
                }
            }
        }
    }

    func getMaskData() async throws -> Result<MaskDataResponse, Error> {
        let url = "https://raw.githubusercontent.com/kiang/pharmacies/master/json/points.json"

        do {
            let response = try await request(url: url, of: MaskDataResponse.self)
            return .success(response)
        } catch {
            return .failure(error)
        }
    }
}
