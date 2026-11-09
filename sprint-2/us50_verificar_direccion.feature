# language: es
@US-50
Característica: Verificación de la dirección de un sitio con Google Maps
  Como propietario del negocio,
  quiero verificar la dirección de un sitio y ver su ubicación en un mapa antes de guardarlo,
  para asegurar que los técnicos puedan encontrarlo.

  Escenario: Verificación exitosa
    Dado que el propietario escribe la dirección de un sitio ubicado en Lima Metropolitana o el Callao
    Cuando la selecciona de las sugerencias o la envía a verificar con POST a "/api/v1/assets/sites/validate-address"
    Entonces la API responde 200 con la dirección normalizada, el distrito y las coordenadas
    Y muestra un mapa con un marcador
    Y habilita el guardado

  Escenario: Ajuste del marcador
    Dado que la dirección fue verificada
    Cuando el propietario arrastra el marcador a no más de 150 metros de la ubicación verificada
    Entonces se acepta la posición como la entrada exacta del sitio

  Escenario: Marcador demasiado lejos
    Dado que la dirección fue verificada
    Cuando el propietario arrastra el marcador a más de 150 metros de la ubicación verificada
    Entonces el marcador vuelve al punto válido más cercano
    Y el sistema indica el límite

  Escenario: Dirección no verificable
    Dado que la dirección no produce un resultado o es ambigua
    Cuando el propietario la envía a verificar
    Entonces la API responde 422 ADDRESS_NOT_VERIFIED con direcciones candidatas si las hay
    Y el guardado permanece deshabilitado
    Y el propietario puede corregir la dirección

  Escenario: Dirección fuera de cobertura
    Dado que la dirección está fuera de Lima Metropolitana y el Callao
    Cuando el propietario la envía a verificar
    Entonces el sistema indica la zona de cobertura
    Y el guardado permanece deshabilitado

  Escenario: Servicio de mapas no disponible
    Dado que el servicio de mapas no responde
    Cuando el propietario envía la dirección a verificar
    Entonces la API responde 503
    Y el sistema indica que no pudo verificarla y permite reintentar
    Y no se guarda ningún sitio sin verificar

  Escenario: Límite de verificaciones
    Dado que el propietario envió más de 20 verificaciones en un minuto
    Cuando envía otra verificación
    Entonces la API responde 429
    Y no se realiza la consulta al servicio de mapas
