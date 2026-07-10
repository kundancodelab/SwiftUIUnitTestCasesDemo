//
//  SignUpView.swift
//  TestCaseDemo
//
//  Created by ibarts on 11/07/26.
//

import Foundation

import SwiftUI
@MainActor
struct SignUpView: View {
    
  @StateObject var viewModel: SignUpViewModel
    
    init(viewModel: SignUpViewModel) {
        self._viewModel =  StateObject(wrappedValue: SignUpViewModel())
    }
    
    var body: some View {
        Text("Sign Up View")
    }
}
