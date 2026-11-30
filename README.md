# PonteChetado

## Nombre del proyecto
PonteChetado

## Descripción
PonteChetado es una aplicación móvil enfocada en la gestión y gamificación del entrenamiento físico.

**Qué hace:** permite a los usuarios registrar sus entrenamientos diarios, llevando un control de series, repeticiones y pesos. Cuenta con un sistema de validación que, al comprobar el pago de la membresía del gimnasio, desbloquea una versión Premium. Esta versión ofrece rutinas personalizadas, un *Scoreboard* (Top 10) del gimnasio, un chatbot que te guía con tus ejercicios, un avatar dinámico que evoluciona según el volumen de entrenamiento y un botón para pedir la ayuda de un entrenador.

**A quién va dirigido:** está diseñado para usuarios de gimnasios que desean entrenar con las mejores rutinas sin necesidad de tener conocimientos previos sobre *fitness*, así como para los propios recintos deportivos.

**Qué problema resuelve:** soluciona la falta de retención al otorgar una imagen más premium al gimnasio y mejora la fidelización de los clientes. Adicionalmente, alivia la carga de trabajo de los entrenadores gracias al asistente chatbot y al botón de notificaciones para solicitar ayuda presencial.

## Tecnologías utilizadas
- **Lenguajes:** Dart (app) y PHP (backend).
- **Frameworks:** Flutter para la app móvil (Android, iOS y web).
- **Base de datos:** MySQL.
- **Cloud:** Hostinger, donde está publicada la aplicación: https://stormy-mediumturquoise-pelican-37.hostingersite.com
- **Herramientas:** XAMPP y Docker para levantar el proyecto en local, MySQL Workbench y GitHub.

## Instrucciones para ejecutar el proyecto localmente

**Opción 1: Docker (con un clic)**
1. Clonar el repositorio en tu máquina local.
2. Instalar Docker Desktop (es lo único que hay que instalar; Flutter, PHP y MySQL vienen incluidos):
   - Descargarlo desde la página oficial: https://www.docker.com/products/docker-desktop/ (botón **Download for Windows**).
   - Ejecutar el instalador dejando marcada la opción **Use WSL 2** y reiniciar el PC si lo pide.
   - Abrir Docker Desktop y esperar a que diga **Engine running**. Si aparece un aviso de WSL, ejecutar `wsl --update` en una terminal como administrador.
3. Con Docker Desktop abierto, hacer doble clic en `maquinasVirtuales/INSTALAR.bat`. La app se abre en http://localhost:8081 (la primera vez necesita internet y tarda varios minutos, porque descarga y prepara todo).

**Opción 2: XAMPP**
1. Clonar el repositorio en tu máquina local.
2. Configurar la base de datos: en MySQL Workbench ejecutar `src/base_de_datos/instalacion_completa.sql` y después `src/base_de_datos/datos_demo.sql`.
3. Backend (PHP): copiar la carpeta `src/backend` dentro de `C:\xampp\htdocs` con el nombre `PonteChetado`, copiar `config/db.example.php` como `config/db.php` con la contraseña de MySQL y encender Apache.
4. Frontend (Flutter): en la carpeta `src/app` descargar las dependencias con `flutter pub get` y correr la aplicación con `flutter run`, en un emulador, dispositivo físico o Chrome.

**Cuentas de prueba** (contraseña `Chetado2026`): superadmin.demo@pontechetado.test, admin.demo@pontechetado.test, entrenador.demo@pontechetado.test, usuario.demo@pontechetado.test (Premium) y gratis.demo@pontechetado.test.

## Integrantes del equipo con sus roles
Mario Torres - Desarrollador Full-Stack / Jefe de Proyecto. Responsable de la arquitectura de la solución, desarrollo de software frontend/backend y gestión del proyecto.

## Metodología de trabajo del equipo
SCRUM: se trabaja mediante un enfoque ágil iterativo e incremental. El proyecto se basa en la definición de un PMV y la estructuración de Épicas estimadas con Poker Planning. El desarrollo está organizado en Sprints semanales para garantizar entregas funcionales y revisiones constantes.

## Arquitectura de la solución
El sistema opera bajo una arquitectura Cliente-Servidor (Full-Stack).

```
 [ App Flutter ]  --HTTP/JSON-->  [ API REST en PHP ]  --SQL-->  [ MySQL ]
```

- **Capa Cliente (Frontend):** desarrollada en Flutter, se encarga de la interfaz gráfica (UX/UI), captura de datos de entrenamiento y renderizado del avatar gamificado.
- **Capa Servidor (Backend):** desarrollada en PHP, actúa como una API REST que centraliza la lógica de negocio, realiza los cálculos de experiencia y gestiona el ranking del scoreboard.
- **Capa de Datos:** base de datos relacional MySQL para la persistencia segura del historial de los usuarios y la validación de sus estados Premium.
