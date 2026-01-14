//
//  Article.swift
//  NewsTechApp
//
//  Created on 13/01/26.
//

import Foundation

/// Modelo ligero para representar un artículo de noticias.
///
/// Asunciones razonables (si tu JSON difiere, dime y lo adapto):
/// - Campos comunes: "id" (String|Int), "title", "description", "url", "urlToImage", "publishedAt" (ISO8601 string), "author", "content", "source".
/// - Si no hay un campo "id" se genera un UUID string para cumplir `Identifiable`.

public struct Article: Identifiable, Decodable {
    // Usamos String para que pueda contener UUID o el id proporcionado por la API
    public let id: String
    public let title: String
    public let description: String?
    public let url: URL?
    public let urlToImage: URL?
    public let publishedAt: Date?
    public let author: String?
    public let content: String?
    public let source: Source?

    private enum CodingKeys: String, CodingKey {
        case id, title, description, url, urlToImage, publishedAt, author, content, source
    }

    // Custom decode to accept multiple id types and parse dates/URLs from strings
    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        // id: puede venir como String o Int; si no existe, generar UUID
        if let idString = try? container.decode(String.self, forKey: .id) {
            id = idString
        } else if let idInt = try? container.decode(Int.self, forKey: .id) {
            id = String(idInt)
        } else {
            id = UUID().uuidString
        }

        // title es requerido según la mayoría de APIs
        title = try container.decode(String.self, forKey: .title)

        description = try? container.decodeIfPresent(String.self, forKey: .description)

        if let urlString = try? container.decodeIfPresent(String.self, forKey: .url), let parsed = URL(string: urlString) {
            url = parsed
        } else {
            url = try? container.decodeIfPresent(URL.self, forKey: .url)
        }

        if let imageString = try? container.decodeIfPresent(String.self, forKey: .urlToImage), let parsed = URL(string: imageString) {
            urlToImage = parsed
        } else {
            urlToImage = try? container.decodeIfPresent(URL.self, forKey: .urlToImage)
        }

        if let dateString = try? container.decodeIfPresent(String.self, forKey: .publishedAt) {
            // ISO8601 es la forma más común (p. ej. "2023-05-01T12:34:56Z").
            let iso = ISO8601DateFormatter()
            publishedAt = iso.date(from: dateString)
        } else {
            publishedAt = try? container.decodeIfPresent(Date.self, forKey: .publishedAt)
        }

        author = try? container.decodeIfPresent(String.self, forKey: .author)
        content = try? container.decodeIfPresent(String.self, forKey: .content)
        source = try? container.decodeIfPresent(Source.self, forKey: .source)
    }

    // Conveniencia para crear manualmente artículos en tests/previews
    public init(id: String = UUID().uuidString,
                title: String,
                description: String? = nil,
                url: URL? = nil,
                urlToImage: URL? = nil,
                publishedAt: Date? = nil,
                author: String? = nil,
                content: String? = nil,
                source: Source? = nil) {
        self.id = id
        self.title = title
        self.description = description
        self.url = url
        self.urlToImage = urlToImage
        self.publishedAt = publishedAt
        self.author = author
        self.content = content
        self.source = source
    }
}

public struct Source: Decodable {
    public let id: String?
    public let name: String?
}
