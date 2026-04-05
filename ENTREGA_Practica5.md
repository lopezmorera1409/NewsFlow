# Práctica programada 5 (Evaluable)  
## Actividad general de temas desarrollados — Proyecto **NewsFlow**

**Fecha del documento:** 5 de abril de 2026  

---

### Datos del estudiante *(completar antes de entregar)*

| Campo | Información |
|--------|-------------|
| Nombre completo | *(completar)* |
| Carné | *(completar)* |
| Curso / grupo | *(completar)* |
| Profesor(a) | *(completar)* |
| Modalidad | Individual *(según consigna)* |

---

### 1. Resumen ejecutivo

**NewsFlow** es una aplicación móvil/web desarrollada en **Flutter** que integra la API pública **NewsAPI.org** para mostrar **noticias en tiempo real** organizadas por **categorías** (por ejemplo: tecnología, negocios, deportes, salud, ciencia). Incluye **pantalla de inicio de sesión**, **selección de categorías**, **lista dinámica de noticias** y **pantalla de detalle** con enlace a la fuente original.

**Repositorio:** [https://github.com/lopezmorera1409/NewsFlow](https://github.com/lopezmorera1409/NewsFlow)

---

### 2. Consigna oficial — Cumplimiento

Con base en el documento *Práctica programada 5 (Evaluable)* — Universidad Fidélitas Virtual:

| Requisito | Cómo se cumple en NewsFlow |
|-----------|----------------------------|
| Diseño de interfaz gráfica (GUI) | Interfaz con **Material Design 3**, tipografía clara, tarjetas para noticias y navegación por **AppBar** y botones. |
| Integración con API de noticias | Consumo de **GET** `https://newsapi.org/v2/top-headlines` con parámetros `country`, `category`, `pageSize` y `apiKey`. |
| Uso de **widgets dinámicos** | Listas generadas desde JSON (`ListView` / datos de la API): imagen, título, descripción. |
| Adjuntar código fuente | Proyecto Flutter en repositorio o archivo comprimido *(indicar enlace en sección 8)*. |
| **Mínimo 3 ventanas** | 1) Login · 2) Categorías · 3) Lista por categoría · *(adicional)* 4) Detalle de artículo. |
| Ventana de **autenticación** | Pantalla de **email y contraseña** con validación básica (campos no vacíos) y navegación al inicio. |
| Ventana de noticias por **secciones/categorías** | Pantalla con **grid/lista de categorías** navegables. |
| Ventana con **contenido de cada categoría** | Pantalla de **lista filtrada** según la categoría elegida. |

**Instrucciones administrativas:** trabajo **individual**; entregar **enlace al buzón** correspondiente; incluir **procedimiento** y **resultado final**; cuidar **ortografía y redacción** *(revisar este documento antes de enviar)*.

---

### 3. Tecnologías y arquitectura

| Elemento | Descripción |
|----------|-------------|
| Framework | **Flutter** (Dart) |
| UI | **Material 3** |
| Red | Paquete **`http`** |
| Enlaces externos | Paquete **`url_launcher`** |
| Organización del código | Capas: **`models/`**, **`services/`**, **`screens/`**, **`widgets/`** |
| API externa | **NewsAPI.org** — [Top headlines](https://newsapi.org/docs/endpoints/top-headlines) |

**Nota (FlutterFlow / CORS):** el **plan Developer** de NewsAPI **no permite** peticiones desde el **navegador** salvo **localhost** (`corsNotAllowed`). El test en FlutterFlow puede fallar aunque la integración sea correcta; en **emulador/dispositivo** o **Chrome en localhost** suele funcionar.

---

### 4. Procedimiento (metodología)

1. Análisis de consigna y flujo Login → Categorías → Lista → Detalle.  
2. Diseño de UI (grid, tarjetas).  
3. Modelado JSON null-safe.  
4. Servicio HTTP dedicado con manejo de errores.  
5. Autenticación demo (validación local).  
6. Pantallas con carga, error y refresh.  
7. Pruebas locales y documentación.  

---

### 5. Resultado final — Descripción funcional

- **Login** → **Categorías** → **Lista** por API → **Detalle** con enlace externo.  
- Manejo de errores de red y timeout.

---

### 6. Evidencias — Capturas *(insertar en PDF)*

1. Login · 2. Categorías · 3. Lista con datos · 4. Detalle · 5. Carga o error *(opcional)*.

---

### 7. Cómo ejecutar

```bash
cd NewsFlow
flutter pub get
flutter create .    # si faltan carpetas de plataforma
flutter run -d chrome --dart-define=NEWS_API_KEY=TU_CLAVE
```

Ver `README.md` y `lib/config/news_api_credentials.dart` / `news_api_credentials.example.dart`.

---

### 8. Enlaces de entrega *(completar)*

| Entregable | Enlace |
|------------|--------|
| Buzón Fidélitas | *(pegar)* |
| Código (GitHub) | https://github.com/lopezmorera1409/NewsFlow |

---

### 9. Autoevaluación *(completar según rúbrica)*

| Indicador | Comentario |
|-----------|------------|
| DD.1 – DD.7 | *(rellenar)* |

---

### 10. Conclusiones

*(2–4 oraciones.)*

---

### 11. Referencias

- [NewsAPI — Top headlines](https://newsapi.org/docs/endpoints/top-headlines)  
- [Flutter docs](https://docs.flutter.dev/)  

---

*Exportar a PDF, completar campos, insertar capturas y revisar ortografía antes del envío.*
