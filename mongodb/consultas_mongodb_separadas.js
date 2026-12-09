// =====================================================================
// Actividad 2.3 - Consultas MongoDB sobre películas
// Guía de Aprendizaje Nº 2: SQL, NoSQL, Análisis Exploratorio de Datos
//
// Base de datos: lab_Sena_01      Colección: example_004_movies
//
// Cómo leer este archivo:
//   - Cada requerimiento de la guía tiene un número (1 a 30).
//   - Cada instrucción está separada y tiene su propio código: [1.a], [1.b]...
//     Ejecuta UNA a la vez y toma la captura de su resultado.
//   - Las líneas "VERIFICACIÓN" comprueban que una operación de escritura
//     o eliminación quedó bien hecha.
//   - Los números al final de la línea (// 301) son el resultado esperado.
//
// ADVERTENCIA: los requerimientos 26 a 30 MODIFICAN la colección.
// Haz el respaldo [R] antes del 26 y ejecútalos en orden.
// =====================================================================

use("lab_Sena_01")


// ---------------------------------------------------------------------
// REQUERIMIENTO 1 - Películas de 1994
// ---------------------------------------------------------------------

// [1.a] Título y año de las películas de 1994, sin _id
db.example_004_movies.find({ year: 1994 }, { title: 1, year: 1, _id: 0 })

// [1.b] ¿Cuántas son?
db.example_004_movies.countDocuments({ year: 1994 })                 // 301


// ---------------------------------------------------------------------
// REQUERIMIENTO 2 - Películas con Tom Hanks
// ---------------------------------------------------------------------

// [2.a] Películas en las que actúa Tom Hanks
db.example_004_movies.find({ cast: "Tom Hanks" }, { title: 1, year: 1, _id: 0 })

// [2.b] ¿Cuántas son?
db.example_004_movies.countDocuments({ cast: "Tom Hanks" })          // 59


// ---------------------------------------------------------------------
// REQUERIMIENTO 3 - Tom Hanks y Meg Ryan a la vez
// ---------------------------------------------------------------------

// [3.a] Películas en las que actúan los dos
db.example_004_movies.find(
  { cast: { $all: ["Tom Hanks", "Meg Ryan"] } },
  { title: 1, year: 1, _id: 0 }
)                                                                     // 3


// ---------------------------------------------------------------------
// REQUERIMIENTO 4 - Science Fiction desde el año 2000
// ---------------------------------------------------------------------

// [4.a] Películas de Science Fiction estrenadas desde 2000
db.example_004_movies.find(
  { genres: "Science Fiction", year: { $gte: 2000 } },
  { title: 1, year: 1, genres: 1, _id: 0 }
)

// [4.b] ¿Cuántas son?
db.example_004_movies.countDocuments({ genres: "Science Fiction", year: { $gte: 2000 } })   // 405


// ---------------------------------------------------------------------
// REQUERIMIENTO 5 - Science Fiction y Action a la vez
// ---------------------------------------------------------------------

// [5.a] Películas con los dos géneros
db.example_004_movies.find(
  { genres: { $all: ["Science Fiction", "Action"] } },
  { title: 1, year: 1, genres: 1, _id: 0 }
)

// [5.b] ¿Cuántas son?
db.example_004_movies.countDocuments({ genres: { $all: ["Science Fiction", "Action"] } })   // 225


// ---------------------------------------------------------------------
// REQUERIMIENTO 6 - Cantidad de géneros
// ---------------------------------------------------------------------

// [6.a] Películas con exactamente dos géneros
db.example_004_movies.countDocuments({ genres: { $size: 2 } })       // 15552

// [6.b] Películas sin ningún género
db.example_004_movies.countDocuments({ genres: { $size: 0 } })       // 588


// ---------------------------------------------------------------------
// REQUERIMIENTO 7 - Títulos que empiezan por "The "
// ---------------------------------------------------------------------

// [7.a] Películas cuyo título empieza por "The "
db.example_004_movies.find({ title: /^The / }, { title: 1, year: 1, _id: 0 })

// [7.b] ¿Cuántas son?
db.example_004_movies.countDocuments({ title: /^The / })             // 9298


// ---------------------------------------------------------------------
// REQUERIMIENTO 8 - Películas con 20 o más actores
// ---------------------------------------------------------------------

// [8.a] Películas con 20 o más actores en el reparto
db.example_004_movies.find(
  { $expr: { $gte: [{ $size: "$cast" }, 20] } },
  { title: 1, year: 1, _id: 0 }
)

// [8.b] ¿Cuántas son?
db.example_004_movies.countDocuments({ $expr: { $gte: [{ $size: "$cast" }, 20] } })        // 558


