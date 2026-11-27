# language: es
@US-54
Característica: Consulta de las aperturas de puerta junto con la temperatura
  Como propietario del negocio,
  quiero ver en la aplicación web las aperturas de puerta de cada equipo sobre la gráfica de temperatura y como indicador en los reportes,
  para entender si una excursión térmica se debió a una puerta abierta.

  Escenario: Aperturas en el dashboard
    Dado que el propietario consulta el detalle de un equipo en la aplicación web
    Y el equipo tiene aperturas de puerta en el periodo seleccionado
    Cuando la aplicación consulta GET "/api/v1/telemetry/equipment/{equipmentId}" con "from", "to" y "bucket"
    Entonces la API responde 200 con los intervalos y sus "door_open_seconds"
    Y el propietario ve las aperturas marcadas sobre la gráfica de temperatura
    Y cada marca muestra el inicio, la duración y si hubo presencia

  Escenario: Causa probable de una excursión
    Dado que existe una alerta de excursión térmica de un equipo
    Cuando una apertura de puerta coincide con el inicio de la excursión o la precede
    Entonces la alerta muestra que la puerta abierta es la causa probable

  Escenario: Aperturas en los reportes
    Dado que el propietario genera el reporte de excursiones térmicas de un periodo
    Cuando el equipo tuvo aperturas de puerta
    Entonces el reporte incluye el número de aperturas y su duración total
    Y el reporte incluye las excursiones asociadas a una puerta abierta

  Escenario: Equipo sin sensor de luz
    Dado que el dispositivo del equipo no informa el sensor de luz
    Cuando el propietario consulta el equipo
    Entonces la aplicación indica que las aperturas no están disponibles
    Y no muestra cero aperturas
