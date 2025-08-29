# app_reservas

Sistema de Reservas de Citas con Notificaciones (Flutter + Firebase)

---

## 1. Requisitos previos

- Tener instalado:
  - [Flutter SDK](https://docs.flutter.dev/get-started/install) (estable)
  - [Android Studio](https://developer.android.com/studio) o [VS Code](https://code.visualstudio.com/) con plugin de Flutter
  - [Git](https://git-scm.com/)
  - Una cuenta de [Firebase](https://firebase.google.com/)

---

## 2. Clonar el repositorio

```sh
git clone https://github.com/Andrew3014/app_reservas.git
cd app_reservas
```

---

## 3. Instalar dependencias

```sh
flutter pub get
```

---

## 4. Configurar Firebase

1. Ve a [Firebase Console](https://console.firebase.google.com/) y crea un proyecto (si no tienes uno).
2. Agrega una app Android:
   - Nombre del paquete: (usa el que está en `android/app/build.gradle.kts` o tu propio nombre de paquete)
   - Descarga el archivo `google-services.json` y colócalo en:
     `android/app/google-services.json`
3. En Firebase Console, ve a **Authentication > Métodos de inicio de sesión** y habilita "Correo electrónico/contraseña".
4. En **Firestore Database**, crea la base de datos en modo de prueba.
5. (Opcional) Si usas notificaciones push, configura FCM en Firebase.

---

## 5. Ejecutar la app en el emulador

Asegúrate de tener un emulador Android corriendo (API 33 recomendado):

```sh
flutter run
```

---

## 6. Uso de la app

- **Registro:** Crea una cuenta con email y contraseña.
- **Login:** Inicia sesión con tu cuenta.
- **Reservar cita:** Selecciona fecha/hora y motivo, guarda la cita.
- **Editar cita:** Desde el historial, pulsa el lápiz para editar.
- **Eliminar cita:** Desde el historial, pulsa el basurero para eliminar.
- **Notificaciones:** Recibirás un recordatorio 15 minutos antes de la cita.

---

## 7. Capturas de pantalla

A continuación se muestran capturas reales de la app:

- **Pantalla de inicio:**
  ![Pantalla de inicio](screenshots/inicio.png)
- **Pantalla de registro:**
  ![Pantalla de registro](screenshots/registro.png)
- **Pantalla de inicio de sesión:**
  ![Pantalla de inicio de sesión](screenshots/inicio_sesion.png)
- **Pantalla de reservación:**
  ![Pantalla de reservación](screenshots/reservacion.png)
- **Pantalla de historial de citas:**
  ![Pantalla de historial](screenshots/historial.png)

Puedes ver las imágenes en tu repositorio en:
https://github.com/Andrew3014/app_reservas/tree/main/screenshots

---

## 8. Subir cambios a GitHub

1. Agrega los archivos nuevos o modificados:

```sh
git add .
```

2. Haz un commit con un mensaje descriptivo:

```sh
git commit -m "Agrega capturas de pantalla y documentación"
```

3. Sube los cambios al repositorio:

```sh
git push origin main
```
*(Si tu rama principal es `master`, usa `master` en vez de `main`)*

---

## 9. Notas adicionales

- Si cambias el nombre del paquete, actualízalo en Firebase y en `android/app/build.gradle.kts`.
- Si tienes problemas con dependencias, ejecuta:
  ```sh
  flutter clean
  flutter pub get
  ```
- Si usas otro sistema operativo (Mac, Linux), los pasos son similares.

---

## Autor
- [Andrew Aguila](https://github.com/Andrew3014)

---

