# language: es
@US-36
Característica: Configuración del umbral de temperatura de un equipo
  Como propietario del negocio,
  quiero definir la temperatura mínima y máxima aceptable de cada equipo,
  para que el sistema sepa cuándo su contenido está en riesgo.

  Antecedentes:
    Dado que el propietario accede al detalle de un equipo en la aplicación web

  Escenario: Definición del umbral
    Cuando define una temperatura mínima y una máxima en grados Celsius dentro de 0 °C a 30 °C, con mínima menor que máxima
    Entonces la API responde 200 al recibir PUT en "/api/v1/assets/equipments/{id}/threshold"
    Y el umbral queda guardado
    Y se aplica de inmediato en la nube y en el borde en su siguiente sincronización, como máximo en 2 minutos

  Esquema del escenario: Rango incoherente
    Dado que el propietario ingresa una mínima de <minima> y una máxima de <maxima>
    Cuando intenta guardar
    Entonces la API responde 400 VALIDATION_ERROR
    Y el sistema indica "la mínima debe ser menor que la máxima"
    Y se conserva el umbral anterior

    Ejemplos:
      | minima | maxima |
      | 8      | 2      |
      | 5      | 5      |

  Esquema del escenario: Valor fuera de los límites
    Dado que el propietario ingresa una temperatura de <valor> °C
    Cuando intenta guardar
    Entonces la API responde 400 VALIDATION_ERROR
    Y el sistema indica el campo y el rango permitido de 0 °C a 30 °C
    Y se conserva el umbral anterior

    Ejemplos:
      | valor |
      | -1    |
      | 31    |

  Escenario: Confirmación de aplicación en el borde
    Dado que el propietario guardó un nuevo umbral
    Cuando el borde lo aplica
    Entonces la aplicación web cambia el estado del umbral de "Pendiente de aplicar en el borde" a "Aplicado"

  Escenario: Borde sin conexión
    Dado que el borde no tiene salida a internet cuando el propietario guarda el umbral
    Cuando el umbral se guarda
    Entonces el umbral figura como "Pendiente de aplicar en el borde"
    Y el borde protege el equipo con el último umbral conocido
    Y el nuevo umbral se aplica al recuperar la conexión

  Esquema del escenario: Cambio durante una excursión o un mantenimiento
    Dado que el equipo <situacion>
    Cuando el propietario guarda un nuevo umbral
    Entonces <resultado>

    Ejemplos:
      | situacion                        | resultado                                               |
      | tiene una excursión abierta      | la excursión se reevalúa con el nuevo rango             |
      | está en modo mantenimiento       | el umbral se guarda y rige cuando el mantenimiento termine |
