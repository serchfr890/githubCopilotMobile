//
//  NewsView.swift
//  NewsTechApp
//
//  Created by GitHub Copilot on 13/01/26.
//

import SwiftUI

struct NewsView: View {
    @StateObject private var viewModel = NewsViewModel()

    var body: some View {
        NavigationView {
            Group {
                if viewModel.isLoading {
                    ProgressView()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    List(viewModel.articles) { article in
                        ArticleRowView(article: article)
                    }
                }
            }
            .navigationTitle("Noticias")
            .onAppear {
                // Cambia la URL por la de tu API real
                Task {
                    await viewModel.load(from: "https://example.com/api/news")
                }
            }
        }
    }
}

#Preview {
    NewsView()
}
