//
//  PostListView.swift
//  MDI105_class3_demo
//
//  Created by Jorge Gabriel Marin Urias on 9/3/25.
//

//
//  PostsView.swift
//  MDI105_class2_demo
//
//  Created by Jorge Gabriel Marin Urias on 9/3/25.
//

import SwiftUI


// The Data Model. Should Match the API's JSON structure
// Codable to easily decode JSON
// Identifiable to be used in a List.
// File: Post.swift
struct Post: Codable, Identifiable {
    let id: Int
    let title: String
    let body: String
}

// A protocol that defines the requirement for any service that fetches posts.
// File: PostFetching.swift (it can be in a new folder Post
protocol PostFetching {
    func fetchPosts() async throws -> [Post]
}

// The API Call Function
// An async function Moto fetch and decode data from the API.
// File: api.swift (it can also be under folder "Services" like PostApi.swift)
// Our real service that makes a network call.
class APIService: PostFetching {
    func fetchPosts() async throws -> [Post] {
        // Create the URL
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/posts") else {
            throw URLError(.badURL) // Use a proper error
        }
        
        //Fetch data
        let (data, _) = try await URLSession.shared.data(from: url)
        
        // Decode JSON
        let decodedPosts = try JSONDecoder().decode([Post].self, from: data)
        return decodedPosts
    }
}

// The ViewModel
// File: PostsViewModel.swift

// import Foundation // this should be imported in the actual File

@MainActor // Ensures changes to @Published properties happen on the main thread.
class PostsViewModel: ObservableObject {
    
    @Published var posts: [Post] = []
    @Published var errorMessage: String?
    
    private let service: PostFetching
    
    // Dependency Injection: We can pass in ANY service that conforms to PostFetching.
    // We default to the real one for the live app.
    init(service: PostFetching = APIService()) {
        self.service = service
    }
    
    func loadPosts() async {
        do {
            self.posts = try await service.fetchPosts()
        } catch {
            self.errorMessage = "Failed to fetch posts: \(error.localizedDescription)"
        }
    }
}


// The Main View
// File: PostListView.swift
struct PostListView: View {
    // An instance of the ViewModel.
    @StateObject private var viewModel: PostsViewModel = PostsViewModel()
    
    var body: some View {
        NavigationView {
            // Check if the posts array is empty to show a loading indicator.
            if viewModel.posts.isEmpty {
                ProgressView("Fetching posts...")
                    .navigationTitle("Posts")
            } else {
                // Once posts are loaded, display them in a list.
                List(viewModel.posts) { post in
                    VStack(alignment: .leading) {
                        Text(post.title)
                            .font(.headline)
                            .padding(.bottom, 2)
                        Text(post.body)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
                .navigationTitle("Posts (\(viewModel.posts.count))")
            }
        }
        // The .task modifier runs this asynchronous code when the view appears.
        // It's the modern way to handle async operations in SwiftUI.
        .task {
            await viewModel.loadPosts()
        }
    }
}
