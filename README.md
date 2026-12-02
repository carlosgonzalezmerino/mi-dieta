# Mi plan Dr Body (PWA)

Dashboard personal de dieta y macros preparado como **Progressive Web App (PWA)** para desplegar en **Dokploy** (con HTTPS automático) e instalar en Android a pantalla completa con soporte offline.

## Estructura

```text
mi-dieta/
├── Dockerfile          # Imagen ligera nginx:1.27-alpine con healthcheck
├── nginx.conf          # Configuración Nginx optimizada para PWA y revalidación
├── .dockerignore
├── index.html          # Dashboard completo + registro del Service Worker
├── manifest.json       # Configuración de la PWA (nombre, colores, iconos)
├── sw.js               # Service Worker (network-first con caché offline)
└── icons/
    ├── icon.svg
    ├── icon-192.png
    ├── icon-512.png
    └── apple-touch-icon.png
```

## Despliegue en Dokploy

1. Sube este repositorio a GitHub.
2. En **Dokploy**, entra en tu proyecto y crea un servicio tipo **Application**.
3. En **Provider**, conecta el repositorio de GitHub (`main`) y activa **Auto Deploy** si quieres que cada `git push` actualice la dieta automáticamente.
4. En **Build Type**, selecciona **Dockerfile** (ruta `./Dockerfile`).
5. En **Domains**, añade tu dominio (por ejemplo `dieta.tudominio.com`):
   - **Container Port:** `80`
   - **HTTPS:** activado (Let's Encrypt)
6. Pulsa **Deploy**.

## Cómo actualizar el plan

Edita los datos en `index.html` (objeto `D`), haz `git commit` y `git push`:
- Dokploy reconstruye y despliega el contenedor automáticamente en segundos.
- Gracias a `Cache-Control: no-cache` en Nginx y a la estrategia *network-first* de `sw.js`, al abrir la app en el móvil con conexión recogerá el nuevo plan al instante, y seguirá funcionando sin conexión cuando no tengas cobertura.

## Instalar en Android

1. Abre tu URL HTTPS en **Chrome**.
2. Pulsa el menú (`⋮`) → **Instalar aplicación**.
3. Se añadirá al escritorio con su icono propio, pantalla completa y caché offline.

## Prueba rápida en local

```bash
python3 -m http.server 8080
```
