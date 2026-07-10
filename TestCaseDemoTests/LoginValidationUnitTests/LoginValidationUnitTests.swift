//
//  LoginValidationUnitTests.swift
//  TestCaseDemoTests
//
//  Created by ibarts on 10/07/26.
//

import XCTest

@testable import TestCaseDemo
class LoginValidationUnitTests: XCTestCase {

    func test_LoginValidation_With_EmptyStrings_Returns_ValidationFailure(){

        // ARRANGE
        let validation = LoginValidation()
        let request = LoginRequest(userEmail: "", userPassword: "")

        // ACT
        let result = validation.validate(request: request)

        // ASSERT
        XCTAssertFalse(result.isValid)
        XCTAssertNotNil(result.message)
        XCTAssertEqual(result.message, "email or password cannot be empty")

    }

    func test_LoginValidation_With_EmptyEmail_Returns_ValidationFailure(){

        // ARRANGE
        let validation = LoginValidation()
        let request = LoginRequest(userEmail: "", userPassword: "test")

        // ACT
        let result = validation.validate(request: request)

        // ASSERT
        XCTAssertFalse(result.isValid)
        XCTAssertNotNil(result.message)
        XCTAssertEqual(result.message, "email or password cannot be empty")

    }

    func test_LoginValidation_With_EmptyPassword_Returns_ValidationFailure(){

        // ARRANGE
        let validation = LoginValidation()
        let request = LoginRequest(userEmail: "test", userPassword: "")

        // ACT
        let result = validation.validate(request: request)

        // ASSERT
        XCTAssertFalse(result.isValid)
        XCTAssertNotNil(result.message)
        XCTAssertEqual(result.message, "email or password cannot be empty")

    }

    func test_LoginValidation_With_InvalidEmailId_Returns_ValidationFailure(){

        // ARRANGE
        let validation = LoginValidation()
        let request = LoginRequest(userEmail: "test", userPassword: "test")

        // ACT
        let result = validation.validate(request: request)

        // ASSERT
        XCTAssertFalse(result.isValid)
        XCTAssertNotNil(result.message)
        XCTAssertEqual(result.message, "email id is invalid")
    }

    func test_LoginValidation_With_ValidRequest_Returns_Success(){

        // ARRANGE
        let validation = LoginValidation()
        let request = LoginRequest(userEmail: "codecat15@gmail.com", userPassword: "test")

        // ACT
        let result = validation.validate(request: request)

        // ASSERT
        XCTAssertTrue(result.isValid)
        XCTAssertNil(result.message)
    }
    
    func test_LoginValidation_With_InvalidCapitialLetterInEmail_Returns_ValidationSuccess(){
        // ARRANGE
        let validation = LoginValidation()
        let request = LoginRequest(userEmail: "codecat15@gmail.coM", userPassword: "test")
        // ACT
        let result = validation.validate(request: request)
        // ASSERT
        XCTAssertTrue(result.isValid)
        XCTAssertNil(result.message)
     
    }
    
    
    func test_LoginValidation_With_EnteredLessThanSixCharacterInPassword_Returns_ValidationFailure(){
        // ARRANGE
        let validation = LoginValidation()
        let request = LoginRequest(userEmail: "codecat15@gmail.com", userPassword: "Test")
        // ACT
        let result = validation.validate(request: request)
        // ASSERT
        XCTAssertFalse(result.isValid)
        XCTAssertNotNil(result.message)
     
    }
    
    
    func test_LoginValidation_With_EnteredCorrectPassword_Returns_ValidationSuccess(){
        // ARRANGE
        let validation = LoginValidation()
        let request = LoginRequest(userEmail: "codecat15@gmail.com", userPassword: "Test@123")
        // ACT
        let result = validation.validate(request: request)
        // ASSERT
        XCTAssertTrue(result.isValid)
        XCTAssertNil(result.message)
     
    }
    
}
