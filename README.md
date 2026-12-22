# Martha & Emanuel · Invitación de boda
## Etapa 1 — versión fotorrealista v3
- Fecha: sábado 13 de febrero de 2027, a las 19:00 (America/Chihuahua, UTC-6).
- Paleta: negro, marfil, dorado champaña.
- Portada con fondo fotográfico de satín, flores y anillos, y sobre de papel negro con sello de cera generado como imagen. El sobre de respaldo mantiene la animación de apertura aun si falla la imagen. Carta interior con aspecto de papel y relieve.
- Portada de sobre interactivo con transición, partículas discretas, nombres de los padres, cuenta regresiva animada, ceremonia, calendario de febrero con descarga de evento ICS, vestimenta y RSVP.
- Aparición progresiva de secciones, indicador de avance, botón flotante de asistencia y reproductor musical minimizable cuando se recorre la invitación. Respeta la preferencia de movimiento reducido del dispositivo.
- Spotify: integración oficial con «Que Suerte Tenerte» (Fonseca). El usuario debe abrir el reproductor y usar Play; la reproducción completa y automática depende de Spotify, cuenta y navegador.
- El nombre completo de Emanuel y lugar/hora de recepción todavía no se conocen. No se inventaron datos. El álbum está previsto para etapa 2.

## 1. Probar
Abre `index.html` con Chrome/Edge o usa un servidor local:
```bash
python -m http.server 8000
```
Navega a http://localhost:8000/index.html. Abre http://localhost:8000/registro.html para ver respuestas de prueba y exportarlas en CSV. Ambos deben compartir origen; el comportamiento de localStorage con file:// depende del navegador. En modo de prueba las respuestas **no** se sincronizan entre dispositivos y no deben introducirse nombres reales.

## 2. Editar información
En la sección CONFIG al final de index.html, modifica los nombres completos, padres, canción, mapa, fecha, recepción y URL del futuro álbum. Si se cambia la fecha, actualiza también los textos visibles en el HTML (portada, encabezado, cuenta regresiva, ceremonia y pie de página). Si se cambia la canción, actualiza su título y artista en el HTML. El nombre corto en portada queda separado para controlar el diseño. La recepción y enlace al álbum se muestran solo al completar los campos. Los nombres se capturaron según la información proporcionada; confirmar acentos/ortografía antes de publicar.

## 3. Activar confirmaciones reales y lista privada
GitHub Pages sirve archivos estáticos: no puede, por sí solo, guardar una lista central. Usaremos un proyecto Supabase dedicado.
1. En Supabase crea un proyecto y ejecuta `schema.sql` en SQL Editor.
2. En Authentication > Users crea manualmente la cuenta de cada organizador. Deshabilita registro público de usuarios; la invitación no necesita cuentas.
3. Copia el UUID de cada organizador y ejecuta la sentencia comentada al final de schema.sql con ese UUID. Confirma que solo organizadores estén en wedding_private.admins.
4. Copia Project URL y la clave **publishable** (o legacy anon) desde API settings. Colócalas en CONFIG.backend (index.html) y backend (registro.html). Nunca uses claves secret ni service_role.
5. Prueba una respuesta, accede a registro.html con el organizador, comprueba que se muestra y exporta a CSV. Verifica que un visitante anónimo no puede leer, editar o borrar registros y que una cuenta autenticada no autorizada tampoco.
6. El registro permite contabilizar invitados y acompañantes confirmados. Los organizadores pueden corregir duplicados desde el panel privado de Supabase. No hay acceso público al listado.
7. Antes de difundir el enlace, recomendamos agregar CAPTCHA/limitación de tasa, o emitir códigos de invitación, si se necesita controlar su uso. El formulario abierto permite que cualquiera con acceso a la URL envíe una respuesta y por tanto podría recibir spam o duplicados. La casilla oculta solo reduce bots simples. Limitar la recopilación a nombres y confirmar con los novios el aviso de privacidad y el plazo de borrado. No considerar la lista de prueba como lista oficial.

## 4. Subir a GitHub Pages
- Crea un repositorio (por ejemplo `boda-martha-emanuel`). Para un primer borrador, mantenlo privado.
- Extrae el ZIP y sube el contenido de la carpeta al repositorio.
- Para publicar cuando estén aprobados los datos, usa Settings > Pages > Deploy from a branch y selecciona main + /(root) (o una opción compatible con el plan de GitHub).
- Una página de GitHub Pages normalmente será accesible públicamente por su URL; robots noindex reduce indexación, no da privacidad. Comparte solo después de que los novios acepten que nombres, fecha y lugar sean públicos.
- No subas exportaciones con nombres, claves privadas, contraseñas ni archivos de sesiones. La lista solo vive en la base de datos.

## 5. Etapa 2 — álbum
Crear un repositorio distinto con página móvil de carga de fotos desde cámara o galería, código QR por mesa (p. ej. URL con parámetro mesa=01), galería y moderación. Usar almacenamiento de objetos privado, enlaces temporales y reglas de acceso; no usar GitHub como depósito de fotos personales. Enlazarlo mediante CONFIG.albumUrl cuando se encuentre listo. Definir tamaño máximo, permiso de descarga, consentimiento y fecha de eliminación con los novios.

## Archivos
- index.html: invitación, estilos y lógica incluidos (con imágenes locales en assets/)
- assets/: dos imágenes decorativas WebP originales generadas para el proyecto
- registro.html: panel de confirmaciones y exportación CSV
- schema.sql: base de datos y permisos de acceso
- README.md: instrucciones de prueba y publicación
- LICENSE-*.txt: licencias SIL OFL de Bodoni Moda y DM Sans incluidas como fuentes web
