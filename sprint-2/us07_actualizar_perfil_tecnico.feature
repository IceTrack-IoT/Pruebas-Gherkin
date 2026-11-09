# language: es
@US-07
Característica: Actualización del perfil profesional del técnico
  Como técnico en campo,
  quiero actualizar mi perfil profesional (contacto, especialidad y número de certificación),
  para que los propietarios puedan asignarme servicios acordes a mi competencia.

  Antecedentes:
    Dado que el técnico accede a su perfil en la aplicación móvil

  Esquema del escenario: Perfil actualizado
    Cuando envía PUT a "/api/v1/profiles/technicians/{id}" modificando su nombre completo, teléfono, dirección, especialidad "<especialidad>" o número de certificación
    Entonces la API responde 200 con el perfil actualizado
    Y los propietarios visualizan los datos actualizados al consultar su perfil y al asignarle servicios

    Ejemplos:
      | especialidad  |
      | REFRIGERATION |
      | ELECTRICAL    |
      | GENERAL       |

  Esquema del escenario: Campos obligatorios incompletos
    Dado que el técnico deja vacío el campo "<campo>"
    Cuando intenta guardar
    Entonces la API responde 400 VALIDATION_ERROR señalando los campos faltantes
    Y se conservan los datos anteriores del perfil

    Ejemplos:
      | campo                    |
      | especialidad             |
      | número de certificación  |
