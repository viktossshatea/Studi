//
//  HomeView.swift
//  Studi
//
//  Created by  Виктория on 30.01.2026.
//

import SwiftUI

struct HomeView: View {
    @Binding var path: [Destination]
    @State var accountName = "Viktoriia"
    @State var watchedLessons: Int = 40
    @State var allLessons: Int = 48
    
    var body: some View {
        ZStack {
            Color.launchBackground
                .ignoresSafeArea()
    
            ScrollView {
                VStack {
                    ZStack {
                        HStack {
                            VStack(alignment: .leading) {
                                if !accountName.isEmpty {
                                    Text("Hi, \(accountName)")
                                        .font(.largeTitle)
                                        .foregroundStyle(.white)
                                        .lineLimit(1)
                                } else {
                                    Text("Hi")
                                        .font(.largeTitle)
                                        .foregroundStyle(.white)
                                }
                                Text("Let’s start learning")
                                    .font(.default)
                                    .foregroundStyle(.white)
                            }
                            
                            Spacer()
                            Image("avatarGirl")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 55, height: 55)
                                .clipShape(Circle())
                        }
                        .padding(.top, 70)
                        .padding(.bottom, 100)
                        .padding(.horizontal)
                    }
                }
                .background {
                    Rectangle()
                        .frame(height: 1000)
                        .foregroundColor(.accent)
                        .ignoresSafeArea()
                        .offset(y: -400)
                    
                    ZStack {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(.white)
                            .padding(.horizontal, 25)
                            .frame(height: 100)
                            .shadow(color: .primary.opacity(0.1), radius: 20, y: 20)
                        ProgressLineView(progress: 0.7)
                            .padding(.horizontal, 50)
                    }
                    .padding(.top, 200)
                }
                .padding(.bottom, 50)
                    
                AdsView(path: $path)
                
                VStack(spacing: 20) {
                    HStack {
                        Text("Learning plan")
                            .font(.title)
                            .foregroundStyle(.text)
                        Spacer()
                    }
                    
                    VStack(spacing: 20) {
                        HStack {
                            CustomProgressView(progress: 0.8)
                                .padding(.trailing)
                            Text("Packaging design")
                                .foregroundStyle(.black)
                            Spacer()
                            Text("\(watchedLessons)/\(allLessons)")
                                .foregroundStyle(.black)
                        }
                        
                        HStack {
                            CustomProgressView(progress: 0.4)
                                .padding(.trailing)
                            Text("Java Course")
                                .foregroundStyle(.black)
                            Spacer()
                            Text("\(4)/\(10)")
                                .foregroundStyle(.black)
                        }
                        
                        HStack {
                            CustomProgressView(progress: 1)
                                .padding(.trailing)
                            Text("Swift")
                                .foregroundStyle(.black)
                            Spacer()
                            Text("\(30)/\(30)")
                                .foregroundStyle(.black)
                        }
                    }
                    .padding(30)
                    .background {
                        RoundedRectangle(cornerRadius: 16)
                            .fill(.white)
                            .shadow(color: .primary.opacity(0.1), radius: 20, y: 20)
                    }
                    
                    Group {
                        HStack {
                            Image("boyWithBinoculars")
                                .resizable()
                                .scaledToFit()
                                .frame(height: 220)
                        }
                        .padding(.vertical, 10)
                    }
                    .background {
                        RoundedRectangle(cornerRadius: 16)
                            .fill(.secondaryElements)
                    }
                }
                .padding(.top)
                .padding(.horizontal, 30)
            }
            .scrollIndicators(.hidden)
            .ignoresSafeArea()
            
            BottomNavigationBarView(path: $path)
        }
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    @Previewable @State var path = [Destination]()
    HomeView(path: $path)
}
