//
//  ProfileModel.swift
//  FirebaseBootcamp
//
//  Created by Sean Carter on 2/24/26.




import SwiftUI
import FirebaseFirestore




struct ProfileModel: Codable{
    
    @DocumentID var id: String?
    var name : String
    var age : Int
}
