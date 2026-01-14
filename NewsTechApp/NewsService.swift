// NewsService.swift
import Foundation

enum NewsServiceError: Error {
    case invalidURL
    case badResponse(statusCode: Int)
    case decodingError(Error)
    case networkError(Error)
}

private struct NewsResponse: Decodable {
    let articles: [Article]?
    let results: [Article]?
    
    var items: [Article] {
        return articles ?? results ?? []
    }
}

final class NewsService {
    static let shared = NewsService()
    private init() {}
    
    private var decoder: JSONDecoder {
        let d = JSONDecoder()
        d.keyDecodingStrategy = .convertFromSnakeCase
        d.dateDecodingStrategy = .iso8601
        return d
    }
    
    func fetchArticles(from urlString: String) async throws -> [Article] {
        guard let url = URL(string: urlString) else { throw NewsServiceError.invalidURL }
        return try await fetchArticles(from: url)
    }
    
    func fetchArticles(from url: URL) async throws -> [Article] {
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            guard let http = response as? HTTPURLResponse else {
                throw NewsServiceError.badResponse(statusCode: -1)
            }
            guard (200...299).contains(http.statusCode) else {
                throw NewsServiceError.badResponse(statusCode: http.statusCode)
            }
            
            // Try decoding a wrapper first, then an array directly
            if let wrapper = try? decoder.decode(NewsResponse.self, from: data) {
                return wrapper.items
            }
            do {
                return try decoder.decode([Article].self, from: data)
            } catch {
                throw NewsServiceError.decodingError(error)
            }
        } catch let err as NewsServiceError {
            throw err
        } catch {
            throw NewsServiceError.networkError(error)
        }
    }
}
