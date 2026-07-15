# Plantas App

Aplicación móvil desarrollada en **Flutter** con **SQLite** como base de datos local.

## Propósito

Este proyecto fue creado con el fin de **reforzar conocimientos sobre la integración de bases de datos dentro de Flutter**. No es una aplicación orientada a diseño visual ni presentación, sino una práctica enfocada en comprender cómo funciona el manejo de datos persistentes en un entorno móvil usando SQLite a través del paquete `sqflite`.

## Funcionalidades

- **Crear** registros de especies de plantas.
- **Leer** y mostrar todos los registros almacenados.
- **Eliminar** registros por su identificador.

## Tecnologías utilizadas

- **Flutter** — Framework de desarrollo multiplataforma.
- **Dart** — Lenguaje de programación.
- **SQLite** (vía `sqflite`) — Base de datos relacional embebida.
- **Material Design 3** — Diseño visual de la interfaz.

## Estructura del proyecto

```
lib/
 └── main.dart          ← Código completo: conexión a BD, lógica CRUD e interfaz
test/
 └── widget_test.dart   ← Tests básicos de la interfaz
```

## Ejecución

```bash
flutter pub get
flutter run
```