// ---------------------------------------------------------------------
// REQUERIMIENTO 9 - Las cinco más recientes desde 2020
// ---------------------------------------------------------------------

// [9.a] Desde 2020, de la más reciente a la más antigua, solo cinco
db.example_004_movies.find({ year: { $gte: 2020 } }, { title: 1, year: 1, _id: 0 })
  .sort({ year: -1, title: 1 })
  .limit(5)


// ---------------------------------------------------------------------
// REQUERIMIENTO 10 - Películas por década
// ---------------------------------------------------------------------

// [10.a] Número de películas por década, en orden cronológico
db.example_004_movies.aggregate([
  { $group: {
      _id: { $subtract: ["$year", { $mod: ["$year", 10] }] },
      total: { $sum: 1 }
  } },
  { $sort: { _id: 1 } }
])


// ---------------------------------------------------------------------
// REQUERIMIENTO 11 - Los diez géneros más frecuentes
// ---------------------------------------------------------------------

// [11.a]
db.example_004_movies.aggregate([
  { $unwind: "$genres" },
  { $group: { _id: "$genres", total: { $sum: 1 } } },
  { $sort: { total: -1 } },
  { $limit: 10 }
])


// ---------------------------------------------------------------------
// REQUERIMIENTO 12 - Los diez actores con más películas
// ---------------------------------------------------------------------

// [12.a]
db.example_004_movies.aggregate([
  { $unwind: "$cast" },
  { $group: { _id: "$cast", peliculas: { $sum: 1 } } },
  { $sort: { peliculas: -1 } },
  { $limit: 10 }
])


// ---------------------------------------------------------------------
// REQUERIMIENTO 13 - Las tres películas con más actores
// ---------------------------------------------------------------------

// [13.a]
db.example_004_movies.aggregate([
  { $project: { _id: 0, title: 1, year: 1, nActores: { $size: "$cast" } } },
  { $sort: { nActores: -1 } },
  { $limit: 3 }
])


// ---------------------------------------------------------------------
// REQUERIMIENTO 14 - Año con más películas
// ---------------------------------------------------------------------

// [14.a]
db.example_004_movies.aggregate([
  { $group: { _id: "$year", total: { $sum: 1 } } },
  { $sort: { total: -1 } },
  { $limit: 1 }
])                                                                    // 1917 (914)


// ---------------------------------------------------------------------
// REQUERIMIENTO 15 - Títulos repetidos
// ---------------------------------------------------------------------

// [15.a] Los cinco títulos más repetidos con sus años
db.example_004_movies.aggregate([
  { $sort: { year: 1 } },
  { $group: { _id: "$title", veces: { $sum: 1 }, anios: { $push: "$year" } } },
  { $match: { veces: { $gt: 1 } } },
  { $sort: { veces: -1 } },
  { $limit: 5 }
])


// ---------------------------------------------------------------------
// REQUERIMIENTO 16 - Promedio de actores por década
// ---------------------------------------------------------------------

// [16.a]
db.example_004_movies.aggregate([
  { $group: {
      _id: { $subtract: ["$year", { $mod: ["$year", 10] }] },
      promedioActores: { $avg: { $size: "$cast" } }
  } },
  { $sort: { _id: 1 } }
])


// ---------------------------------------------------------------------
// REQUERIMIENTO 17 - Género más frecuente de cada década
// ---------------------------------------------------------------------

// [17.a]
db.example_004_movies.aggregate([
  { $unwind: "$genres" },
  { $group: {
      _id: { decada: { $subtract: ["$year", { $mod: ["$year", 10] }] }, genero: "$genres" },
      total: { $sum: 1 }
  } },
  { $sort: { "_id.decada": 1, total: -1 } },
  { $group: { _id: "$_id.decada", genero: { $first: "$_id.genero" }, total: { $first: "$total" } } },
  { $sort: { _id: 1 } }
])


// ---------------------------------------------------------------------
// REQUERIMIENTO 18 - Compañeros de reparto de Tom Hanks
// ---------------------------------------------------------------------

// [18.a] Los más frecuentes, sin incluir a Tom Hanks
db.example_004_movies.aggregate([
  { $match: { cast: "Tom Hanks" } },
  { $unwind: "$cast" },
  { $match: { cast: { $ne: "Tom Hanks" } } },
  { $group: { _id: "$cast", peliculas: { $sum: 1 } } },
  { $sort: { peliculas: -1 } },
  { $limit: 10 }
])


// ---------------------------------------------------------------------
// REQUERIMIENTO 19 - Clasificación por número de actores ($bucket)
// ---------------------------------------------------------------------

