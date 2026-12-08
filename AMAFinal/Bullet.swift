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
    
    init(xChange: Double, yChange: Double) {
        self.xChange = xChange
        self.yChange = yChange
    }
    
    func toggleAppeared (){
        appeared.toggle()
    }
}
