//
//  RootView.swift
//  FirebaseBootcamp
//
//  Created by Sean Carter on 2/21/26.
//

import SwiftUI
import MapKit

struct RootView: View {
    @State  var showSignInView: Bool = false
   
    
    var body: some View {
        ZStack{
           NavigationStack{
               ProfileView(showSignInView: $showSignInView)
            
            }
        }
        .onAppear{
            let authUser = try? AuthenticationManager.shared.getAuthenticatedUser()
            self.showSignInView = authUser == nil
        }
        .fullScreenCover(isPresented: $showSignInView){
            NavigationStack{
                AuththenticationView(showSignInView: $showSignInView)
            }
        }
    }
}

#Preview {
    NavigationStack{
        RootView()
    }
}
