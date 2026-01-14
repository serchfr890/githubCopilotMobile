# NewsTechApp

Pequeña app SwiftUI de ejemplo que muestra una lista de titulares de noticias.

Resumen
- `NewsView`: vista principal que muestra una lista de noticias.
- `ArticleRowView`: subvista reutilizable para representar una fila de artículo.
- `Article`: modelo `Decodable` y `Identifiable` que representa un artículo.
- `NewsService`: servicio simple que descarga y decodifica JSON desde una API REST usando `async/await` y `URLSession`.
- `NewsViewModel`: `ObservableObject` que maneja la carga de artículos y expone estado (`articles`, `isLoading`, `errorMessage`).

Cómo ejecutar
1. Abre el proyecto en Xcode:

```bash
open NewsTechApp.xcodeproj
```

2. Selecciona un simulador (por ejemplo, iPhone 14) y pulsa ▶️ (Run) en Xcode.

Alternativamente, desde la terminal puedes compilar con `xcodebuild` (ajusta scheme/destination según tu configuración):

```bash
xcodebuild -project NewsTechApp.xcodeproj -scheme NewsTechApp -destination 'platform=iOS Simulator,name=iPhone 14' build
```

Configurar la fuente de noticias
- Por defecto `NewsView` llama a `viewModel.load(from:)` con una URL de ejemplo (`https://example.com/api/news`). Reemplaza esa URL por el endpoint real de tu API en `NewsView.swift`.
- `NewsService` intenta decodificar tanto respuestas con clave superior `articles` como `results`, y también puede decodificar un array directo de artículos.

Notas
- El proyecto usa Swift Concurrency (`async/await`) y `JSONDecoder` con `ISO8601` para parsear fechas.
- Si tu API usa nombres de claves distintos (por ejemplo `title_text` en lugar de `title`), adapta `Article` o configura `JSONDecoder.keyDecodingStrategy`.

Siguientes mejoras posibles
- Cargar imágenes con `AsyncImage` en `ArticleRowView` usando `article.urlToImage`.
- Añadir pantalla de detalle y navegación al pulsar una fila.
- Manejo de errores en UI (mensaje y botón de reintento).

Contacto
- Si quieres que integre la carga real de la API, manejo de imágenes o la pantalla de detalle, dime la URL de la API o la estructura JSON completa y lo implemento.
