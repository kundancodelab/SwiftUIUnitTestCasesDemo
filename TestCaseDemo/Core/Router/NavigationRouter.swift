//
//  RouterCoordinator.swift
//  FrameInvaders
//
//  Created by ibarts on 15/05/26.
//


import Foundation
import SwiftUI

import Combine

protocol NavigationDestination {
    associatedtype Destination:View
    var title:String { get }
    
    @ViewBuilder
    var destinationView:Destination { get }
}

class Router<Destination:NavigationDestination>: ObservableObject {
    @Published var navPaths:[Destination] = []
    
    func navigate(_ destination:Destination) {
        navPaths.append(destination)
    }
    
    func navigateBack() {
        guard !navPaths.isEmpty else { return }
        navPaths.removeLast()
    }
    
    func navigateToRoot() {
        navPaths.removeLast(navPaths.count)
    }
    
}
