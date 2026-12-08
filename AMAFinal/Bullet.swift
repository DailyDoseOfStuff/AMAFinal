//
//  Bullet.swift
//  AMAFinal
//
//  Created by Alvin Wei on 12/7/26.
//

import Foundation
import SwiftUI

@Observable
class Bullet : Identifiable {
    let id = UUID()
    var xChange: Double
    var yChange: Double
    var appeared = false
    var angle: Double
    var time: Double
    var speed: Double
    
    init(xChange: Double, yChange: Double, speed: Double) {
        self.xChange = xChange
        self.yChange = yChange
        self.speed = speed
        angle = atan2(yChange, xChange)
        time = sqrt(pow(xChange, 2) + pow(yChange, 2))/speed
    }
    
    func toggleAppeared (){
        appeared.toggle()
    }
}
