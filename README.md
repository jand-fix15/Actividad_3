# Registro de vehículos

Una sola aplicación Flutter. Todo el programa está en lib/main.dart: entidad Vehiculo inmutable, formulario, listado y eliminación con opción de deshacer. Los datos se mantienen en memoria durante la sesión.

## Ejecutar

```sh
flutter pub get
flutter run
```

## Verificar

```sh
flutter analyze
flutter test
flutter build web
```

## Relación con la actividad

La entidad usa campos final, constructor const y aserciones. La interfaz combina las cadenas Versión A y Versión B con Cascada mediante cascada e interpolación. El archivo .gitignore excluye los cuatro directorios solicitados y otros archivos generados.

El código final no acredita por sí solo las operaciones históricas de Git. Las siguientes fases deben ejecutarse y documentarse en un repositorio nuevo para entregar evidencia real. No se ha creado un repositorio remoto, realizado un push ni abierto un Pull Request. El historial local existente pertenece al proyecto anterior y se conserva para evitar destruirlo.

## Secuencia del reto en un repositorio nuevo

1. Crear el esqueleto con `flutter create --project-name actividad_repositorios .`, configurar el .gitignore y ejecutar `git init -b main`. Hacer el commit inicial solo con el esqueleto.
2. Ejecutar `git switch -c develop` y `git switch -c feature/modelo-datos`. Incorporar la entidad Vehiculo y usar `git commit -am "feat: inyectar entidad inmutable con aserciones"` (usar `git add` primero si el archivo es nuevo).
3. En develop, introducir `Text('Versión A')` en la línea 10 de main.dart, en una posición válida del árbol de widgets, y hacer commit. En feature/modelo-datos, cambiar esa misma línea de su versión base a `Text('Versión B con Cascada')` y hacer commit. Ambas ramas deben partir del mismo ancestro y editar la misma línea para provocar el conflicto.
4. Volver a develop y ejecutar `git merge feature/modelo-datos`. Inspeccionar las marcas de conflicto reales, conservar ambas cadenas mediante un StringBuffer con cascada y un Text con interpolación, quitar las marcas y ejecutar `git add lib/main.dart` y `git commit -m "fix: resolver conflicto de layout con cascada e interpolación"`.
5. Validar con flutter analyze y flutter test. Eliminar la rama integrada con `git branch -d feature/modelo-datos`.
6. Crear un repositorio PRIVADO nuevo en GitHub. Vincular su URL con `git remote add origin URL_DEL_REPOSITORIO_NUEVO`. Ejecutar `git push -u origin main` y `git push -u origin develop`.
7. Abrir un PR de develop hacia main. Describir el conflicto que realmente ocurrió y adjuntar sus evidencias. No usar el remoto EcoMarket del proyecto anterior.

### Texto base del Pull Request

Título: Integrar entidad inmutable y resolver conflicto de layout

Se incorpora la entidad Vehiculo con campos finales, constructor constante y aserciones. Las dos ramas modificaron la misma línea del layout con textos diferentes. La resolución conserva ambos textos mediante operadores de cascada e interpolación y retira los marcadores de conflicto, dejando un único árbol de widgets válido.

Registrar en el PR los comandos de validación ejecutados y sus resultados reales. Adjuntar capturas del conflicto y del historial de ramas de la ejecución individual.

