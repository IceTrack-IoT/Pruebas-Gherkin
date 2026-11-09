# language: es
@US-37
Característica: Emparejamiento de un dispositivo de monitoreo con un equipo
  Como propietario del negocio,
  quiero enlazar el identificador de un dispositivo físico con un equipo de refrigeración,
  para que sus lecturas queden atribuidas al activo correcto.

  Escenario: Emparejamiento exitoso
    Dado que el propietario tiene el identificador de un dispositivo sin emparejar
    Cuando lo asocia a un equipo de su propiedad con POST a "/api/v1/devices"
    Entonces la API responde 201
    Y el dispositivo pasa a estado "PAIRED"
    Y el sistema emite su credencial de acceso, visible una sola vez
    Y las lecturas siguientes se atribuyen a ese equipo

  Escenario: Dispositivo ya emparejado
    Dado que el dispositivo ya está enlazado a otro equipo
    Cuando se intenta el emparejamiento
    Entonces la API responde 409 CONFLICT con el mensaje "El dispositivo ya está emparejado"
    Y no se revela el equipo ni el propietario de ese enlace

  Esquema del escenario: Equipo ajeno o inexistente
    Dado que el equipo <situacion>
    Cuando se intenta el emparejamiento
    Entonces la API responde 404 NOT_FOUND indicando que el equipo no fue encontrado
    Y no se crea ningún enlace

    Ejemplos:
      | situacion                          |
      | no pertenece al propietario        |
      | no existe                          |
