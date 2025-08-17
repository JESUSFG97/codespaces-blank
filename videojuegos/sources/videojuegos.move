module videojuegos::videojuegos {
    use sui::vec_map::{Self, VecMap};
    use std::string::{Self,String}; 
    // Estructuras
    public struct Coleccion has key, store {
        id: UID,
        juegos: VecMap<u64, Videojuego>,
    }

    public struct Videojuego has copy, drop, store {
        titulo: String,
        desarrollador: String,
        lanzamiento: u16,
        disponible: bool,
    }

    // Códigos de error
        #[error]
        const ID_YA_EXISTE: u64 = 10;
        #[error]
        const ID_NO_EXISTE: u64 = 11;
        #[error]
        const ERROR_TITULO_VACIO: vector<u8> = b"ERROR: El titulo no puede estar vacío.";
        #[error]
        const ERROR_DESARROLLADOR_VACIO: vector<u8> = b"ERROR: El desarrollador no puede estar vacío.";
        #[error]
        const ERROR_lanzamiento_INVALIDO: vector<u8> = b"ERROR: El lanzamiento debe ser valido.";
    
    
   
    // Crear la colección de videojuegos
    #[allow(lint(self_transfer))]
    public fun crear_coleccion(ctx: &mut TxContext) {
        let juegos = vec_map::empty();
        let coleccion = Coleccion {
            id: object::new(ctx),
            juegos,
        };
        transfer::transfer(coleccion, tx_context::sender(ctx));
    }

    // Agrega un videojuego a la colección
    public fun agregar_juego(
        coleccion: &mut Coleccion,
        identificador: u64,
        titulo: String,
        desarrollador: String,
        lanzamiento: u16,
        disponible: bool) {
        
        // Validaciones
        assert!(!coleccion.juegos.contains(&identificador), ID_YA_EXISTE);
        assert!(string::length(&titulo) > 0, ERROR_TITULO_VACIO);
        assert!(string::length(&desarrollador) > 0, ERROR_DESARROLLADOR_VACIO);
        assert!(lanzamiento > 1950 && lanzamiento <= 2100, ERROR_lanzamiento_INVALIDO);
        
        let juego = Videojuego { titulo, desarrollador, lanzamiento, disponible };
        coleccion.juegos.insert(identificador, juego);
    }



    // Actualizar título
    public fun actualizar_titulo(
        coleccion: &mut Coleccion,
        identificador: u64,
        titulo: String) {
        assert!(coleccion.juegos.contains(&identificador), ID_NO_EXISTE);
        let titulo_actual = &mut coleccion.juegos.get_mut(&identificador).titulo;
        *titulo_actual = titulo;
    }

    // Actualizar desarrollador
    public fun actualizar_desarrollador(
        coleccion: &mut Coleccion,
        identificador: u64,
        desarrollador: String) {
        assert!(coleccion.juegos.contains(&identificador), ID_NO_EXISTE);
        let desarrollador_actual = &mut coleccion.juegos.get_mut(&identificador).desarrollador;
        *desarrollador_actual = desarrollador;
    }

    // Actualizar año
    public fun actualizar_anio(
        coleccion: &mut Coleccion,
        identificador: u64,
        lanzamiento: u16) {
        assert!(coleccion.juegos.contains(&identificador), ID_NO_EXISTE);
        let lanzamiento_actual = &mut coleccion.juegos.get_mut(&identificador).lanzamiento;
        *lanzamiento_actual = lanzamiento;
    }

    //  Actualizar disponibilidad
    public fun actualizar_disponibilidad(
        coleccion: &mut Coleccion,
        identificador: u64,
        disponible: bool) {
        assert!(coleccion.juegos.contains(&identificador), ID_NO_EXISTE);
        let disponibilidad_actual = &mut coleccion.juegos.get_mut(&identificador).disponible;
        *disponibilidad_actual = disponible;
    }

    //  Borrar juego
    public fun borrar_juego(
        coleccion: &mut Coleccion,
        identificador: u64) {
        assert!(coleccion.juegos.contains(&identificador), ID_NO_EXISTE);
        coleccion.juegos.remove(&identificador);
    }

    //  Eliminar colección completa
    public fun eliminar_coleccion(coleccion: Coleccion) {
        let Coleccion { id, juegos: _ } = coleccion;
        id.delete();
        }
}  