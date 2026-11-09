# language: es
@US-47
Característica: Ubicación de la sede y navegación hasta ella
  Como técnico en campo,
  quiero ver en la aplicación móvil un mapa con la ubicación de la sede de una orden asignada y abrir la navegación hasta ella,
  para llegar al equipo sin buscar la dirección manualmente.

  Escenario: Visualización de la sede en el mapa
    Dado que el técnico tiene una orden asignada cuyo sitio cuenta con ubicación geocodificada
    Cuando abre el detalle de la orden en la aplicación móvil y se envía GET a "/api/v1/assets/sites/{id}"
    Entonces la API responde 200 con las coordenadas de la sede
    Y visualiza un mapa con un marcador en la entrada indicada por el propietario
    Y visualiza el nombre de la sede, su dirección y su persona de contacto

  Escenario: Inicio de la navegación
    Dado que el técnico visualiza el mapa de la sede de una orden en estado "ACCEPTED"
    Cuando pulsa "Cómo llegar"
    Entonces la aplicación abre la aplicación de mapas del dispositivo con la sede como destino
    Y la orden permanece sin cambios de estado

  Esquema del escenario: Sede sin ubicación disponible
    Dado que <situacion>
    Cuando abre el detalle de la orden
    Entonces la aplicación muestra la dirección y el contacto en texto
    Y informa que el mapa no está disponible
    Y mantiene operativas todas las demás acciones de la orden

    Ejemplos:
      | situacion                                                                  |
      | el sitio no tiene coordenadas (registrado antes de la verificación obligatoria) |
      | el técnico no tiene conexión para cargar el mapa                           |
