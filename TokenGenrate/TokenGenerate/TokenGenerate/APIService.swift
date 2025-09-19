//
//  APIService.swift
//  TokenGenerate
//
//  Created by Payal  More on 19/09/25.
//

import Foundation
import SwiftUI

class APIService {
    static let shared = APIService()
    private init() {}
    
    @AppStorage("authToken") private var authToken: String = ""
    
    func login(username: String, password: String, completion: @escaping (Bool) -> Void) {
        guard let url = URL(string: "http://localhost:8080/login") else {
            completion(false)
            return
        }
        
        let body: [String: String] = ["username": username, "password": password]
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.httpBody = try? JSONSerialization.data(withJSONObject: body)
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        URLSession.shared.dataTask(with: request) { data, response, error in
            guard let data = data,
                  let json = try? JSONSerialization.jsonObject(with: data) as? [String: String],
                  let token = json["token"] else {
                completion(false)
                
                print("Token not received")
                return
            }
            
            DispatchQueue.main.async {
                self.authToken = token
                print("Token: ", token)
                completion(true)
            }
        }.resume()
    }
    
    func fetchWelcome(completion: @escaping (String) -> Void) {
        guard let url = URL(string: "http://localhost:8080/welcome") else { return }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("Bearer \(authToken)", forHTTPHeaderField: "Authorization")
        
        URLSession.shared.dataTask(with: request) { data, response, error in
            guard let data = data,
                  let json = try? JSONSerialization.jsonObject(with: data) as? [String: String],
                  let msg = json["message"] else {
                completion("Unauthorized")
                return
            }
            
            DispatchQueue.main.async {
                completion(msg)
            }
        }.resume()
    }
}
