# language: es
@US-56
Característica: Calibración del sensor de temperatura de un equipo
  Como propietario del negocio,
  quiero ajustar desde la aplicación web un desfase de calibración para el sensor de temperatura de un equipo,
  para compensar la imprecisión de ±2 °C del DHT11 cuando se compara con un termómetro de referencia.

  Escenario: Definir el desfase
    Dado que el propietario conoce la diferencia entre el sensor y un termómetro de referencia
    Cuando ingresa un desfase de calibración entre −5 °C y +5 °C para el equipo
    Entonces el sistema lo guarda y lo aplica a las nuevas lecturas
    Y el dashboard muestra la temperatura calibrada

  Escenario: Desfase fuera de rango
    Dado que el propietario ingresa un desfase menor a −5 °C o mayor a +5 °C
    Cuando intenta guardarlo
    Entonces el sistema lo rechaza
    Y indica el rango permitido

  Escenario: Conservación de la lectura original
    Dado que se aplica un desfase de calibración
    Cuando el gateway sincroniza un lote con POST a "/api/v1/telemetry"
    Entonces la plataforma guarda "raw_min_temperature", "raw_max_temperature" y "raw_avg_temperature" junto con los valores calibrados
    Y se puede auditar o revertir el ajuste

  Escenario: Lote con diferencia de calibración inválida
    Dado que un lote trae un valor calibrado que difiere en más de 5 °C de su valor crudo
    Cuando el gateway lo envía con POST a "/api/v1/telemetry"
    Entonces la API responde 400
    Y el lote no se registra

  Escenario: Aplicación en el borde
    Dado que el desfase fue modificado
    Cuando el gateway del local actualiza su configuración
    Entonces evalúa los umbrales con la temperatura calibrada
    Y el propietario ve cuándo el ajuste quedó aplicado en el borde mediante "applied_config_version"
