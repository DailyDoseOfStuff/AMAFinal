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
                    .rotationEffect(Angle(radians: bullet.angle))
                    .offset(x: bullet.appeared ? CGFloat(bullet.xChange) : CGFloat(0), y: bullet.appeared ? CGFloat(bullet.yChange) : CGFloat(0) )
                    .onAppear {
                        withAnimation(.linear(duration: bullet.time)) {
                            bullet.toggleAppeared()
                        }
                    }
            }
        }
        .onTapGesture { location in
            let xChange = location.x - 201
            let yChange = location.y - 389
            let bullety = Bullet(xChange: xChange, yChange: yChange, speed: 1000)
            print(bullety.angle)
            print("h")
            bullets.append(bullety)
        }
    }
}

#Preview {
    ContentView()
}
