//
//  Utils.swift
//  Studi
//
//  Created by  Виктория on 29.01.2026.
//

import Foundation
import SwiftUI

//MARK: Enums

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

//MARK: Functions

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
