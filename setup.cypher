// === CREACIÓN DE NODOS ===

// Estudiantes
CREATE (juan:Estudiante {nombre:"Juan Pérez"});
CREATE (ana:Estudiante {nombre:"Ana López"});
CREATE (luis:Estudiante {nombre:"Luis Torres"});

// Profesores
CREATE (carlos:Profesor {nombre:"Carlos García"});
CREATE (mariana:Profesor {nombre:"Mariana Silva"});

// Cursos
CREATE (bd2:Curso {nombre:"Bases de Datos II"});
CREATE (poo:Curso {nombre:"POO"});

// Grupos
CREATE (grupoBD:GrupoDeEstudio {nombre:"Grupo BD"});
CREATE (grupoPOO:GrupoDeEstudio {nombre:"Grupo POO"});


// === RELACIONES ===

// SIGUE
MATCH (juan:Estudiante {nombre:"Juan Pérez"}), (ana:Estudiante {nombre:"Ana López"})
CREATE (juan)-[:SIGUE]->(ana);

MATCH (ana:Estudiante {nombre:"Ana López"}), (luis:Estudiante {nombre:"Luis Torres"})
CREATE (ana)-[:SIGUE]->(luis);

// PERTENECE_A
MATCH (juan),(grupoBD) WHERE juan.nombre="Juan Pérez" AND grupoBD.nombre="Grupo BD"
CREATE (juan)-[:PERTENECE_A]->(grupoBD);

MATCH (ana),(grupoBD) WHERE ana.nombre="Ana López" AND grupoBD.nombre="Grupo BD"
CREATE (ana)-[:PERTENECE_A]->(grupoBD);

MATCH (luis),(grupoPOO) WHERE luis.nombre="Luis Torres" AND grupoPOO.nombre="Grupo POO"
CREATE (luis)-[:PERTENECE_A]->(grupoPOO);

// ASOCIADO_A
MATCH (grupoBD),(bd2) WHERE grupoBD.nombre="Grupo BD" AND bd2.nombre="Bases de Datos II"
CREATE (grupoBD)-[:ASOCIADO_A]->(bd2);

MATCH (grupoPOO),(poo) WHERE grupoPOO.nombre="Grupo POO" AND poo.nombre="POO"
CREATE (grupoPOO)-[:ASOCIADO_A]->(poo);

// RECOMIENDA
MATCH (juan),(carlos) WHERE juan.nombre="Juan Pérez" AND carlos.nombre="Carlos García"
CREATE (juan)-[:RECOMIENDA]->(carlos);

MATCH (ana),(carlos) WHERE ana.nombre="Ana López" AND carlos.nombre="Carlos García"
CREATE (ana)-[:RECOMIENDA]->(carlos);


// === CONSULTAS ===

// 1. Compañeros de grupo de Juan Pérez
MATCH (juan:Estudiante {nombre:"Juan Pérez"})-[:PERTENECE_A]->(g)<-[:PERTENECE_A]-(comp)
RETURN comp.nombre;

// 2. Contar cuántos recomiendan a Carlos García
MATCH (:Estudiante)-[:RECOMIENDA]->(p:Profesor {nombre:"Carlos García"})
RETURN COUNT(*) AS cantidad;

// 3. Obtener grupos asociados a Bases de Datos II
MATCH (g:GrupoDeEstudio)-[:ASOCIADO_A]->(c:Curso {nombre:"Bases de Datos II"})
RETURN g.nombre;
