# Pokedex Flutter App

Una aplicación de Pokedex desarrollada en **Flutter**, utilizando **Clean Architecture** (Domain, Data, Presentation) y **Provider** para la gestión de estado. La app permite listar, buscar y marcar Pokémon como favoritos, así como ver el detalle completo de cada uno, incluyendo sus estadísticas, habilidades y cadena evolutiva.

## Capturas Android

<p align="center">
  <img src="https://github.com/user-attachments/assets/7fb57d1f-c7f5-4202-95f0-fd775f3d4ceb" alt="Home Page" width="250" height="500"/>
  <img src="https://github.com/user-attachments/assets/a9a0936c-7d12-4e1a-99c2-6cce1df78622" alt="Details Page" width="250" height="500"/>
  <img src="https://github.com/user-attachments/assets/34e5576e-f3c4-43e3-8c2d-350b5b357160" alt="Details Page 2" width="250" height="500"/>
  <img src="https://github.com/user-attachments/assets/cff4570b-3781-46c3-b434-ce5106276070" alt="Filter By Name" width="250" height="500"/>
  <img src="https://github.com/user-attachments/assets/b9a845bc-5f60-4522-b559-2bb5c7cb49ac" alt="Filter By Attack" width="250" height="500"/>
  <img src="https://github.com/user-attachments/assets/1376e300-b834-4814-9879-f54a92d0891c" alt="Favorites Page" width="250" height="500"/>
</p>


## Capturas IOS

<p align="center">
  <img src="https://github.com/user-attachments/assets/c183713c-8948-403a-9dbf-e59de47e63bb" alt="Home Page" width="250" height="500"/>
  <img src="https://github.com/user-attachments/assets/38f94056-25c7-41eb-8e86-3f247b291760" alt="Details Page" width="250" height="500"/>
  <img src="https://github.com/user-attachments/assets/2de4919d-2193-400b-9805-c0a45120820e" alt="Details Page 2" width="250" height="500"/>
</p>



---

## Características principales

- **Listado de Pokémon**
  - Grid con imagen oficial, nombre, número, ataque y tipo.
  - Paginación / Infinite scroll (primeros 100 Pokémon).
  - Botón para marcar Pokémon como favorito.

- **Filtrado**
  - Buscar Pokémon por nombre en tiempo real.

- **Ordenamiento**
  - Ordenar Pokémon por número de ataque, ascendente o descendente.

- **Favoritos**
  - Guardar favoritos de manera persistente usando `SharedPreferences`.
  - Vista dedicada para Pokémon favoritos.

- **Detalle de Pokémon**
  - Imagen oficial en un contenedor con color según el tipo.
  - Información de altura, peso, tipos y habilidades.
  - Visualización de estadísticas base con barras de progreso.
  - Cadena evolutiva.
  - Botón “Favorito” persistente.

---

## Arquitectura de la aplicación

La aplicación sigue **Clean Architecture** para mantener la **separación de responsabilidades y escalabilidad**:

- **Domain**: Contiene las entidades y los casos de uso (`usecases`). Es la capa más abstracta y **no depende de Flutter ni de ninguna librería externa**, lo que facilita la reutilización de lógica.

- **Data**: Incluye los **DataSources** (remoto y local) y los **Repositories**, responsables de obtener y persistir datos. Esta capa implementa la lógica de cómo obtener los datos, mientras que el dominio solo define qué se necesita.

- **Presentation**: Contiene páginas, widgets y **Providers**. Aquí se maneja la UI y el estado de manera reactiva. Usar **Provider** permite:
  - Mantener la UI desacoplada de la lógica de negocio.
  - Notificar cambios de estado automáticamente a los widgets que dependen de los datos.
  - Facilitar la lectura y mantenibilidad del código.
  
**Beneficios de porqué usé Clean Architecture y Provider**:  
- Código más limpio, modular y fácil de mantener.  
- Facilita pruebas unitarias y de widgets.  
- Permite cambiar la implementación de datos sin afectar la UI.  
- Provider es ligero, sencillo de usar y muy integrado con Flutter.

<img src="https://github.com/user-attachments/assets/9d4e45c7-6eb7-4f98-928d-f8080d501837" alt="Favorites Page" width="250" height="500"/>


---


## Instalación y ejecución

# Clonar el repositorio
git clone https://github.com/rodolfomercedes12/pokedex-prueba-flutter

# Moverse al directorio del proyecto
cd pokedex-prueba-flutter

# Instalar dependencias (Ejecutar en la terminal)
flutter pub get

# Seleccionar un dispositivo físico o simulador

# Ejecutar la aplicación en modo debug (Ejecutar en la terminal)
flutter run

# Ejecutar los tests (Ejecutar en la terminal)
flutter test

# Construir APK de release para Android (Ejecutar en la terminal)
flutter build apk --release

# O construir App Bundle (Ejecutar en la terminal)
flutter build appbundle --release

# Construir IPA para iOS (requiere macOS y Xcode)
flutter build ios --release
