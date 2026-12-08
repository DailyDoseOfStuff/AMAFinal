//
//  ContentView.swift
//  AMAFinal
//
//  Created by ALLEN LIU on 12/7/26.
//

import SwiftUI

struct ContentView: View {
    @State var x = -10
    @State var y = 100
    
    @State var x2 = 10
    @State var y2 = 0
    @State var isFaded = true
    
    @State var bullets: [Bullet] = []
    var body: some View {
        ZStack{
            Rectangle()
                .frame(width: 402, height: 778)
                .foregroundStyle(.blue)
            //this rectangle is just for figuring out coordinate stuff i guess
            
            Rectangle()
                .frame(width: 75, height: 75)
                //.position(x: 201, y: 389) this seems to be the center where the bulletviews spawn
            //positive y down, positive x right
            ForEach(bullets) { bullet in
                BulletView()
                    .rotationEffect(Angle(degrees: 90))
                    .offset(x: bullet.appeared ? CGFloat(bullet.xChange) : CGFloat(0), y: bullet.appeared ? CGFloat(bullet.yChange) : CGFloat(0) )
                    .onAppear {
                        withAnimation(.linear(duration: 1)) {
                            bullet.toggleAppeared()
                        }
                    }
            }
            
//            Circle()
//                .opacity(isFaded ? 0.2 : 1.0)
//                .animation(.easeInOut(duration: 0.3), value: isFaded)
//                .onTapGesture {
//                    isFaded.toggle()
//                }
            
//            BulletView()
//                .rotationEffect(Angle(degrees: 270.0))
//                .offset(x: CGFloat(x), y: isFaded ? 0 : CGFloat(y))
//                .animation(.easeInOut(duration: 1), value: isFaded)
//                .onAppear {
//                    isFaded.toggle()
//                }
            
//            BulletView()
//                .rotationEffect(Angle(degrees: 90.0))
//                .animation(.linear(duration: 0.2), value: y2)
//                .offset(x: CGFloat(x2), y: CGFloat(y2))
//                .onAppear {
//                    y2 = 200
//                }
        }
        .onTapGesture { location in
            var xLocation = location.x
            var yLocation = location.y
            var xChange = location.x - 201
            var yChange = location.y - 389
            var bullety = Bullet(xChange: xChange, yChange: yChange)
            bullets.append(bullety)
        }
    }
}

#Preview {
    ContentView()
}
