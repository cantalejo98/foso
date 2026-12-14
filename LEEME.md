# FOSO · Instalación con Supabase

FOSO se guarda igual que Gastón: en tu teléfono y en tu proyecto de Supabase, con la misma cuenta.
Se hace una sola vez y lleva unos 10 minutos.

## 1. Crea la tabla en Supabase

1. Entra en supabase.com y abre el mismo proyecto que usa Gastón.
2. Ve a **SQL Editor → New query**.
3. Copia todo el contenido de `supabase.sql`, pégalo y pulsa **Run**.

Crea la tabla `foso_data`, con una fila por usuario, protegida para que cada uno solo vea sus datos. No toca nada de Gastón.

## 2. Claves de Supabase ✓

Ya vienen puestas en `config.js` (URL de tu proyecto Gastón y clave pública). No hay que tocar nada.

## 3. Publica FOSO en internet (gratis, con GitHub Pages)

1. Entra en github.com con tu cuenta (o crea una).
2. Pulsa **New repository**, llámalo `foso`, márcalo como **Public** y créalo.
3. Pulsa **uploading an existing file** y arrastra **todos los archivos de esta carpeta**. Después pulsa **Commit changes**.
4. Ve a **Settings → Pages**. En *Branch*, elige `main` y la carpeta `/ (root)`, y pulsa **Save**.
5. En un minuto o dos tendrás la dirección: `https://TU-USUARIO.github.io/foso/`

Si Gastón ya está publicado en algún sitio, puedes subir FOSO del mismo modo, en su propia carpeta.

## 4. Instálalo en el móvil

1. Abre la dirección anterior en el móvil:
   - **iPhone:** en Safari, pulsa Compartir y luego **Añadir a pantalla de inicio**.
   - **Android:** en Chrome, abre el menú ⋮ y pulsa **Instalar aplicación** (o **Añadir a pantalla de inicio**).
2. Abre FOSO desde el icono y pulsa **Entrar**. Usa el mismo correo y contraseña que en Gastón, o pide un código por correo.

Listo. Tu Ford Focus y el montaje de neumáticos del 25/11/2026 ya vienen incluidos.

## Cómo se guardan los datos

- Cada registro se guarda **primero en el teléfono**: funciona aunque no tengas cobertura.
- Con la sesión iniciada, se copia a **tu Supabase** y lo ves en cualquier dispositivo donde entres.
- Si estás sin conexión, se envía solo cuando vuelve.
- FOSO funciona también sin conexión una vez instalado.

## Archivos

| Archivo | Para qué sirve |
|---|---|
| `index.html` | La aplicación |
| `config.js` | Tus claves de Supabase (ya rellenas) |
| `datos-iniciales.js` | Tus registros actuales, que se cargan una sola vez sin duplicarse |
| `supabase.sql` | La tabla que hay que crear en Supabase |
| `manifest.webmanifest`, `sw.js`, `icon-*.png`, `apple-touch-icon.png` | Para instalarla como app y que funcione sin conexión |
| `focus.webp` | La imagen del coche |
