# Documentación de Diseño de Sistemas - Juego 3D de Acción

**Alumno:** Carrillo Olmos Cristopher Imanol Carrillo Olmos 
**Motor:** Godot 4.x
**Lenguaje:** GDScript

## 1. Arquitectura General del Proyecto
El proyecto utiliza un enfoque de **Programación Orientada a Objetos (POO)** basado en la **Herencia** y la **Composición**. Esto permite crear múltiples variantes de enemigos reutilizando el código base, facilitando la escalabilidad y el mantenimiento.

### Estructura de Clases (Sistema de Enemigos)
Se diseñó una jerarquía de nodos para la IA:

1.  **`EnemigoBase` (Clase Padre):**
    * Contiene la lógica compartida por todos: Gravedad, sistema de vida (`vida`), detección de daño (`tomar_daño()`) y sistema de animación básico (`AnimationTree`).
    * Gestiona el rango de visión mediante un `Area3D`.

2.  **`EnemigoPersecucion` (Hereda de Base):**
    * Implementa la Inteligencia Artificial de movimiento usando `NavigationAgent3D`.
    * Utiliza una **Máquina de Estados** simple: `Idle` (Reposo) ↔ `Run` (Persecución) ↔ `Attack` (Ataque).
    * Incluye lógica de `stopping_distance` para detenerse frente al jugador antes de atacar.

3.  **`EnemigoTirador` (Hereda de Base):**
    * Enemigo estático o de movimiento lento que rota hacia el jugador (`look_at`).
    * Instancia escenas de proyectiles (`Projectile.tscn`) en intervalos definidos por un `Timer`.

4.  **`EnemigoTanque` (Hereda de Persecucion):**
    * Variante más grande y lenta con mayor salud.
    * **Mecánica Única:** Sobrescribe la lógica de ataque para aplicar un vector de **Empuje (Knockback)** al jugador al impactar.

5.  **`EnemigoSigiloso` (Hereda de Persecucion):**
    * Permanece invisible y sin colisión hasta que el jugador entra en un radio crítico.
    * Utiliza `set_deferred` para activar sus físicas dinámicamente y evitar errores de superposición.

6.  **`Mina` (Enemigo Estático):**
    * Basado en `Area3D`. Detecta la presencia del jugador y detona tras un temporizador, causando daño en área.

---

## 2. Sistema de Navegación (IA)
Para el movimiento de los enemigos (Pathfinding), se utilizó el servidor de navegación de Godot 4:

* **`NavigationRegion3D`:** Se horneó (baking) una malla de navegación (`NavMesh`) sobre la geometría del nivel, configurada para detectar `StaticColliders` (torres, puentes y suelo).
* **`NavigationAgent3D`:** Cada enemigo calculador posee este nodo, que traza la ruta más corta hacia el objetivo evitando obstáculos.
* **Optimización:** Se ajustaron parámetros como `Path Height Offset` y `Desired Distance` para evitar que los enemigos se atasquen en la geometría irregular o intenten calcular rutas imposibles.

---

## 3. Sistema del Jugador (Player Controller)
El jugador es un `CharacterBody3D` con movimiento físico:

* **Movimiento:** Control vectorial normalizado para movimiento en 8 direcciones.
* **Física:** Aplicación constante de gravedad.
* **Interacción:** Sistema de recepción de daño y empuje. Se implementó una variable de inercia (`knockback`) que decae con el tiempo usando interpolación (`move_toward`), permitiendo que el jugador sea lanzado por enemigos pesados.

---

## 4. Sistema de Interfaz (HUD)
La interfaz de usuario se gestiona mediante nodos `CanvasLayer` para mantenerse fija en pantalla:

* **Barra de Vida:** `TextureProgressBar` vinculado a la variable de salud del jugador.
* **Feedback:** Uso de señales (Signals) para comunicar eventos del juego (daño, muerte) a la interfaz sin crear dependencias rígidas.

---

## 5. Control de Versiones (Git)
Se utilizó Git para el manejo de versiones del código fuente, excluyendo archivos temporales y caché de Godot (`.godot/`) mediante un archivo `.gitignore` configurado específicamente para el motor.

---

## Créditos de Assets
* Modelos 3D: KayKit Adventurers & Dungeon Pack (CC0).
* Animaciones: Mixamo.
