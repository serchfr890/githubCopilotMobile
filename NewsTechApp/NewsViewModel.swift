//
//  NewsViewModel.swift
//  NewsTechApp
//
//  Created on 13/01/26.
//

import Foundation
import Combine

@MainActor
final class NewsViewModel: ObservableObject {
    @Published var articles: [Article] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil

    private let service: NewsService

    /// Inyecta `NewsService` para facilitar testing; por defecto usa `NewsService.shared`.
    init(service: NewsService = .shared) {
        self.service = service
    }

    /// Carga artículos desde una cadena URL.
    func load(from urlString: String) async {
        guard let url = URL(string: urlString) else {
            self.errorMessage = "URL inválida"
            return
        }
        await load(from: url)
    }

    /// Carga artículos desde una `URL`.
    func load(from url: URL) async {
        isLoading = true
        errorMessage = nil

        do {
            let items = try await service.fetchArticles(from: url)
            self.articles = items
        } catch {
            // Intenta formatear un mensaje legible
            if let nsError = error as NSError? {
                self.errorMessage = nsError.localizedDescription
            } else {
                self.errorMessage = String(describing: error)
            }
            self.articles = []
        }

        isLoading = false
    }

    /// Refresca usando la misma URL que se pasó originalmente; útil si mantienes la URL fuera.
    /// Implementación por defecto: vacía, el caller puede re-invocar `load`.
    func refresh(from url: URL) async {
        await load(from: url)
    }
}

// Convenience previews / sample data for SwiftUI previews/tests
extension NewsViewModel {
    static var sample: NewsViewModel {
        let vm = NewsViewModel(service: NewsService.shared)
        vm.articles = [
            Article(title: "Titular de la noticia 1"),
            Article(title: "Titular de la noticia 2"),
            Article(title: "Titular de la noticia 3")
        ]
        return vm
    }
}
