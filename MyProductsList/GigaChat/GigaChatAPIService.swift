//
//  GigaChatAPIService.swift
//  MyProductsList
//
//  Created by Яков Демиденко on 12/13/25.
//

import Foundation

private let CLIENT_ID = "179acec0-1dbc-4668-a47f-5b0cbec5ec2a"
private let CLIENT_SECRET = "a3c69c9b-7eef-4667-b6e4-79543fcdfd38"

private let BASE_URL = "https://gigachat.devices.sberbank.ru/api/v1"


class GigaChatAPIService
{
    private var accessToken: String?
    
    func fetchToken() async throws -> String
    {
        let temporaryDelegate = InsecureCertificateDelegate()
        let temporarySession = URLSession(configuration: .default, delegate: temporaryDelegate, delegateQueue: nil)
        
        defer {
            temporarySession.invalidateAndCancel()
        }
        
        let authString = "\(CLIENT_ID):\(CLIENT_SECRET)"
        
        guard let authData = authString.data(using: .utf8) else {
            throw URLError(.badURL)
        }
        let base64Auth = authData.base64EncodedString()
        
        guard let url = URL(string: "https://ngw.devices.sberbank.ru:9443/api/v2/oauth") else {
            throw URLError(.badURL)
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("Basic \(base64Auth)", forHTTPHeaderField: "Authorization")
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        request.setValue((UUID()).uuidString, forHTTPHeaderField: "RqUID")
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        
        let bodyString = "scope=GIGACHAT_API_PERS"
        request.httpBody = bodyString.data(using: .utf8)
        
        let (data,response) = try await temporarySession.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
            
            if let httpResponse = response as? HTTPURLResponse {
                print("HTTP Status Code for Token:", httpResponse.statusCode)
            }
            
            print("Auth error response:", String(data: data, encoding: .utf8) ?? "No data")
            throw URLError(.badServerResponse)
        }
        
        guard let json = try JSONSerialization.jsonObject(with: data) as? [String: Any],
              let token = json["access_token"] as? String else {
            throw URLError(.cannotParseResponse)
        }
        self.accessToken = token
        return token
    }
    
    func generateRecipe(with products: [Product]) async throws -> String {
        let temporaryDelegate = InsecureCertificateDelegate()
        let temporarySession = URLSession(configuration: .default, delegate: temporaryDelegate, delegateQueue: nil)
        
        defer {
            temporarySession.invalidateAndCancel()
        }
        
        guard let token = self.accessToken else {
            let _ = try await fetchToken()
            guard let newToken = self.accessToken else {
                throw NSError(domain: "GigaChat", code: 401, userInfo: [NSLocalizedDescriptionKey: "Failed to get access token"])
            }
            return try await generateRecipe(with: products)
        }
        
        let productTitles = products.map { $0.title }.joined(separator: ", ")
        let systemPrompt = "Ты — повар-кондитер, который умеет составлять короткие и простые рецепты. Составь 1-2 коротких рецепта из указанных ниже продуктов."
        let userMessage = "Продукты: \(productTitles)"
        
        guard let url = URL(string: "\(BASE_URL)/chat/completions") else {
            throw URLError(.badURL)
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let requestBody: [String: Any] = [
            "model": "GigaChat-2",
            "messages": [
                ["role": "system", "content": systemPrompt],
                ["role": "user", "content": userMessage]
            ],
            "temperature": 0.7,
            "max_tokens": 512
        ]
        
        request.httpBody = try JSONSerialization.data(withJSONObject: requestBody)
        
        let (data, response) = try await temporarySession.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
            if let httpResponse = response as? HTTPURLResponse {
                print("HTTP Status Code for Token:", httpResponse.statusCode)
            }
            print("Chat API error response:", String(data: data, encoding: .utf8) ?? "No data")
            if (response as? HTTPURLResponse)?.statusCode == 401 {
                self.accessToken = nil
            }
            throw URLError(.badServerResponse)
        }
        
        let decodedResponse = try JSONDecoder().decode(GigaChatResponse.self, from: data)
        
        return decodedResponse.choices.first?.message.content ?? "Не удалось получить рецепт."
    }
}
