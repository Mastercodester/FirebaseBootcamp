//
//  SignInEmailView2.swift
//  FirebaseBootcamp
//
//  Created by Sean Carter on 2/23/26.
//

import SwiftUI
internal import Combine


@MainActor
final class SignInEmailViewModel2: ObservableObject {
    @Published var email = ""
    @Published var password = ""
    
    
   
    func signIn()async throws {
        let returnedUserData2 =   try await AuthenticationManager.shared.signIn(email: email, password: password)
      print("Signed In!!!! good job")
    print(returnedUserData2)
              
       
        
    }
}
struct SignInEmailView2: View {
    @StateObject private var viewModel = SignInEmailViewModel2()
    @Binding var showSignInView: Bool
    var body: some View {
        VStack{
            TextField("Email...", text: $viewModel.email)
                .padding()
                .background(Color.gray.opacity(0.3))
                .cornerRadius(10)
                
            
            SecureField("Password...", text: $viewModel.password)
                .padding()
                .background(Color.gray.opacity(0.3))
                .cornerRadius(10)
              
            Button{
                Task{
                    do{
                        try await viewModel.signIn()
                        showSignInView = false
                    }catch{
                        print ("Error: \(error)")
                    }
                }

            }label:{
                Text("Sign in with email")
                    .font(.headline)
                    .foregroundStyle(Color(.white))
                    .frame(height:55)
                    .frame(maxWidth:.infinity)
                    .background(Color.blue)
                    .cornerRadius(10)
            }
            Spacer()
            
            
        }
        .padding()
        .navigationTitle("Sign In")
    }
}

#Preview {
    NavigationStack{
        SignInEmailView2(showSignInView: .constant(false))
    }
}
