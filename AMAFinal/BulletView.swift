//
//  BulletView.swift
//  AMAFinal
//
//  Created by Alvin Wei on 12/7/26.
//

import SwiftUI

struct BulletView: View {
    var body: some View {
        Rectangle()
            .frame(width: 30, height: 7)
            .foregroundStyle(.yellow)
            .onAppear {
                print("appeared")
            }
    }
}

#Preview {
    BulletView()
}
