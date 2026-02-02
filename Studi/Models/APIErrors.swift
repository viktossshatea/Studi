//
//  APIErrors.swift
//  Studi
//
//  Created by  Виктория on 30.01.2026.
//

enum APIError: Error {
    case invalidURL
    case requestFailed(Error)
    case invalidResponse
    case statusCode(Int)
    case emptyData
    case decodingFailed(Error)
    case timeout
    case noInternet
    case unknown
    
    var message: String {
        switch self {
        case .invalidURL:
            return "Неверный адрес запроса"
        case .requestFailed:
            return "Ошибка выполнения запроса"
        case .invalidResponse:
            return "Некорректный ответ сервера"
        case .statusCode(let code):
            return "Ошибка сервера (код \(code))"
        case .emptyData:
            return "Данные не получены"
        case .decodingFailed:
            return "Ошибка обработки данных"
        case .timeout:
            return "Превышено время ожидания"
        case .noInternet:
            return "Нет подключения к интернету"
        case .unknown:
            return "Неизвестная ошибка"
        }
    }
}
