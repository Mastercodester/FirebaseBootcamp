//
//  SettingsView.swift
//  FirebaseBootcamp
//
//  Created by Sean Carter on 2/21/26.
//

import SwiftUI
internal import Combine
import FirebaseAuth
import Foundation




struct SettingsView: View {
    @StateObject private var viewModel = SettingsViewModel()
    
    
    @Binding var showSignInView: Bool
    
    var body: some View {
        List{
            Button("Log Out"){
                Task{
                    do{
                        try viewModel.signOut()
                        showSignInView = true
                    }catch{
                        print ("Error: \(error)")
                    }
                }
            }
            emailSection
        }
        .navigationTitle("Settings")
    }
}

#Preview {
    NavigationStack{
        SettingsView(showSignInView: .constant(false))
    }
}


extension SettingsView {
    private var emailSection: some View {
        Section{
            Button("Reset Password"){
                Task{
                    do{
                        try await viewModel.resetPassword()
                        
                        print("password reset")
                    }catch{
                        print ("Error: \(error)")
                    }
                }
            }
            Button("Delete Account"){
                Task{
                    do{
                        try await viewModel.deleteAccount()
                        
                        showSignInView = true
                    }catch{
                        print ("Error: \(error)")
                    }
                }
            }
            
            Button("Update Email"){
                Task{
                    do{
                        try await viewModel.updateEmail()
                        print("Email Updated")
                        showSignInView = true
                    }catch{
                        print ("Error: \(error)")
                    }
                }
            }
            
            Button("Update Password"){
                Task{
                    do{
                        try await viewModel.updatePassword()
                        print("Password updated")
                        showSignInView = true
                    }catch{
                        print ("Error: \(error)")
                    }
                }
            }

        }header: {
            Text("Email Settings")
        }
         
    }
}
