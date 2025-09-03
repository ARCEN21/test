# Blueprint: Test Hacks App

## Visión General

**test_hacks** es una aplicación mockup desarrollada en Flutter que demuestra cómo crear un sistema de parches o modificaciones para juegos. Se conecta a un motor nativo escrito en C++ a través de FFI (Foreign Function Interface), permitiendo al usuario activar o desactivar "hacks" que alteran valores simulados de un juego en tiempo real.

El objetivo es proporcionar una base extensible y educativa para cualquiera que esté interesado en la modificación de juegos o en la integración de código nativo con Flutter.

---

## Diseño y Estilo

- **Paleta de Colores:** Se utilizará un tema oscuro y moderno, con un color de acento vibrante (púrpura) para los elementos interactivos, creando una estética "gamer".
- **Tipografía:** Se usará `GoogleFonts.oswald` para los títulos y `GoogleFonts.roboto` para el cuerpo del texto, proporcionando un aspecto limpio y legible.
- **Iconografía:** Se emplearán iconos de Material Design para representar cada hack, mejorando la comprensión visual.
- **Componentes:** La interfaz se construirá con tarjetas (`Card`) para cada hack, conteniendo un título, un subtítulo descriptivo, un icono y un interruptor (`Switch`) para activarlo/desactivarlo. Se añadirán efectos de sombra y una textura sutil al fondo para dar una sensación premium.
- **Animaciones:** Se añadirán animaciones sutiles a los cambios de valor para una experiencia de usuario más dinámica.

---

## Estructura y Funcionalidades Implementadas

### v1.0 (Implementación Actual)

- **Proyecto Flutter:**
  - `lib/main.dart`: Entry point de la app, configuración de `ThemeProvider` y `HacksProvider`, y construcción de la UI principal.
  - `lib/hacks_provider.dart`: Gestiona el estado de los hacks, los valores del juego y la comunicación con el motor C++ a través del FFI Bridge.
  - `lib/ffi_bridge.dart`: Define y carga las funciones nativas de C++ para que puedan ser llamadas desde Dart.
- **Motor Nativo (C++):**
  - `android/app/src/main/cpp/native_engine.cpp`: Contiene las variables globales que simulan el estado del juego (vida, monedas, velocidad, etc.) y las funciones para manipularlas.
  - `android/app/src/main/cpp/CMakeLists.txt`: Configura la compilación del código C++ en una librería nativa (`.so`).
- **Configuración de Build:**
  - `android/app/build.gradle.kts`: Modificado para invocar a CMake y empaquetar la librería nativa con la app.
- **Hacks Disponibles:**
  - **God Mode:** Vida infinita.
  - **Infinite Coins:** Monedas fijadas en 999,999.
  - **Max Speed:** Velocidad multiplicada por 5.
  - **Unlimited Energy:** Energía fijada en 100.
  - **Instant XP:** Experiencia aumentada en 10,000.
  - **Unlock All Levels:** Nivel máximo desbloqueado.
  - **No Cooldown:** Tiempo de cooldown de habilidades a 0.
  - **Infinite Diamonds:** Diamantes fijados en 99,999.

---

## Plan de Ejecución (Solicitud Actual)

1.  **Crear `blueprint.md`:** Documentar el proyecto (¡Hecho!).
2.  **Añadir Dependencias:** Instalar `provider`, `google_fonts`, y `ffi`.
3.  **Configurar Build de Android (C++):** Modificar `android/app/build.gradle.kts` para que compile el código nativo usando CMake.
4.  **Crear Código Nativo:** Escribir el `CMakeLists.txt` y el motor en `native_engine.cpp` con las funciones de los hacks.
5.  **Crear el FFI Bridge en Dart:** Implementar `lib/ffi_bridge.dart` para conectar Flutter con la librería C++.
6.  **Implementar la Lógica de Estado:** Desarrollar `lib/hacks_provider.dart` para manejar el estado y las interacciones.
7.  **Construir la Interfaz de Usuario:** Rediseñar `lib/main.dart` para crear la interfaz gráfica moderna y funcional, integrando todos los componentes.
8.  **Formatear y Finalizar:** Ejecutar `dart format .` para limpiar el código.

