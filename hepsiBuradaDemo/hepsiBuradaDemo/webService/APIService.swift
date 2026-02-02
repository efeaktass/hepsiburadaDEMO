//
//  APIService.swift
//  hepsiBuradaDemo
//
//  Created by Furkan Efe AKTAS on 7.08.2024.
//

import UIKit

class APIService: NSObject {
    
    static var shared = APIService()
    
    func apiToGetMedias(endpoint:String,completion : @escaping (ResultModel) -> ()){
        
        let url = URL(string: constants.baseUrl + endpoint)!
        print(url)
        
        URLSession.shared.dataTask(with: url) { (data, urlResponse, error) in
            if error == nil {
                if let data = data {
                    print(data.base64EncodedString())
                    let jsonDecoder = JSONDecoder()
                    
                    let resultModel = try! jsonDecoder.decode(ResultModel.self, from: data)
                    
                    completion(resultModel)
                }
            }else {
                print("\(String(describing: error))")
            }
        }.resume()
    }

}
