//
//  AuththenticationView.swift
//  FirebaseBootcamp
//
//  Created by Sean Carter on 2/21/26.
//

import SwiftUI

struct AuththenticationView: View {
    @Binding var showSignInView: Bool
    var body: some View {
        VStack{
            
            NavigationLink{
                SignInEmailView(showSignInView: $showSignInView)
            }
            label: {
                Text("Create Account")
                    .font(.headline)
                    .foregroundStyle(Color(.white))
                    .frame(height:55)
                    .frame(maxWidth:.infinity)
                    .background(Color.blue)
                    .cornerRadius(10)
            }.padding()
            
            NavigationLink{
                SignInEmailView2(showSignInView:$showSignInView)
            }
            label: {
                Text("Sign in with email")
                    .font(.headline)
                    .foregroundStyle(Color(.white))
                    .frame(height:55)
                    .frame(maxWidth:.infinity)
                    .background(Color.blue)
                    .cornerRadius(10)
            }
            .padding()
        }.navigationTitle("Welcome")
    }
}

#Preview {
    NavigationStack{
        AuththenticationView(showSignInView: .constant(false))
    }
}
