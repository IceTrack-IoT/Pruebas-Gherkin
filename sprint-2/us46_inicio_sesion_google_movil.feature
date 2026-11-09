# language: es
@US-46
Característica: Inicio de sesión en la aplicación móvil con Google
  Como técnico en campo,
  quiero iniciar sesión en la aplicación móvil con mi cuenta de Google,
  para acceder a mis asignaciones sin recordar otra contraseña.

  Escenario: Sesión iniciada en el móvil
    Dado que el técnico selecciona "Continuar con Google" en la aplicación móvil
    Cuando autoriza el acceso y el sistema valida su identidad según los criterios de US-34
    Entonces la aplicación guarda la sesión en el almacenamiento seguro del dispositivo
    Y presenta el listado de sus solicitudes asignadas

  Escenario: Registro de un técnico nuevo con Google
    Dado que el correo de Google del técnico no tiene cuenta en IceTrack
    Cuando completa sus datos y se envía POST a "/api/v1/authentication/google/complete-registration/technician"
    Entonces la API responde 201
    Y se crea la cuenta con el rol "TECHNICIAN_ROLE" y su perfil profesional

  Escenario: Sesión vencida en campo
    Dado que la sesión del técnico caducó
    Cuando la aplicación detecta que ya no está autenticada
    Entonces solicita reautenticación
    Y conserva sin modificar los registros pendientes de sincronizar
    Y los envía tras reautenticarse
