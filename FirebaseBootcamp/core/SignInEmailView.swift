//
//  SignInEmailView.swift
//  FirebaseBootcamp
//
//  Created by Sean Carter on 2/21/26.
//

import SwiftUI
internal import Combine
import FirebaseStorage


@MainActor
final class SignInEmailViewModel: ObservableObject {
    @Published var email = ""
    @Published var password = ""
    @Published var photo = ""

    
    func signUp(){
        guard !email.isEmpty, !password.isEmpty else {
            print("NO User info found")
            
            return
        }
        
        
        Task{
            do {
                let returnedUserData = try await AuthenticationManager.shared.createUser(email: email, password: password)
                print("Created!!!! good job")
                print(returnedUserData)
               
                let user = DBUser(auth: returnedUserData)
                
                try await UserManager.shared.createNewUser(user: user)
              //  try await UserManager.shared.createNewUser(auth: returnedUserData)
                print("DB user created")
              print(returnedUserData)
                
                
               
                
            }catch{
                print ("Error: \(error)")
            }
            
           // self.persistImageToStorage(user: returnedUserData)
        }
    
        
    }
    
 
    
    }
struct SignInEmailView: View {
   
    @StateObject private var viewModel = SignInEmailViewModel()
    @Binding var showSignInView: Bool
   
    var body: some View {
        VStack{
            ScrollView{
               
                
                TextField("Email...", text: $viewModel.email)
                    .padding()
                    .background(Color.gray.opacity(0.3))
                    .cornerRadius(10)
                
                
                SecureField("Password...", text: $viewModel.password)
                    .padding()
                    .background(Color.gray.opacity(0.3))
                    .cornerRadius(10)
                
                Button{
                    viewModel.signUp()
                   
                    showSignInView = false
                }label:{
                    Text("Sign up with email")
                        .font(.headline)
                        .foregroundStyle(Color(.white))
                        .frame(height:55)
                        .frame(maxWidth:.infinity)
                        .background(Color.blue)
                        .cornerRadius(10)
                }
                Spacer()
            }
            
        }
        .padding()
        .navigationTitle("Sign up")
               
    }
}

#Preview {
    NavigationStack{
        SignInEmailView(showSignInView: .constant(false))
    }
}
