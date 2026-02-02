//
//  BottomNavigationBarView.swift
//  Studi
//
//  Created by  Виктория on 31.01.2026.
//

import SwiftUI

struct BottomNavigationBarView: View {
    @Binding var path: [Destination]
    
    var body: some View {
        VStack {
            Spacer()
            
            ZStack {
                
                Rectangle()
                    .fill(.launchBackground)
                    .frame(height: 100)
                    .clipShape(
                        .rect(
                            topLeadingRadius: 32,
                            topTrailingRadius: 32
                        )
                    )
                
                HStack {
                    Spacer()
                    
                    Circle()
                        .fill(.launchBackground)
                        .frame(height: 90)
                        .offset(y: -30)
                    
                    Spacer()
                }
                
                
                HStack {
                    
                    Spacer()
                    
                    VStack(spacing: 15) {
                        Capsule()
                            .fill(path.last == .home ? .accent : .launchBackground)
                            .frame(width: 35, height: 2)
                        
                        Button {
                            path.append(.home)
                        } label: {
                            VStack {
                                Image(path.last == .home ? "home.fill" : "home")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 35, height: 35)
                                
                                Text("Home")
                                    .foregroundStyle(path.last == .home ? .accent : .secondaryText)
                                    .font(.caption2)
                                    
                            }
                        }
                    }
                    .frame(width: 55)
                    .padding(.bottom, 25)
                    
                    Spacer()
                    
                    VStack(spacing: 15) {
                        Capsule()
                            .fill(path.last == .courses ? .accent : .launchBackground)
                            .frame(width: 35, height: 2)
                        
                        Button {
                            path.append(.courses)
                        } label: {
                            VStack {
                                Image(path.last == .courses ? "book.fill" : "book")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 35, height: 35)
                                
                                Text("Courses")
                                    .foregroundStyle(path.last == .courses ? .accent : .secondaryText)
                                    .font(.caption2)
                                    
                            }
                        }
                    }
                    .frame(width: 55)
                    .padding(.bottom, 25)
                    
                    Spacer()
                    
                    ZStack {
                        Circle()
                            .trim(from: 0.6, to: 0.9)
                            .fill(.clear)
                            .stroke(path.last == .search ? .accent : .launchBackground, style: StrokeStyle(lineWidth: 2, lineCap: .round))
                            .frame(height: 75)
                            .offset(y: -32)
                        
                        Circle()
                            .fill(.accent.opacity(0.05))
                            .frame(height: 65)
                            .offset(y: -30)
                        
                        Button {
                            path.append(.search)
                        } label: {
                            
                            ZStack {
                                Image("search")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 30, height: 30)
                                    .padding(.bottom, 60)
                                
                                Text("Search")
                                    .foregroundStyle(path.last == .search ? .accent : .secondaryText)
                                    .font(.caption2)
                                    .padding(.top, 30)
                            }
                        }
                    }
                    
                    Spacer()
                    
                    VStack(spacing: 15) {
                        Capsule()
                            .fill(path.last == .messages ? .accent : .launchBackground)
                            .frame(width: 35, height: 2)
                        
                        Button {
                            path.append(.messages)
                        } label: {
                            VStack {
                                Image(path.last == .messages ? "message.fill" : "message")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 35, height: 35)
                                
                                Text("Messages")
                                    .foregroundStyle(path.last == .messages ? .accent : .secondaryText)
                                    .font(.caption2)
                                    
                            }
                        }
                    }
                    .frame(width: 55)
                    .padding(.bottom, 25)
                    
                    Spacer()
                    
                    VStack(spacing: 15) {
                        Capsule()
                            .fill(path.last == .account ? .accent : .launchBackground)
                            .frame(width: 35, height: 2)
                        
                        Button {
                            path.append(.account)
                        } label: {
                            VStack {
                                Image(path.last == .account ? "account.fill" : "account")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 35, height: 35)
                                
                                Text("Account")
                                    .foregroundStyle(path.last == .account ? .accent : .secondaryText)
                                    .font(.caption2)
                                    
                            }
                        }
                    }
                    .frame(width: 55)
                    .padding(.bottom, 25)
                    
                    Spacer()
                }
            }
        }
        .ignoresSafeArea()
        .transaction { $0.disablesAnimations = true }
    }
}

#Preview {
    @Previewable @State var path = [Destination]()
    BottomNavigationBarView(path: $path)
}
