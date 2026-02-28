//
//  SettingsViewModel.swift
//  FirebaseBootcamp
//
//  Created by Sean Carter on 2/24/26.
//

import SwiftUI
import Firebase
internal import Combine



@MainActor
final class SettingsViewModel: ObservableObject{
   
   
    
    func signOut() throws {
        try AuthenticationManager.shared.signout()
    }
    
    func deleteAccount() async throws {
        try await AuthenticationManager.shared.deleteAccount()
        
    }
    
    func resetPassword() async throws {
    let autUser = try AuthenticationManager.shared.getAuthenticatedUser()
        
        guard let email = autUser?.email else{
            throw URLError(.badServerResponse)
        }
        try await AuthenticationManager.shared.resetPassword(email: email)
        
    }
    
    func updateEmail() async throws {
       let email = "newEmail1234@gmail.com"
        try await AuthenticationManager.shared.updateEmail(email: email)
        print("email updated")
    }
    
    func updatePassword()async throws{
        let password = "1234567"
        try await AuthenticationManager.shared.updatePassword(password: password)
        print("password updated")
        
        
    }
}


