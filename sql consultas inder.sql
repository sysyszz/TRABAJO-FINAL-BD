#1
SELECT COUNT(*) AS Total_Usuarios
FROM USUARIO;
#2
SELECT COMUNA, COUNT(*) AS Cantidad_Barrios
FROM COMUNA_BARRIO
GROUP BY COMUNA;
#3
SELECT 
    nombre AS "Título del Juego",
    estudio_dev AS "Empresa Desarrolladora"
FROM JUEGO;
#4
SELECT 
    CONCAT(u.primer_nombre, ' ', u.primer_apellido) AS Nombre_Completo,
    b.barrio AS Barrio
FROM USUARIO u, COMUNA_BARRIO b
WHERE u.COMUNA_BARRIO_id = b.id;
#5
SELECT 
    PLATAFORMA_id,
    COUNT(*) AS Total_Juegos
FROM JUEGO
GROUP BY PLATAFORMA_id;
#6
SELECT 
    nombre AS Squad,
    horas AS "Tiempo Jugado"
FROM EQUIPO_JUEGO;
#7
SELECT 
    e.nombre AS Equipo,
    j.nombre AS Juego
FROM EQUIPO_JUEGO e, JUEGO j
WHERE e.JUEGO_id = j.id;
#8
SELECT 
    tipo AS Tipo_Juego,
    AVG(existencias_inventario) AS Promedio_Existencias
FROM JUEGO
GROUP BY tipo;
#8 pero con count
SELECT 
    tipo AS Tipo_Juego,
    COUNT(*) AS Numero_Juegos
FROM JUEGO
GROUP BY tipo;
#9
SELECT 
    l.nombre AS Logro,
    l.puntos_req AS Puntos_Requeridos,
    j.nombre AS Juego
FROM LOGRO_TROFEO l, JUEGO j
WHERE l.JUEGO_id = j.id;
#10
SELECT 
    s.fecha_agenda AS Fecha,
    u.primer_nombre AS Arbitro
FROM SESION_ENTRENAMIENTO s, USUARIO u
WHERE s.arbitro = u.id;