// [19.a]
db.example_004_movies.aggregate([
  { $bucket: {
      groupBy: { $size: "$cast" },
      boundaries: [0, 1, 3, 6, 20, 100],
      default: "otros",
      output: { total: { $sum: 1 } }
  } }
])


// ---------------------------------------------------------------------
// REQUERIMIENTO 20 - Primer y último año por género
// ---------------------------------------------------------------------

// [20.a] Solo géneros con más de 500 películas
db.example_004_movies.aggregate([
  { $unwind: "$genres" },
  { $group: {
      _id: "$genres",
      primerAnio: { $min: "$year" },
      ultimoAnio: { $max: "$year" },
      total: { $sum: 1 }
  } },
  { $match: { total: { $gt: 500 } } },
  { $sort: { total: -1 } }
])


// ---------------------------------------------------------------------
// REQUERIMIENTO 21 - $facet
// ---------------------------------------------------------------------

// [21.a] Por década, cinco géneros principales y películas con miniatura
//        (ejecútalo ANTES del requerimiento 29, que elimina las miniaturas)
db.example_004_movies.aggregate([
  { $facet: {
      porDecada: [
        { $group: { _id: { $subtract: ["$year", { $mod: ["$year", 10] }] }, total: { $sum: 1 } } },
        { $sort: { _id: 1 } }
      ],
      topGeneros: [
        { $unwind: "$genres" },
        { $group: { _id: "$genres", total: { $sum: 1 } } },
        { $sort: { total: -1 } },
        { $limit: 5 }
      ],
      conMiniatura: [
        { $match: { thumbnail: { $exists: true } } },
        { $count: "total" }
      ]
  } }
])


// ---------------------------------------------------------------------
// REQUERIMIENTO 22 - Índice de texto y búsqueda de "alien"
// ---------------------------------------------------------------------

// [22.a] Crear el índice de texto sobre title y extract
db.example_004_movies.createIndex({ title: "text", extract: "text" })

// [22.b] Buscar "alien" ordenado por relevancia
db.example_004_movies.find(
  { $text: { $search: "alien" } },
  { score: { $meta: "textScore" }, title: 1, year: 1, _id: 0 }
).sort({ score: { $meta: "textScore" } })


// ---------------------------------------------------------------------
// REQUERIMIENTO 23 - Colección actors
// ---------------------------------------------------------------------

// [23.a] Crear la colección actors (no muestra resultado: es normal por $out)
db.example_004_movies.aggregate([
  { $unwind: "$cast" },
  { $group: {
      _id: "$cast",
      numPeliculas: { $sum: 1 },
      primerAnio: { $min: "$year" },
      ultimoAnio: { $max: "$year" }
  } },
  { $project: { nombre: "$_id", numPeliculas: 1, primerAnio: 1, ultimoAnio: 1 } },
  { $out: "actors" }
])

// [23.b] VERIFICACIÓN: cantidad de actores
db.actors.countDocuments()                                            // 28630

// [23.c] VERIFICACIÓN: ficha de un actor
db.actors.findOne({ nombre: "Keanu Reeves" })


// ---------------------------------------------------------------------
// REQUERIMIENTO 24 - Ficha de Keanu Reeves con $lookup
// ---------------------------------------------------------------------

// [24.a]
db.actors.aggregate([
  { $match: { nombre: "Keanu Reeves" } },
  { $lookup: {
      from: "example_004_movies",
      localField: "nombre",
      foreignField: "cast",
      as: "peliculas"
  } },
  { $project: {
      _id: 0, nombre: 1, numPeliculas: 1, primerAnio: 1, ultimoAnio: 1,
      titulos: "$peliculas.title"
  } }
])


// ---------------------------------------------------------------------
// REQUERIMIENTO 25 - Acumulado por año desde 1990 ($setWindowFields)
// ---------------------------------------------------------------------

// [25.a]
db.example_004_movies.aggregate([
  { $match: { year: { $gte: 1990 } } },
  { $group: { _id: "$year", total: { $sum: 1 } } },
  { $setWindowFields: {
      sortBy: { _id: 1 },
      output: {
        acumulado: { $sum: "$total", window: { documents: ["unbounded", "current"] } }
      }
  } },
  { $sort: { _id: 1 } }
])


// =====================================================================
// RESPALDO - Hacerlo UNA sola vez, justo antes del requerimiento 26
// =====================================================================

// [R.a] Crear la copia de seguridad (no muestra resultado: es normal por $out)
db.example_004_movies.aggregate([{ $out: "example_004_movies_backup" }])

// [R.b] VERIFICACIÓN: la copia debe tener los mismos documentos
db.example_004_movies_backup.countDocuments()                         // 36273

