# language: es
@US-35
Característica: Configuración de las tarjetas del dashboard
  Como propietario del negocio,
  quiero elegir qué tarjetas se muestran en mi dashboard y en qué orden,
  para priorizar la información que más uso en mi operación.

  Antecedentes:
    Dado que el propietario accede a la configuración del dashboard de la aplicación web

  Esquema del escenario: Agregar y ordenar tarjetas
    Cuando agrega una tarjeta de tipo "<tipo>" y define su posición
    Entonces la API responde 200 al recibir PUT en "/api/v1/profiles/dashboard-configs/user/{userId}/layout"
    Y el dashboard se reordena
    Y la configuración persiste para ese usuario

    Ejemplos:
      | tipo                |
      | MONITORED_EQUIPMENT |
      | OPEN_ALERTS         |
      | ACTIVE_ORDERS       |
      | EQUIPMENT_STATUS    |

  Escenario: Ocultar una tarjeta
    Dado que una tarjeta está visible en el dashboard
    Cuando el propietario cambia su visibilidad a oculta mediante PATCH a ".../cards/{cardId}/visibility"
    Entonces la API responde 200
    Y la tarjeta deja de mostrarse sin eliminarse de la configuración
    Y puede reactivarse después

  Escenario: Restablecer la configuración
    Dado que el propietario modificó el orden y la visibilidad de sus tarjetas
    Cuando envía POST a ".../reset-defaults"
    Entonces la API responde 200 con el orden y la visibilidad predeterminados
