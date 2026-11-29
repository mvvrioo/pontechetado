# PonteChetado

**Nombre del proyecto:** PonteChetado

## Descripción
PonteChetado es una aplicación móvil enfocada en la gestión y gamificación del entrenamiento físico.

**Qué hace:** permite a los usuarios registrar sus entrenamientos diarios, llevando un control de series, repeticiones y pesos. El gimnasio valida el pago de la membresía y con eso se desbloquea la versión Premium, que ofrece rutinas personalizadas según el objetivo, niveles y experiencia (XP), un avatar que evoluciona al subir de nivel, un chatbot de ejercicios, el ranking Top 10 del gimnasio y un botón para pedir la ayuda de un entrenador.

**A quién va dirigido:** usuarios de gimnasios que quieren entrenar con buenas rutinas sin tener conocimientos previos de fitness, y los propios gimnasios.

**Qué problema resuelve:** mejora la retención y la fidelización de los socios, le da una imagen más premium al gimnasio y alivia la carga de los entrenadores gracias al chatbot y a las solicitudes de ayuda desde la app.

### Funcionalidades

| Épica | Qué incluye |
|---|---|
| 001 Registro y funciones básicas | Cuenta gratuita, inicio y cierre de sesión, catálogo de ejercicios, rutinas y registro de series |
| 002 Validación Premium | El administrador del gimnasio activa o quita Premium con el correo del socio |
| 003 Registro de progreso | Rutina personalizada por objetivo (fuerza, hipertrofia, híbrido, salud), historial, volumen levantado y evolución de los pesos por ejercicio |
| 004 Avatar y gamificación | XP por volumen, niveles, avatar personalizable que evoluciona y chatbot de ejercicios |
| 005 Scoreboard Top 10 | Ranking de los más fuertes del gimnasio, que se recalcula al terminar el entrenamiento |
| 006 Ayuda de un profesional | El socio pide ayuda desde la app y el entrenador la recibe y la marca como atendida |

Roles: socio (gratis o Premium), entrenador, administrador del gimnasio y superadmin (equipo PonteChetado).

### Pruébala en línea

La app está publicada en Hostinger (servidor PHP y base de datos MySQL incluidos):

**https://stormy-mediumturquoise-pelican-37.hostingersite.com**

