# language: es
@US-52
Característica: Detección de la puerta abierta con el sensor de luz
  Como sistema (gateway del local y nube),
  quiero detectar con el sensor de luz del dispositivo IoT que la puerta de un equipo permanece abierta y abrir una alerta DOOR_OPEN,
  para que el propietario evite pérdidas de frío por una puerta olvidada abierta.

  Escenario: Puerta abierta detectada
    Dado que el interior del equipo está oscuro con la puerta cerrada
    Y el nivel de luz "lightLevel" supera el umbral de apertura de forma sostenida durante unos segundos
    Cuando el gateway evalúa las lecturas recibidas en "/edge/api/v1/readings"
    Entonces registra el inicio de la apertura de la puerta
    Y cuando la puerta vuelve a oscurecerse registra su cierre y su duración

  Escenario: Alerta por puerta abierta demasiado tiempo
    Dado que la puerta de un equipo permanece abierta más tiempo que el límite configurado
    Cuando la plataforma procesa el evento de apertura recibido del gateway
    Entonces abre una alerta de tipo "DOOR_OPEN" con severidad "WARNING"
    Y la alerta incluye el equipo, el inicio de la apertura y si hubo presencia detectada
    Y el propietario la recibe en la aplicación web y en el centro de notificaciones

  Escenario: Una sola alerta activa por equipo
    Dado que existe una alerta "DOOR_OPEN" activa para un equipo
    Cuando la puerta del mismo equipo sigue abierta
    Entonces no se abre una segunda alerta "DOOR_OPEN"

  Escenario: Cierre de la alerta
    Dado que existe una alerta "DOOR_OPEN" activa
    Cuando el sensor indica que la puerta se cerró
    Entonces la alerta pasa a "RESOLVED"
    Y se registra la duración total de la apertura

  Escenario: Equipo en mantenimiento
    Dado que el equipo tiene una ventana de mantenimiento activa
    Cuando la puerta supera el límite de tiempo abierta
    Entonces no se abre la alerta "DOOR_OPEN"
    Y la apertura queda registrada como ocurrida durante el mantenimiento

  Escenario: Operación sin conexión
    Dado que el gateway del local no tiene conexión a internet
    Cuando la puerta supera el límite de tiempo abierta
    Entonces el gateway la detecta con su configuración local
    Y la conserva en su cola de sincronización
    Y la envía a la nube al recuperar la conexión sin duplicarla
