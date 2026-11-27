# language: es
@US-55
Característica: Detección de un sensor de temperatura defectuoso
  Como sistema (gateway del local y nube),
  quiero detectar que el sensor DHT11 entrega lecturas inválidas o congeladas y abrir una alerta SENSOR_FAULT,
  para que el propietario no confíe en datos de un sensor averiado ni confunda la falla con un equipo sin conexión.

  Escenario: Lecturas inválidas
    Dado que el sensor DHT11 devuelve errores o valores fuera de su rango físico de 0 a 50 °C o de 20 a 90 % de humedad
    Y el dispositivo envía varias lecturas consecutivas con "sensorValid" en falso
    Cuando el gateway evalúa las lecturas
    Entonces descarta esas lecturas de la evaluación de umbrales
    Y registra la falla del sensor
    Y abre una alerta de tipo "SENSOR_FAULT" con severidad "WARNING"

  Escenario: Lectura congelada
    Dado que el sensor DHT11 informa exactamente la misma temperatura y humedad durante un periodo prolongado
    Y el resto de las lecturas del dispositivo cambia
    Cuando el gateway evalúa las lecturas
    Entonces marca el sensor como sospechoso
    Y abre una alerta "SENSOR_FAULT" indicando el motivo

  Escenario: Diferencia con un equipo sin conexión
    Dado que el dispositivo sigue enviando lecturas pero las de temperatura son inválidas
    Cuando la plataforma evalúa el equipo
    Entonces abre una alerta "SENSOR_FAULT"
    Y no abre una alerta "DEVICE_OFFLINE" porque el dispositivo sí está reportando

  Escenario: Recuperación del sensor
    Dado que existe una alerta "SENSOR_FAULT" activa
    Cuando el sensor vuelve a entregar lecturas válidas durante varias lecturas consecutivas
    Entonces la alerta pasa a "RESOLVED"
    Y la evaluación de umbrales se reanuda

  Escenario: Visibilidad para el propietario
    Dado que existe una alerta "SENSOR_FAULT" activa
    Cuando el propietario consulta el equipo en la aplicación web
    Entonces ve que la temperatura mostrada puede no ser confiable
    Y se le indica que debe revisar o reemplazar el sensor
