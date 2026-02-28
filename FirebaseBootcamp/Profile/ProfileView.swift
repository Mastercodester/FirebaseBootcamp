//
//  ProfileView.swift
//  FirebaseBootcamp
//
//  Created by Sean Carter on 2/23/26.
//

import SwiftUI
import FirebaseAuth
internal import Combine
import FirebaseStorage

@MainActor
final class ProfileViewModel: ObservableObject {
    
    @Published private(set) var user: DBUser? = nil
 
    
    
    func loadCurrentUser() async throws {
        let authDataResult = try  AuthenticationManager.shared.getAuthenticatedUser()
        
        self.user = try await UserManager.shared.getUser(userId: authDataResult!.uid)
        
    }
    
    func togglePremiumStatus(){
        guard let user else { return }
        let currentValue = user.isPremium ?? false
        
        Task{
            try await UserManager.shared.updateUserPremiumStatus(userId: user.userId, isPremium: !currentValue)
             self.user = try await UserManager.shared.getUser(userId: user.userId)
        }
    }
    
    
    func addUserPreference(text: String){
        guard let user else {return}
        
        Task{
            try await UserManager.shared.addUserPreferences(userId: user.userId, preference: text)
             self.user = try await UserManager.shared.getUser(userId: user.userId)
            print("preference added")
        }
        
    }
    
    func removeUserPreference(text: String){
        guard let user else {return}
        
        Task{
            try await UserManager.shared.removeUserPreferences(userId: user.userId, preference: text)
             self.user = try await UserManager.shared.getUser(userId: user.userId)
            print("preference removed")
        }
        
    }
    
    func addFavoriteMovie(){
        guard let user else {return}
        let movie = Movie(id: "1", title: "Im Here", isPopular: true)
        Task{
            try await UserManager.shared.addFavoriteMovies(userId: user.userId, movie: movie)
             self.user = try await UserManager.shared.getUser(userId: user.userId)
            print("movie added")
        }
        
    }
    
    
    func removeFavoriteMovie(){
        guard let user else {return}
        
        Task{
            try await UserManager.shared.removeFavoriteMovie(userId: user.userId )
             self.user = try await UserManager.shared.getUser(userId: user.userId)
            print("movie removed")
        }
        
    }

    
    
}



struct ProfileView: View {
    
  @StateObject private var viewModel = ProfileViewModel()
    
    @Binding var showSignInView: Bool

    
    let preferenceOptions: [String] = ["Sports", "Movies", "Books"]
    private func preferenceIsSelected(text: String) -> Bool {
        viewModel.user?.preferences?.contains(text) == true
    }
    
    var body: some View {
        List{
                if let user = viewModel.user{
                Text("UserId: \(user.userId)")
                
                
                
                
                Button{
                    viewModel.togglePremiumStatus()
                }label: {
                    Text("User is premium: \((user.isPremium ?? false).description.capitalized)")
                }
                
                
                
                
                
                
                
                
                VStack{
                    HStack{
                        
                        ForEach(preferenceOptions, id: \.self) { string in
                            Button(string){
                                if preferenceIsSelected(text: string){
                                    viewModel.removeUserPreference(text: string)
                                }else{
                                    viewModel.addUserPreference(text:string)
                               
                                }
                                
                                
                    
                            }.font(.headline)
                                .buttonStyle(.borderedProminent)
                                .tint(preferenceIsSelected(text: string) == true ? .green : .red)
                        }
                        
                        
                        
                    }
                    
                    Text("User preferences: \((user.preferences ?? []).joined(separator: ","))")
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                
                    Button{
                        if user.favoriteMovies == nil{
                            viewModel.addFavoriteMovie()
                        }else {
                            viewModel.removeFavoriteMovie()
                        }
                    }label: {
                        Text("Favorite movie: \((user.favoriteMovies?.title ?? ""))")
                    }
                    
                
                
            }
            
            
        }

        
        
       
        .task{
            try?  await viewModel.loadCurrentUser()
        }
        
        .navigationTitle("Profile")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing){
                    
                    NavigationLink{
                        SettingsView(showSignInView: $showSignInView)
                    }label: {
                        Image(systemName: "gear")
                            .font(.headline)
                    }
                    
                    
                    
                    
                   
                }
            }
       
        
       
    }
}

#Preview {NavigationStack{
    RootView()}
}
