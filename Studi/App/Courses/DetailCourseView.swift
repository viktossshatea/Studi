//
//  DetailCourseView.swift
//  Studi
//
//  Created by  Виктория on 01.02.2026.
//

import SwiftUI

struct DetailCourseView: View {
    @Binding var course: Course
    @Environment(\.dismiss) var dismiss
    @Environment(\.colorScheme) var colorScheme
    @State var showMore = false
    
    var body: some View {
        ZStack(alignment: .top) {
            Color(colorScheme == .dark ? .babyBlue : .babyPink)
                .ignoresSafeArea()
            ZStack(alignment: .top) {
                HStack {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "chevron.backward")
                            .font(.title)
                            .foregroundStyle(.secondaryText)
                    }
                    
                    Spacer()
                }
                .padding(.horizontal, 30)
                
                Image(course.coverIllustration)
                    .resizable()
                    .scaledToFit()
                    .frame(width: .infinity)
                    .frame(maxHeight: 240)
            }
            
            HStack {
                Text("Enjoy the course!")
                    .font(.largeTitle.weight(.light))
                    .foregroundStyle(.black)
                    .frame(width: 200)
                
                Spacer()
            }
            .padding(.top, 70)
            
            Rectangle()
                .fill(.sheet)
                .clipShape(
                    .rect(
                        topLeadingRadius: 32,
                        topTrailingRadius: 32
                    )
                )
                .ignoresSafeArea()
                .padding(.top, 250)
            
            ScrollView {
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        Text(course.title)
                            .font(.title2.bold())
                            .foregroundStyle(.text)
                            .multilineTextAlignment(.leading)
                        
                        Spacer()
                        
                        Text("$\(Int(course.price))")
                            .font(.title2.bold())
                            .foregroundStyle(.accent)
                            .multilineTextAlignment(.leading)
                    }
                    
                    HStack {
                        Text("\(course.duratation) hours • \(course.lessons) lessons")
                            .font(.callout)
                            .foregroundStyle(.gray)
                            .multilineTextAlignment(.leading)
                    }
                    
                    HStack {
                        Text("About this course")
                            .foregroundStyle(.text)
                            .font(.title3.weight(.semibold))
                            .multilineTextAlignment(.leading)
                    }
                    
                    if !course.description.isEmpty &&  course.description.count > 100 {
                        ZStack {
                            HStack {
                                Text(course.description)
                                    .font(.default)
                                    .foregroundStyle(.text)
                                    .multilineTextAlignment(.leading)
                                    .lineLimit(showMore ? .max : 3)
                            }
                            
                            Rectangle()
                                .fill(showMore ? LinearGradient(colors: [.clear], startPoint: .top, endPoint: .bottom) : LinearGradient(colors: [.clear, .sheet.opacity(0.9)], startPoint: .top, endPoint: .bottom)
                                )
                                .frame(width: .infinity)
                            
                        }
                    
                        HStack {
                            Spacer()
                            
                            Button {
                                withAnimation(.interactiveSpring(duration: 0.3)) {
                                    showMore.toggle()
                                }
                            } label: {
                                Image(systemName: showMore ? "chevron.up" : "chevron.down")
                                    .font(.title2.weight(.semibold))
                                    .foregroundStyle(.text)
                            }
                            
                            Spacer()
                        }
                        .padding(.top, 10)
                    } else {
                        HStack {
                            Text(course.description.isEmpty ? "This course don't have a description" : "\(course.description)")
                                .font(.default)
                                .foregroundStyle(.text)
                                .multilineTextAlignment(.leading)
                                .lineLimit(showMore ? .max : 3)
                        }
                    }
                }
                .padding(.horizontal, 25)
            }
            .padding(.top, 280)
        }
    }
}

#Preview {
    @Previewable @State var path = [Destination]()
    @Previewable @State var course = Course(title: "Java development", category: .design, author: "Robertson Connie", price: 190, duratation: 16, lessons: 6, description: "Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantiumSed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium.")
    DetailCourseView(course: $course)
}