// Para restaurar si algo sale mal (no ejecutar si no es necesario):
// db.example_004_movies.drop()
// db.example_004_movies_backup.aggregate([{ $out: "example_004_movies" }])


// =====================================================================
// OPERACIONES QUE MODIFICAN LA COLECCIÓN (requerimientos 26 a 30)
// =====================================================================

// ---------------------------------------------------------------------
// REQUERIMIENTO 26 - Campo decada  [ESCRITURA]
// ---------------------------------------------------------------------

// [26.a] Añadir decada a cada película con un pipeline de actualización
db.example_004_movies.updateMany(
  {},
  [ { $set: { decada: { $subtract: ["$year", { $mod: ["$year", 10] }] } } } ]
)                                                                     // modifiedCount: 36273

// [26.b] VERIFICACIÓN: una película de 1994 debe mostrar decada: 1990
db.example_004_movies.findOne({ year: 1994 }, { title: 1, year: 1, decada: 1, _id: 0 })

// [26.c] VERIFICACIÓN: todas las películas tienen el campo
db.example_004_movies.countDocuments({ decada: { $exists: true } })   // 36273


// ---------------------------------------------------------------------
// REQUERIMIENTO 27 - sinReparto y nActores  [ESCRITURA]
// ---------------------------------------------------------------------

// [27.a] Películas sin reparto: sinReparto: true
db.example_004_movies.updateMany({ cast: { $size: 0 } }, { $set: { sinReparto: true } })   // modifiedCount: 869

// [27.b] Películas con reparto: nActores con el tamaño del reparto
db.example_004_movies.updateMany(
  { "cast.0": { $exists: true } },
  [ { $set: { nActores: { $size: "$cast" } } } ]
)                                                                     // modifiedCount: 35404

// [27.c] VERIFICACIÓN: películas con sinReparto
db.example_004_movies.countDocuments({ sinReparto: true })            // 869

// [27.d] VERIFICACIÓN: películas con nActores
db.example_004_movies.countDocuments({ nActores: { $exists: true } }) // 35404


// ---------------------------------------------------------------------
// REQUERIMIENTO 28 - Género "Clásico" y quitar "Silent"  [ESCRITURA]
// ---------------------------------------------------------------------

// [28.a] Añadir "Clásico" a las anteriores a 1930, sin duplicarlo ($addToSet)
db.example_004_movies.updateMany({ year: { $lt: 1930 } }, { $addToSet: { genres: "Clásico" } })   // modifiedCount: 9759

// [28.b] Quitar "Silent" de las estrenadas desde 2000 ($pull)
db.example_004_movies.updateMany({ year: { $gte: 2000 } }, { $pull: { genres: "Silent" } })       // matchedCount: 6095, modifiedCount: 2

// [28.c] VERIFICACIÓN: películas con el género "Clásico"
db.example_004_movies.countDocuments({ genres: "Clásico" })           // 9759

// [28.d] VERIFICACIÓN: no debe quedar "Silent" desde 2000
db.example_004_movies.countDocuments({ year: { $gte: 2000 }, genres: "Silent" })   // 0


// ---------------------------------------------------------------------
// REQUERIMIENTO 29 - Eliminar campos de miniatura  [ESCRITURA]
// ---------------------------------------------------------------------

// [29.a] Eliminar thumbnail, thumbnail_width y thumbnail_height
db.example_004_movies.updateMany(
  {},
  { $unset: { thumbnail: "", thumbnail_width: "", thumbnail_height: "" } }
)                                                                     // modifiedCount: 30368

// [29.b] VERIFICACIÓN: ya no debe quedar ninguno de los tres campos
db.example_004_movies.countDocuments({
  $or: [
    { thumbnail: { $exists: true } },
    { thumbnail_width: { $exists: true } },
    { thumbnail_height: { $exists: true } }
  ]
})                                                                    // 0


// ---------------------------------------------------------------------
// REQUERIMIENTO 30 - Eliminar películas sin reparto ni géneros  [ELIMINACIÓN]
// ---------------------------------------------------------------------

// [30.a] Contar cuántas se van a eliminar (antes de borrar)
db.example_004_movies.countDocuments({ cast: { $size: 0 }, genres: { $size: 0 } })   // 49 (después del 28)

// [30.b] Eliminarlas y confirmar cuántas se borraron (deletedCount)
db.example_004_movies.deleteMany({ cast: { $size: 0 }, genres: { $size: 0 } })       // deletedCount: 49

// [30.c] VERIFICACIÓN: ya no debe quedar ninguna
db.example_004_movies.countDocuments({ cast: { $size: 0 }, genres: { $size: 0 } })   // 0

// [30.d] VERIFICACIÓN: total de documentos restantes
db.example_004_movies.countDocuments()                                               // 36224