Se puede abrir en el computador o en el celular. En iPhone, desde Safari: botón Compartir → "Agregar a pantalla de inicio", y queda instalada con su ícono. Para entrar, usa las [cuentas de demostración](#cuentas-de-demostración).

## Tecnologías utilizadas
- **App (frontend):** Flutter, lenguaje Dart.
- **API (backend):** PHP 8 con una API REST que responde JSON, sobre Apache.
- **Base de datos:** MySQL 8.
- **Cloud:** Hostinger (hosting con PHP y MySQL), donde está publicada la versión web.
- **Entorno:** XAMPP para desarrollo local, o Docker (ver [`Instalacion_Docker/README_DOCKER.md`](Instalacion_Docker/README_DOCKER.md)).

## Instrucciones para ejecutar el proyecto localmente

Hay dos formas. La más simple es la primera.

### Opción 1 (recomendada): Docker, con un clic

1. Instalar **Docker Desktop** (https://www.docker.com/products/docker-desktop/) y abrirlo.
2. Hacer doble clic en **`Instalacion_Docker/INSTALAR.bat`**.
3. Se abre la app en **http://localhost:8081**. La primera vez tarda unos minutos.

Para apagarla: doble clic en `Instalacion_Docker/APAGAR.bat`. Más detalles en [`Instalacion_Docker/README_DOCKER.md`](Instalacion_Docker/README_DOCKER.md).

### Opción 2: XAMPP (paso a paso)

1. Clonar el repositorio.
2. **Base de datos:** en MySQL Workbench ejecutar `base_de_datos/instalacion_completa.sql` (crea la base `pontechetado` con todas las tablas y el catálogo) y después `base_de_datos/datos_demo.sql` (crea las cuentas de demostración).
3. **Backend:** copiar la carpeta `backend` dentro de `C:\xampp\htdocs` con el nombre `PonteChetado`. Luego copiar `config/db.example.php` como `config/db.php` y poner la contraseña de MySQL. Encender Apache en XAMPP.
4. **App:** en la carpeta `app` ejecutar `flutter pub get` y después `flutter run -d chrome` (o en un emulador o teléfono).

Para probar en un teléfono físico, escribir la IP del computador en `app/lib/config.dart`.

### Cuentas de demostración

Sirven en las dos opciones y en la versión publicada. Todas usan la contraseña **Chetado2026**:

| Rol | Correo |
|---|---|
| Superadmin | superadmin.demo@pontechetado.test |
| Admin del gimnasio | admin.demo@pontechetado.test |
| Entrenador | entrenador.demo@pontechetado.test |
| Socio Premium | usuario.demo@pontechetado.test |
| Socio gratis | gratis.demo@pontechetado.test |

### Pruebas

| Tipo | Comando | Qué revisa |
|---|---|---|
| API (88 pruebas) | `C:\xampp\php\php.exe C:\xampp\htdocs\PonteChetado\pruebas\probar_api.php` | El flujo completo de las 15 historias contra la API real. Crea datos de prueba y los borra al terminar |
| App (25 pruebas) | `flutter test` dentro de `app/` | Modelos, formato de datos, roles, ranking, solicitudes de ayuda y rutinas básicas |
| Código | `flutter analyze` dentro de `app/` | Errores y advertencias del código Dart |

## Integrantes del equipo y roles
| Integrante | Rol | Responsabilidades |
|---|---|---|
| Mario Torres | Jefe de Proyecto y Desarrollador Full-Stack | Arquitectura de la solución, desarrollo frontend (Flutter) y backend (PHP + MySQL), documentación y gestión del proyecto |

## Metodología de trabajo
SCRUM: enfoque ágil iterativo e incremental. El proyecto se basa en un PMV y en Épicas estimadas con Poker Planning. El desarrollo se organiza en Sprints semanales para tener entregas funcionales y revisiones constantes.

## Arquitectura de la solución
El sistema usa una arquitectura cliente-servidor de tres capas:

```
 [ App Flutter ]  --HTTP/JSON (token)-->  [ API REST en PHP ]  --SQL-->  [ MySQL ]
  Android, iOS y web                        Apache / Hostinger           base pontechetado
```

- **Capa cliente:** la app Flutter se encarga de la interfaz, captura los datos del entrenamiento y dibuja el avatar.
- **Capa servidor:** la API REST en PHP centraliza la lógica de negocio: valida las sesiones con tokens, calcula la XP y los niveles, genera las rutinas personalizadas, responde el chatbot, calcula el ranking y gestiona las solicitudes de ayuda.
- **Capa de datos:** MySQL guarda de forma persistente los usuarios, entrenamientos, rutinas, gimnasios y el estado Premium.

Cálculos principales:
- **XP de un día** = 2 XP por serie (máximo 30 series) + 1 XP por cada 250 kg de volumen. Subir del nivel N al N+1 cuesta 100 + 50 × (N − 1) XP.
- **Puntaje del ranking** = suma de la mejor marca estimada (1RM, fórmula de Epley) en press banca, sentadilla y peso muerto. Cuentan las series de 1 a 12 repeticiones.

## Estructura del repositorio

| Carpeta | Contenido |
|---|---|
| `Fase 1/` | Evidencias de la Fase 1 (grupales e individuales) |
| `Fase 2/` | Evidencias de la Fase 2: `Evidencias Proyecto` (Product Vision, Product Backlog, Definition of Done, Documento de Diseño, Plan y Resultados de Pruebas), `Evidencias Grupales` e `Evidencias Individules` |
| `Fase 3/` | Evidencias de la Fase 3: `Evidencias Grupales` (presentación final del proyecto) y `Evidencias Individuales` (diario de reflexión Fase 3) |
| `app/` | Aplicación Flutter (`lib/screens`, `lib/widgets`, `lib/services`, `lib/models.dart`) |
| `backend/` | API REST en PHP (`api/` con los endpoints, `config/` con la conexión y funciones compartidas, `pruebas/`) |
| `base_de_datos/` | `instalacion_completa.sql` (crea todo), `datos_demo.sql` (cuentas de demostración) y `actualizaciones/` (scripts que se usaron durante el desarrollo) |
| `Instalacion_Docker/` | Instalación con un clic: `INSTALAR.bat`, `APAGAR.bat`, `docker-compose.yml` y su guía |
| `Videos/` | Video de demostración de la aplicación |
| `.gitignore` | Evita que se suban a GitHub contraseñas (`db.php`, `.env`) y archivos locales |
