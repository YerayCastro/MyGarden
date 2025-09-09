

# 🥕 myGarden  

**myGarden** es una aplicación desarrollada en **SwiftUI** que permite gestionar un huerto de manera sencilla e intuitiva. La aplicación ofrece funcionalidades completas para organizar vegetales, controlar plagas y llevar un registro personalizado del crecimiento y cuidado del jardín.

---

## 📸 Preview

<p align="center">
  <img src="Assets/Menu_Vegetables.png" alt="Menu" width="300" style="margin-right: 20px;"/>
  <img src="Assets/Detalle_Vegetables.png" alt="Detalle" width="300"/>
    <img src="Assets/Menu_Pests.png" alt="Menu" width="300" style="margin-right: 20px;"/>
      <img src="Assets/Detalle_Pests.png" alt="Detalle" width="300"/>
</p>

---

## 📱 Características principales

- **Gestión de vegetales**
  - Vista principal en formato **Grid** con todos los vegetales disponibles.
  - **Pantalla de detalle del vegetal** con la siguiente información:
    - Imagen representativa del vegetal.
    - Descripción general.
    - Sección **Detalles de Cultivo** con los campos:
      - `Seed Depth`: profundidad de siembra.
      - `Germination Temp`: temperatura óptima para germinación.
      - `Days to Germination`: días estimados para germinación.
      - `Light Requirement`: necesidades de luz.
      - `Watering`: frecuencia de riego.
      - `Companions`: cultivos compatibles.
      - `Bad Companions`: cultivos incompatibles.
      - `Health Benefits`: beneficios para la salud.
      - `Pests`: plagas comunes que pueden afectar al vegetal.
    - Sección **Growing Tips**: consejos para el crecimiento.
    - Sección **Harvest Tips**: consejos para la cosecha.
    - Botón para añadir el vegetal a **My Garden**, mediante un **sheet** con opciones **Seed** o **Seeding**.

- **Sección My Garden**
  - Listado con los vegetales que has añadido a tu huerto.
  - Al seleccionar un vegetal, accedes a la pantalla **Notes**, donde puedes:
    - Añadir notas personalizadas.
    - Incluir un título, descripción y una imagen asociada a la nota.

- **Gestión de plagas (Pests)**
  - Pestaña específica con un **Grid** de plagas.
  - Al seleccionar una plaga, se muestra una pantalla de detalle que incluye:
    - Imagen de la plaga.
    - Sección **Description**: descripción general de la plaga.
    - Sección **Symptoms**: síntomas que causa en las plantas.
    - Sección **Treatment**: métodos para su control o eliminación.

---

## 🛠 Tecnologías utilizadas

- **SwiftUI**: Para la creación de la interfaz moderna, adaptativa y reactiva.
- **SwiftData**: Persistencia de datos local de forma nativa y eficiente.
- **Sheets y NavigationStack**: Para flujos de navegación y presentación de vistas modales.
- **Property Wrappers de SwiftUI**: Uso de `@State`, `@Binding` y `@Observable` para la gestión del estado.
- **Grid Layouts y LazyVGrid**: Para mostrar vegetales y plagas en formato de cuadrícula.

---

## 🖼 Flujo de navegación

1. **Pestaña Vegetales**
   - Vista principal con un grid de vegetales.
   - Selección → Pantalla de detalle con datos completos.
   - Botón para añadir a **My Garden** mediante un **sheet**.

2. **Pestaña My Garden**
   - Listado de vegetales agregados.
   - Selección → Pantalla **Notes** para añadir notas con título, descripción e imagen.

3. **Pestaña Pests**
   - Vista con grid de plagas.
   - Selección → Pantalla de detalle con descripción, síntomas y tratamiento.

---

## 📱 Requisitos

- **iOS 17.0 o superior**
- **Xcode 15 o superior**
- **Simulador o dispositivo compatible con SwiftUI**
