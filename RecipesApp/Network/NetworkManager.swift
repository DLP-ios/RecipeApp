//
//  NetworkManager.swift
//  RecipesApp
//
//  Created by Dhuba Lakshmana Prasad on 11/10/25.
//

import Foundation


protocol UserNetworkManagerDelegate {
    
    func getRecipeData(completion: @escaping (Result<RecipesModel, UserError>) -> Void)

}

class NetworkManager: UserNetworkManagerDelegate {
    
//    static let shared = NetworkManager()
    
    func getRecipeData(completion: @escaping (Result<RecipesModel, UserError>) -> Void) {
        
        let urlString = AppConstants().recipesURL
        
        guard let url = URL(string: urlString) else {
            completion(.failure(.invalidURL))
            return
        }
        
        let task = URLSession.shared.dataTask(with: URLRequest(url: url)) { data, response, error in
            
            if let err = error {
                completion(.failure(.customError(error: err)))
            }
            
            guard let response = response as? HTTPURLResponse, response.statusCode == 200 else {
                
                completion(.failure(.invalidResponse))
                return
            }
            
            guard let data = data else {
                completion(.failure(.invalidData))
                return
            }
            
            do {
                let decoder = JSONDecoder()
                let decodeResponse = try decoder.decode(RecipesModel.self, from: data)
                completion(.success(decodeResponse))
            } catch {
                print(error.localizedDescription)
            }
        }
        task.resume()
    }
}

enum UserError: LocalizedError {
    case invalidURL
    case invalidResponse
    case invalidData
    case customError(error: Error)
    
    var errorDescription: String? {
        
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .invalidResponse:
            return "Invalid Response"
        case .invalidData:
            return "Invalid Data"
        case .customError(let error):
            return error.localizedDescription
        }
    }
}
