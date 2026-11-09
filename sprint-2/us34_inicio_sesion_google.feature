# language: es
@US-34
Característica: Inicio de sesión con Google mediante OAuth 2.0
  Como nuevo usuario,
  quiero iniciar sesión o registrarme con mi cuenta de Google desde la aplicación que corresponde a mi rol,
  para acceder a la plataforma sin crear una contraseña adicional.

  Escenario: Autenticación exitosa
    Dado que el usuario selecciona "Continuar con Google" en la aplicación web (propietario) o en la aplicación móvil (técnico)
    Cuando autoriza a IceTrack y Google confirma su identidad con un correo verificado
    Entonces la API responde 200 al recibir POST en "/api/v1/authentication/google/verify" con el "id_token"
    Y el sistema crea la cuenta o la vincula a una existente con el mismo correo
    Y inicia su sesión

  Esquema del escenario: Primer ingreso con Google
    Dado que el correo de Google no tiene cuenta en IceTrack
    Cuando Google confirma su identidad desde la aplicación "<aplicacion>"
    Entonces la API responde 404 GOOGLE_ACCOUNT_NOT_FOUND
    Y el sistema solicita completar los datos de registro: <datos>
    Y al enviarlos a "/api/v1/authentication/google/complete-registration/<ruta>" la API responde 201
    Y se crea la cuenta con el rol "<rol>" y se genera su perfil

    Ejemplos:
      | aplicacion | datos                                                                   | ruta       | rol             |
      | web        | nombre de usuario, teléfono, dirección y RUC                            | owner      | OWNER_ROLE      |
      | móvil      | nombre de usuario, teléfono, dirección, especialidad y número de certificación | technician | TECHNICIAN_ROLE |

  Escenario: Cuenta con rol de otra aplicación
    Dado que el correo de Google ya está vinculado a una cuenta cuyo rol no corresponde a la aplicación desde la que ingresa
    Cuando Google confirma su identidad
    Entonces el sistema no inicia la sesión
    Y indica qué aplicación debe usar (web para propietarios, móvil para técnicos)

  Esquema del escenario: Consentimiento cancelado o identidad no verificada
    Dado que <situacion>
    Cuando la plataforma procesa la respuesta
    Entonces no se inicia la sesión
    Y se muestra "No fue posible autenticar con Google"
    Y se mantiene disponible el ingreso con credenciales

    Ejemplos:
      | situacion                                         |
      | el usuario cancela el consentimiento              |
      | Google no puede verificar su identidad            |
      | Google no puede verificar su correo               |
