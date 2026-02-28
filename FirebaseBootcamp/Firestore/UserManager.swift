//
//  UserManager.swift
//  FirebaseBootcamp
//
//  Created by Sean Carter on 2/24/26.
//
import SwiftUI
import FirebaseFirestore
internal import FirebaseSharedSwift



struct Movie: Codable{
    let id:String
    let title:String
    let isPopular: Bool
}


struct DBUser: Codable {
    var userId: String
    var email: String?
    var photoUrl: String?
    var dateCreated: Date?
    
    //saving for sub
    var isPremium: Bool = false
 //for saving objects
    var preferences: [String]?
    var favoriteMovies: Movie?
   
    
    init(auth: AuthenticationManager.AuthDataResultModel){
        self.userId = auth.uid
        self.email = auth.email
        self.photoUrl = auth.photoUrl
        self.dateCreated = Date()
        self.isPremium = false
        self.preferences = nil
        self.favoriteMovies = nil
        
        
    }
    
    
    init(
        
        userId: String,
             email: String? = nil,
             photoUrl: String? = nil,
             dateCreated: Date? = nil,
            isPremium: Bool? = nil,
        preferences: [String]? = nil,
        favoriteMovies: Movie? = nil
    ){
     
                self.userId = userId
                self.email = email
                self.photoUrl = photoUrl
                self.dateCreated = dateCreated
                self.isPremium = isPremium ?? false
                self.preferences = preferences
                self.favoriteMovies = favoriteMovies
        
    }
    
   
//    func togglePremiumStatus() -> DBUser {
//        let currentValue = isPremium ?? false
//        
//      return  DBUser(userId: userId,
//                     email: email,
//                     photoUrl: photoUrl,
//                     dateCreated: dateCreated,
//                     isPremium: !currentValue)
//    }
    
//    mutating func togglePremiumStatus(){
//        let currentValue = isPremium ?? false
//        isPremium = !currentValue
//    }
    
    
    
    
    //what the box is called and hows its stored
    enum CodingKeys: String, CodingKey {
        case userId = "user_id"
        case email = "email"
        case photoUrl = "photo_url"
        case dateCreated = "date_created"
        case isPremium = "user_isPremium"
        case preferences = "preferences"
        case favoriteMovies = "favorite_movies"
    }
    //how we take stuff out of box
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.userId = try container.decode(String.self, forKey: .userId)
        self.email = try container.decodeIfPresent(String.self, forKey: .email)
        self.photoUrl = try container.decodeIfPresent(String.self, forKey: .photoUrl)
        self.dateCreated = try container.decodeIfPresent(Date.self, forKey: .dateCreated)
        self.isPremium = try container.decode(Bool.self, forKey: .isPremium)
        self.preferences = try container.decodeIfPresent([String].self, forKey: .preferences)
        self.favoriteMovies = try container.decodeIfPresent(Movie.self, forKey: .favoriteMovies)
    }
    
    //how we put stuff iside of box
    func encoder(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(self.userId, forKey: .userId)
        try container.encodeIfPresent(self.email, forKey: .email)
        try container.encodeIfPresent(self.photoUrl, forKey: .photoUrl)
        try container.encodeIfPresent(self.dateCreated, forKey: .dateCreated)
        try container.encodeIfPresent(self.isPremium, forKey: .isPremium)
        try container.encodeIfPresent(self.preferences, forKey: .preferences)
        try container.encodeIfPresent(self.favoriteMovies, forKey: .favoriteMovies)
    }
    
}




final class UserManager{

    static let shared = UserManager()
    private init(){}
    
    private let userCollection = Firestore.firestore().collection("users")
    
    private func userDocument(userId: String) -> DocumentReference {
        userCollection.document(userId)
    }
    
    private let encoder: Firestore.Encoder = {
        let encoder = Firestore.Encoder()
//        encoder.keyEncodingStrategy = .convertToSnakeCase
        return encoder
    }()
    
    private let decoder: Firestore.Decoder = {
        let decoder = Firestore.Decoder()
//        decoder.keyDecodingStrategy = .convertFromSnakeCase
        return decoder
    }()
    
    
    
    func createNewUser(user: DBUser) async throws{
        try userDocument(userId: user.userId).setData(from: user, merge: false)
    }
    
    
    
  //  func createNewUser(auth: AuthenticationManager.AuthDataResultModel)async throws{
        
    //      var userData: [String: Any] = [
            //           "user_id" : auth.uid,
           
            //           "date_created" : Timestamp()
            
            //      ]
        
    //     if let email = auth.email {
            //          userData["email"] = email
            //    }
        
            //   if let photoUrl = auth.photoUrl{
    //      userData["photo_url"] = photoUrl
            //    }
   //     try await userDocument(userId: auth.uid).setData(userData, merge: false)
       
  //  }
    
    
    func getUser(userId: String) async throws -> DBUser {
        try await userDocument(userId: userId).getDocument(as: DBUser.self)
    }
    
//    func updateUserPremiumStatus(user: DBUser) async throws{
//        try  userDocument(userId: user.userId).setData(from: user, merge: true)
//    }
//    
    func updateUserPremiumStatus(userId: String, isPremium: Bool) async throws{
      let data: [String: Any] = [
            
        DBUser.CodingKeys.isPremium.rawValue : isPremium
        ]
        
        
        try  await userDocument(userId: userId).updateData(data)
    }
    
//
//    func getUser(userId: String) async throws -> DBUser {
//        let snapshot =  try await userDocument(userId: userId).getDocument()
//        
//        guard let data = snapshot.data(),    let userId = data["user_id"] as? String else {
//            throw URLError(.badServerResponse)
//        }
//        
//     
//        let email = data["email"] as? String
//        let photoUrl = data["photo_url"] as? String
//        let dateCreated = data["date_created"] as? Date
//        
//        return DBUser(userid: userId, email: email, photoUrl: photoUrl, dateCreated: dateCreated)
//        
//        
//    }
    
    
    
    
    
    func addUserPreferences(userId: String, preference: String) async throws {
        let data: [String:Any] = [
            DBUser.CodingKeys.preferences.rawValue : FieldValue.arrayUnion([preference])
        ]
        
        try await userDocument(userId: userId).updateData(data)
    }
    
    
    func addFavoriteMovies(userId: String, movie: Movie) async throws {
        guard let data = try? encoder.encode(movie) else {
            throw URLError(.badURL)
        }
        let dict: [String:Any] = [
            DBUser.CodingKeys.favoriteMovies.rawValue : data
        ]
        
        try await userDocument(userId: userId).updateData(dict)
    }
    
    
    
    func removeUserPreferences(userId: String, preference: String) async throws {
        let data: [String:Any] = [
            DBUser.CodingKeys.preferences.rawValue : FieldValue.arrayRemove([preference])
        ]
        
        try await userDocument(userId: userId).updateData(data)
    }
    
    
    func removeFavoriteMovie(userId: String) async throws {
        let data: [String:Any?] = [
            DBUser.CodingKeys.favoriteMovies.rawValue : nil
        ]
        
        try await userDocument(userId: userId).updateData(data as [AnyHashable: Any])
    }
    
}
