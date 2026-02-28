//
//  AuthenticationManager.swift
//  FirebaseBootcamp
//
//  Created by Sean Carter on 2/21/26.
//



import SwiftUI
import FirebaseAuth

final class AuthenticationManager{
    static let shared = AuthenticationManager()
    private init() {
        
    }
    
    struct AuthDataResultModel {
        let uid: String
        let email: String?
        let photoUrl: String?
        
        init(user: User){
            self.uid = user.uid
            self.email = user.email
            self.photoUrl = user.photoURL?.absoluteString
        }
    }
    
    
    func getAuthenticatedUser() throws -> AuthDataResultModel? {
        guard let user = Auth.auth().currentUser else {
            throw URLError(.badServerResponse)
        }
        return AuthDataResultModel(user: user)
    }
    
    
    func createUser(email: String, password: String, photoUrl: String? = nil) async throws -> AuthDataResultModel{
        let authDataResult = try await Auth.auth().createUser(withEmail: email, password: password)
        
        return AuthDataResultModel(user: authDataResult.user)
    }
    
    func signout() throws {
        try Auth.auth().signOut()
    }
    
    
    func deleteAccount() throws {
        
        
        
        
        Auth.auth().currentUser?.delete()
        print("Account Deleted")
    }
    @discardableResult
    func signIn(email: String, password: String) async throws -> AuthDataResultModel{
        let authDataResult2 = try await Auth.auth().signIn(withEmail: email, password: password)
        
        return AuthDataResultModel(user:authDataResult2.user )
        
    }
    
    func resetPassword(email: String) async throws {
        try await Auth.auth().sendPasswordReset(withEmail: email)
        
    }
    
    func updatePassword(password: String)
    async throws{
        guard let user = Auth.auth().currentUser else {
            throw URLError(.badServerResponse)
        }
        try await user.updatePassword(to: password)
        
        
    }
    
    func updateEmail(email: String)
    async throws{
        guard let user = Auth.auth().currentUser else {
            throw URLError(.badServerResponse)
        }
        try await user.sendEmailVerification()
        
        
    }

//    func updatePhoto(photoUrl: String)
//    async throws{
//        guard let user = Auth.auth().currentUser else {
//            throw URLError(.badServerResponse)
//        }
//        try await user.setValue(photoUrl, forKey: "")
//        
//        
//    }
    
}
