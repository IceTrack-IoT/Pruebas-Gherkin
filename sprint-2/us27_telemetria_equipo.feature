# language: es
@US-27
Característica: Visualización de la telemetría histórica y actual de un equipo
  Como propietario o técnico,
  quiero visualizar la evolución de temperatura de un equipo combinando historial y lecturas recientes,
  para entender su comportamiento y no solo su estado momentáneo.

  Escenario: Línea de tiempo continua
    Dado que el usuario selecciona un equipo monitoreado en su aplicación
    Cuando accede al módulo de gráficos de rendimiento y se envía GET a "/api/v1/telemetry/equipment/{id}" con el rango "from" y "to"
    Entonces la API responde 200 con las lecturas del rango
    Y el sistema muestra una línea de tiempo que combina los datos históricos con las últimas lecturas recibidas
    Y marca visualmente los periodos de excursión y las ventanas de modo mantenimiento

  Escenario: Lecturas nuevas en tiempo real
    Dado que el usuario tiene abierto el gráfico de un equipo
    Cuando obtiene un ticket con POST a "/api/v1/telemetry/stream-ticket" y abre "/api/v1/telemetry/stream"
    Entonces recibe cada nueva lectura del equipo sin recargar la página

  Escenario: Equipo sin telemetría
    Dado que un equipo no tiene dispositivo emparejado o nunca reportó
    Cuando se consulta su gráfico
    Entonces la API responde 200 con una lista vacía
    Y el sistema muestra un estado vacío explicando que el equipo aún no envía telemetría
