//
//  CoursesView.swift
//  Studi
//
//  Created by  Виктория on 01.02.2026.
//

import SwiftUI

struct CoursesView: View {
    @Binding var path: [Destination]
    @FocusState var isFocused: Bool
    
    @State var showCourseDetails = false
    @State var searchForCourse = ""
    @State var courseToPresent = Course(title: "There is no such curse", category: .art, author: "Mama Mia", price: 0.0, duratation: 0, lessons: 0)
    @State var courses = [
        Course(title: "Product Design", category: .design, author: "Robertson Connie", price: 190, duratation: 14, lessons: 13, description: "Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantiumSed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium."),
        Course(title: "Java Development", category: .programming, author: "Nguyen Shane", price: 250, duratation: 24, lessons: 9, description: "Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium"),
        Course(title: "Visual Design", category: .design, author: "Bert Pullman", price: 190, duratation: 13)
    ]
    
    var filteredCourses: [Course] {
        if searchForCourse.isEmpty {
            return courses
        }
        return courses.filter {
            $0.title.lowercased().contains(searchForCourse.lowercased()) || $0.category.title.lowercased().contains(searchForCourse.lowercased())
        }
    }
    
    var body: some View {
        ZStack {
            Color.launchBackground.ignoresSafeArea()
            
            ScrollView {
                VStack(alignment: .leading) {
                    HStack {
                        Text("Courses")
                            .font(.title)
                            .foregroundStyle(.text)
                        
                        Spacer()
                        
                        Image("avatarGirl")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 40)
                            .clipShape(Circle())
                    }
                    .padding(.bottom, 10)
                    
                    TextField("Find course", text: $searchForCourse)
                        .tint(.secondaryText)
                        .padding(.horizontal, 30)
                        .padding()
                        .background(.secondaryElements)
                        .clipShape(
                            RoundedRectangle(cornerRadius: 12)
                        )
                        .overlay(
                            HStack {
                                Image("magnifyingglass")
                                
                                Spacer()
                                
                                Button {
                                    
                                } label: {
                                    Image("filter")
                                }
                            }
                                .padding(.horizontal, 15))
                        .padding(.bottom, 10)
                        .onSubmit {
                            isFocused = false
                        }
                    
                    ForEach(filteredCourses, id: \.id) { course in
                        CourseView(course: course)
                            .onTapGesture {
                                showCourseDetails = true
                                courseToPresent = course
                            }
                    }
                }
                .padding(.horizontal, 30)
            }
            
            BottomNavigationBarView(path: $path)
        }
        .navigationBarBackButtonHidden(true)
        .fullScreenCover(isPresented: $showCourseDetails) {
            DetailCourseView(course: $courseToPresent)
        }
        .onTapGesture {
            isFocused = false
        }
    }
}

#Preview {
    @Previewable @State var path = [Destination]()
    CoursesView(path: $path, courseToPresent: Course(title: "Product Design", category: .design, author: "Robertson Connie", price: 190, duratation: 14))
}
