//
//  ArticleRowView.swift
//  NewsTechApp
//
//  Created on 13/01/26.
//

import SwiftUI

struct ArticleRowView: View {
    let article: Article

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            // Placeholder for thumbnail (could be AsyncImage later)
            Rectangle()
                .fill(Color.gray.opacity(0.3))
                .frame(width: 60, height: 60)
                .cornerRadius(8)

            VStack(alignment: .leading, spacing: 4) {
                Text(article.title)
                    .font(.headline)
                    .foregroundColor(.primary)
                    .lineLimit(2)

                if let description = article.description {
                    Text(description)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .lineLimit(2)
                }
            }
            Spacer()
        }
        .padding(.vertical, 8)
    }
}

#Preview {
    ArticleRowView(article: Article(title: "Titular de la noticia", description: "Breve descripción de ejemplo."))
        .previewLayout(.sizeThatFits)
        .padding()
}
