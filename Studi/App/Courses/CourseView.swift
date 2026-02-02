//
//  CourseView.swift
//  Studi
//
//  Created by  Виктория on 01.02.2026.
//

import SwiftUI

struct CourseView: View {
    var course: Course
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        HStack {
            Image(course.cover)
                .resizable()
                .scaledToFit()
                .frame(width: 60, height: 60)
                .clipShape(
                    RoundedRectangle(cornerRadius: 8)
                )
            
            VStack(alignment: .leading, spacing: 5) {
                Text(course.title)
                HStack {
                    Image(systemName: "person.fill")
                        .foregroundStyle(.gray.opacity(0.9))
                        .font(.caption)
                    
                    Text(course.author)
                        .foregroundStyle(.gray.opacity(0.9))
                        .font(.caption)
                }
                HStack {
                    Text("$\(Int(course.price))")
                        .foregroundStyle(.accent)
                        .font(.callout)
                        .padding(.trailing, 20)
                    
                    ZStack {
                        Text("\(course.duratation) hours")
                            .foregroundStyle(.restrict)
                            .font(.caption)
                    }
                    .background(
                        Capsule()
                            .fill(colorScheme == .dark ? .clear : .restrict.opacity(0.1))
                            .frame(width: 80, height: 20)
                    )
                    .padding(.trailing, 20)
                }
            }
            .padding(.leading, 20)
            
            Spacer()
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(colorScheme == .dark ? .secondaryElements.opacity(0.4) : .white)
        )
        .shadow(color: .primary.opacity(0.1), radius: 20, y: 10)
    }
}

#Preview {
    @Previewable @State var course = Course(title: "Java development", category: .design, author: "Robertson Connie", price: 190, duratation: 16)
    CourseView(course: course)
}
