//
//  CourseModel.swift
//  Studi
//
//  Created by  Виктория on 01.02.2026.
//

import Foundation

class Course: Identifiable {
    var id = UUID()
    var title: String
    var category: Category
    var author: String
    var price: Double
    var duratation: Int
    var lessons: Int
    var cover: String
    var coverIllustration: String
    var description: String
    
    init(title: String, category: Category, author: String, price: Double, duratation: Int = 0, lessons: Int = 0, cover: String = "baseCover", coverIllustration: String = "baseIllustration", description: String = "This course don't have a description") {
        self.title = title
        self.category = category
        self.author = author
        self.price = price
        self.duratation = duratation
        self.lessons = lessons
        self.cover = cover
        self.coverIllustration = coverIllustration
        self.description = description
    }
}
