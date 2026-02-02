//
//  Validator.swift
//  Studi
//
//  Created by  Виктория on 29.01.2026.
//

import Foundation
import SwiftUI

struct Validator {
    enum ValidStatus {
        case isValid, isNotValid, isEmpty
        
        var emailTitle: String {
            switch self {
            case .isValid: return "Success"
            case .isNotValid: return "Your Email is inavaid"
            case .isEmpty: return "Enter your Email"
            }
        }
        
        var passwordStatus: String {
            switch self {
            case .isValid: return "Success"
            case .isNotValid: return "Your Password is inavaid"
            case .isEmpty: return "Enter your Password"
            }
        }
    }
    
    enum APIError: Error {
        case invalidURL
        case noInternet
        case timeout
        case serverError(code: Int)
        case decodingError
        case unknown(Error)
        
        var description: String {
            switch self {
            case .invalidURL:
                return "Некорректный адрес запроса"
                
            case .noInternet:
                return "Нет подключения к интернету"
                
            case .timeout:
                return "Сервер не отвечает. Попробуйте позже"
                
            case .serverError(let code):
                return "Ошибка сервера (код \(code))"
                
            case .decodingError:
                return "Ошибка обработки данных"
                
            case .unknown:
                return "Произошла неизвестная ошибка"
            }
        }
    }
    
    
    
    func checkEmail(_ email: String) -> ValidStatus {
        guard !email.isEmpty else {
            return .isEmpty
        }
        guard email.isValidEmail else {
            return .isNotValid
        }
        return .isValid
    }
    
    func checkPasssword(_ password: String) -> ValidStatus {
        guard !password.isEmpty else {
            return .isEmpty
        }
        guard password.isValidPassword else {
            return .isNotValid
        }
        return .isValid
    }
    
    func checkEmailPasswordTerms(email: String, password: String, terms: Bool) -> String {
        guard checkEmail(email) == .isValid else {
            return checkEmail(email).emailTitle
        }
        guard checkPasssword(password) == .isValid else {
            return checkPasssword(password).passwordStatus
        }
        
        guard terms == true else {
            return "Agree with terms & conditions"
        }
        return "Success"
    }
}
