🎮 Módulo videojuegos
Este módulo implementa la gestión de una colección de videojuegos sobre la blockchain de Sui utilizando el lenguaje Move.

Permite:
✔️ Crear colecciones personales de videojuegos.
✔️ Agregar, actualizar y eliminar videojuegos.
✔️ Eliminar colecciones completas.
✔️ Manejar errores comunes mediante validaciones.

📂 Estructuras
struct Coleccion
public struct Coleccion has key, store {
    id: UID,
    juegos: VecMap<u64, Videojuego>,
}
id: Identificador único en la blockchain.
juegos: Mapa (VecMap) de videojuegos indexados por un u64.
struct Videojuego
public struct Videojuego has copy, drop, store {
    titulo: String,
    desarrollador: String,
    lanzamiento: u16,
    disponible: bool,
}
titulo: Nombre del videojuego.
desarrollador: Estudio o persona que lo desarrolló.
lanzamiento: Año de lanzamiento (1950–2100).
disponible: Estado (true o false).
⚠️ Códigos de error
ID_YA_EXISTE (10): El identificador ya existe en la colección.
ID_NO_EXISTE (11): El videojuego solicitado no existe.
ERROR_TITULO_VACIO: El título no puede estar vacío.
ERROR_DESARROLLADOR_VACIO: El desarrollador no puede estar vacío.
ERROR_ANIO_INVALIDO: El año de lanzamiento no es válido.
⚙️ Funciones principales
📌 Crear colección
public fun crear_coleccion(ctx: &mut TxContext)
Crea una nueva colección vacía y la asigna al creador.

📌 Agregar videojuego
public fun agregar_juego(
    coleccion: &mut Coleccion,
    identificador: u64,
    titulo: String,
    desarrollador: String,
    lanzamiento: u16,
    disponible: bool
)
Agrega un videojuego validando: ✔️ ID único ✔️ Título no vacío ✔️ Desarrollador no vacío ✔️ Año válido (1950–2100)

📌 Actualizar datos
Título
public fun actualizar_titulo(coleccion: &mut Coleccion, identificador: u64, titulo: String)
Desarrollador
public fun actualizar_desarrollador(coleccion: &mut Coleccion, identificador: u64, desarrollador: String)
Año de lanzamiento
public fun actualizar_anio(coleccion: &mut Coleccion, identificador: u64, lanzamiento: u16)
Disponibilidad
public fun actualizar_disponibilidad(coleccion: &mut Coleccion, identificador: u64, disponible: bool)
📌 Eliminar videojuego
public fun borrar_juego(coleccion: &mut Coleccion, identificador: u64)
Elimina un videojuego específico.

📌 Eliminar colección
public fun eliminar_coleccion(coleccion: Coleccion)
Elimina toda la colección de la blockchain.

🚀 Ejemplo de uso en Move
// Crear colección
let ctx = &mut ctx;
videojuegos::videojuegos::crear_coleccion(ctx);

// Agregar un videojuego
videojuegos::videojuegos::agregar_juego(
    &mut coleccion,
    1,
    string::utf8(b"Zelda: Breath of the Wild"),
    string::utf8(b"Nintendo"),
    2017,
    true
);
🛠️ Despliegue en Sui
Compilar el paquete
sui move build
Publicar el módulo en la red
sui client publish --gas-budget 100000000
Ejecutar funciones (ejemplo: crear colección)
sui client call \
  --package <PAQUETE_ID> \
  --module videojuegos \
  --function crear_coleccion \
  --args
⚡ Reemplaza <PAQUETE_ID> con el ID generado tras publicar el contrato.

✅ Resumen
Con este módulo puedes:

Crear colecciones personales de videojuegos.
Registrar y administrar juegos con sus datos.
Actualizar o eliminar entradas de forma segura.
Eliminar colecciones completas cuando ya no sean necesarias.
