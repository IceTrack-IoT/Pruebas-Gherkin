# language: es
@US-31
Característica: Registro de intervención sin conexión
  Como técnico en campo,
  quiero registrar desde la aplicación móvil la intervención realizada aunque no tenga conectividad,
  para dejar constancia inmediata del mantenimiento ejecutado.

  Escenario: Registro en línea
    Dado que la orden está en estado "IN_PROGRESS" y el técnico concluyó el servicio con conexión
    Cuando completa el diagnóstico y las acciones ejecutadas, opcionalmente los repuestos y la evidencia fotográfica, y pulsa "Finalizar"
    Entonces la API responde 201 al recibir POST en "/api/v1/interventions"
    Y la intervención queda registrada y asociada al equipo y a la orden
    Y la orden pasa a "COMPLETED"
    Y si el modo mantenimiento del equipo seguía activo, se desactiva

  Escenario: Registro diferido sin conexión
    Dado que el técnico no dispone de conexión en la sede
    Cuando completa los mismos campos y pulsa "Finalizar"
    Entonces la aplicación guarda la intervención en una cola local con un identificador único "client_generated_id"
    Y la marca como "Pendiente de sincronizar"
    Y para el sistema la orden permanece en "IN_PROGRESS" hasta la sincronización

  Escenario: Sincronización al recuperar la red
    Dado que existen registros en la cola local
    Cuando la aplicación recupera la conexión
    Entonces envía cada registro en el orden en que fue capturado
    Y la API responde 201 con la intervención registrada una sola vez
    Y la orden pasa a "COMPLETED"
    Y si el modo mantenimiento del equipo seguía activo, se desactiva

  Escenario: Reenvío de un registro ya recibido
    Dado que la intervención con ese "client_generated_id" ya fue recibida
    Cuando la aplicación la envía de nuevo
    Entonces la API responde 200 con el mismo resultado
    Y no se crea ningún duplicado

  Esquema del escenario: Campos obligatorios incompletos
    Dado que el técnico omite el campo "<campo>"
    Cuando pulsa "Finalizar"
    Entonces la aplicación señala los campos faltantes
    Y no registra ni encola la intervención

    Ejemplos:
      | campo                 |
      | diagnóstico           |
      | acciones ejecutadas   |
