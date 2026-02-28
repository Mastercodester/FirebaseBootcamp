//
//  ContentView.swift
//  FirebaseBootcamp
//
//  Created by Sean Carter on 2/20/26.
//

import SwiftUI
import Firebase
import FirebaseAuth




struct ContentView: View {
    
   @State var email:String = ""
    
   @State var password:String = ""
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            
            Form{
              Text("Create Email and Password")
                TextField("Email", text:$email)
                
                SecureField("Password", text: $password)
            }
      }
        .padding()
    
        
        Button {
            Auth.auth().createUser(withEmail: email, password: password)
        } label: {
            Text("Create User")
        }

        
       
    }
}

#Preview {
    ContentView()
}
