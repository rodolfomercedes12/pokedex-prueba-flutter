# Pokedex Flutter App

Una aplicación de Pokedex desarrollada en **Flutter**, utilizando **Clean Architecture** (Domain, Data, Presentation) y **Provider** para la gestión de estado. La app permite listar, buscar y marcar Pokémon como favoritos, así como ver el detalle completo de cada uno, incluyendo sus estadísticas, habilidades y cadena evolutiva.

<p align="center">
  <img src="https://github.com/user-attachments/assets/543046ae-b1fd-4921-ad23-80b964b2ab4e" alt="Home Page" width="250" height="500"/>
  <img src="https://github.com/user-attachments/assets/a9a0936c-7d12-4e1a-99c2-6cce1df78622" alt="Details Page" width="250" height="500"/>
  <img src="https://github.com/user-attachments/assets/34e5576e-f3c4-43e3-8c2d-350b5b357160" alt="Details Page 2" width="250" height="500"/>
  <img src="https://github.com/user-attachments/assets/c7afd367-89f9-4791-a1b9-02bf75a5fb6a" alt="Favorites Page" width="250" height="500"/>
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
  - Ordenar Pokémon por tipo de ataque, ascendente o descendente.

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

---

## Diagrama de Arquitectura (Mermaid)

```mermaid
flowchart TD
    A[Presentation Layer\n(UI + Providers)] -->|Usa| B[Domain Layer\n(Entities + Use Cases)]
    B -->|Define contratos| C[Data Layer\n(Repositories + DataSources)]
    C -->|Remote| D[(PokeAPI REST)]
    C -->|Local| E[(SharedPreferences)]

    classDef presentation fill:#f87171,stroke:#333,stroke-width:2px,color:#fff;
    classDef domain fill:#60a5fa,stroke:#333,stroke-width:2px,color:#fff;
    classDef data fill:#34d399,stroke:#333,stroke-width:2px,color:#fff;
    classDef external fill:#ccc,stroke:#333,stroke-width:1px,color:#000;

    class A presentation
    class B domain
    class C data
    class D,E external
```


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
