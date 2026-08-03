import Foundation
import UIKit

struct Post: Codable {
    let id: Int
    let title: String
    let body: String
}

struct Person: Codable {
    let name: PersonName
    let email: String
    let phone: String
    let location: PersonLocation
    let picture: PersonPicture
}

struct PersonName: Codable {
    let first: String
    let last: String
}

struct PersonLocation: Codable {
    let city: String
    let country: String
}

struct PersonPicture: Codable {
    let large: String
    let thumbnail: String
}

struct PersonResponse: Codable {
    let results: [Person]
}
struct Movie: Codable {
    let Title: String
    let Year: String
    let imdbID: String
    let Poster: String
}

struct MovieResponse: Codable {
    let Search: [Movie]?
}
let jobTitles = ["Director", "Project Manager", "iOS Developer", "Android Developer", "QA Engineer", "UI/UX Designer", "Backend Developer", "HR Manager", "Business Analyst", "DevOps Engineer"]

struct APIService {
    static func fetchPosts(completion: @escaping ([Post]) -> Void) {
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/posts") else { return }
        
        URLSession.shared.dataTask(with: url) { data, _, error in
            guard let data = data, error == nil else { return }
            guard let posts = try? JSONDecoder().decode([Post].self, from: data) else { return }
            DispatchQueue.main.async {
                completion(posts)
            }
        }.resume()
    }
    
    static func fetchPeople(completion: @escaping ([Person]) -> Void) {
        guard let url = URL(string: "https://randomuser.me/api/?results=15&nat=us,gb,au,ca") else {
            print("❌ URL invalid")
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                print("❌ Network error: \(error.localizedDescription)")
                return
            }
            
            guard let data = data else {
                print("❌ No data received")
                return
            }
            
            do {
                let response = try JSONDecoder().decode(PersonResponse.self, from: data)
                print("✅ People mile: \(response.results.count)")
                DispatchQueue.main.async {
                    completion(response.results)
                }
            } catch {
                print("❌ Decoding error: \(error)")
            }
        }.resume()
    }
    static func searchMovies(query: String, completion: @escaping ([Movie]) -> Void) {

        let searchText = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""

        let urlString = "https://www.omdbapi.com/?s=\(searchText)&type=movie&page=2&apikey=fb31d0ef"

        guard let url = URL(string: urlString) else {
            return
        }

        URLSession.shared.dataTask(with: url) { data, response, error in

            guard let data = data, error == nil else {
                return
            }

            do {

                let result = try JSONDecoder().decode(MovieResponse.self, from: data)

                DispatchQueue.main.async {

                    completion(result.Search ?? [])

                }

            } catch {

                print(error)

            }

        }.resume()
    }
    static func downloadImage(from urlString: String, completion: @escaping (UIImage?) -> Void) {
        guard let url = URL(string: urlString) else {
            completion(nil)
            return
        }
        URLSession.shared.dataTask(with: url) { data, _, _ in
            let image = data.flatMap { UIImage(data: $0) }
            DispatchQueue.main.async { completion(image) }
        }.resume()
    }
}

