# APK Olarak Yayınlama (Godot 4)

1. Godot 4 indir: https://godotengine.org/
2. Android Build Template kur (Editor > Manage Export Templates).
3. Android SDK + JDK kur.
4. Keystore üret:
   ```bash
   keytool -genkey -v -keystore turk-usulu.keystore -alias tycoon -keyalg RSA -keysize 2048 -validity 10000
   ```
5. Godot içinde `Project > Export` ile Android preset oluştur.
6. Package name örn: `com.seninadın.altintycoon`
7. Keystore bilgilerini gir ve `Export Project` ile `.apk` al.
