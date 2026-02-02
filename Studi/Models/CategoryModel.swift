//
//  CategoryModel.swift
//  Studi
//
//  Created by  Виктория on 01.02.2026.
//

import Foundation

enum Category {
    case languages
    case programming
    case science
    case history
    case art
    case design
    
    var title: String {
        switch self {
        case .languages: return "Languages"
        case .programming: return "Programming"
        case .science: return "Science"
        case .history: return "History"
        case .art: return "Art"
        case .design: return "Design"
        }
    }
}
