//
//  Enemy.swift
//  AMAFinal
//
//  Created by ALLEN LIU on 12/8/26.
//

import Foundation
import SwiftUI
import SwiftData

struct enemy: Identifiable{
    let id = UUID()
    
    //boss stats toggle
    var Boss: Bool = false

    //stats
    var HP:Int{
        Boss ? 500 : 50
    }
    var radius:Int {
        Boss ? 30 : 10
    }
    var damage: Int {
        Boss ? 50 : 5
    }
    
    //positioning
    var position: CGPoint
    var speed: Int{
        Boss ? 10 : 20
    }
    
    init(Boss: Bool, position: CGPoint) {
        self.Boss = Boss
        self.position = position
    }
    
}
