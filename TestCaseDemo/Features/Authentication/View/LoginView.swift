//
//  LoginView.swift
//  TestCaseDemo
//
//  Created by ibarts on 10/07/26.
//

import Foundation
import SwiftUI

struct LoginView: View {
    
  @StateObject var viewModel: LoginViewModel
    
    init(viewModel: LoginViewModel) {
        self._viewModel =  StateObject(wrappedValue: LoginViewModel())
    }
    
    var body: some View {
        VStack {
            Text("Login View")
        }.padding()
    }
}


