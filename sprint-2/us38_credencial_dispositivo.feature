# language: es
@US-38
Característica: Rotación o revocación de la credencial de un dispositivo
  Como propietario del negocio,
  quiero regenerar o revocar la credencial de acceso de un dispositivo,
  para cortar el acceso si sospecho que fue comprometida.

  Escenario: Rotación de la credencial
    Dado que el propietario solicita regenerar la credencial de un dispositivo emparejado
    Cuando confirma la acción y se envía POST a "/api/v1/devices/{id}/rotate-api-key"
    Entonces la API responde 200
    Y el sistema genera una nueva credencial e invalida la anterior
    Y muestra la nueva una sola vez para su configuración en el gateway

  Escenario: Revocación de la credencial
    Dado que el propietario sospecha que la credencial de un dispositivo fue comprometida
    Cuando solicita revocarla y confirma la acción
    Entonces la credencial queda invalidada
    Y el dispositivo deja de ser aceptado
    Y el sistema indica que debe emitirse una nueva credencial para reanudar el envío de lecturas

  Esquema del escenario: Rechazo de lecturas con una credencial inválida
    Dado que la credencial del dispositivo fue <accion>
    Cuando el dispositivo intenta enviar datos con ella
    Entonces el sistema los rechaza
    Y no almacena la lectura

    Ejemplos:
      | accion   |
      | rotada   |
      | revocada |

  Escenario: Dispositivo ajeno
    Dado que el dispositivo no pertenece al propietario autenticado
    Cuando intenta rotar su credencial
    Entonces la API responde 404 NOT_FOUND
    Y la credencial no cambia
