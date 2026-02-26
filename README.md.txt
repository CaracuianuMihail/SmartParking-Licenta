# Smart Parking System (ParkSense)

## Descriere

Smart Parking System este o aplicație integrată pentru identificarea în timp real a locurilor libere de parcare și ghidarea utilizatorilor către acestea.

Sistemul utilizează senzori IoT bazați pe ESP32, un server backend în Python și o aplicație mobilă pentru utilizatori.

Proiect realizat ca lucrare de licență.

---

## Arhitectura sistemului

```
ESP32 Sensors  →  Python Server  →  Mobile Application
```

* Dispozitivele IoT detectează ocuparea locurilor de parcare
* Serverul procesează și stochează datele
* Aplicația mobilă afișează în timp real locurile disponibile

---

## Tehnologii utilizate

### Aplicație mobilă

* Flutter (Dart)
* Android / iOS / Web support

### Backend

* Python
* Flask
* REST API
* SQLite Database

### IoT

* ESP32
* PlatformIO
* C/C++
* Wi-Fi Communication

---

## Structura proiectului

```
SmartParking-Licenta/
│
├── mobile-android/    # Aplicația mobilă Flutter
├── server-python/     # Backend Python
├── iot-esp32/         # Firmware ESP32
└── README.md
```

---

## Instalare și rulare

### Server Python

1. Navigați în folderul serverului:

```
cd server-python
```

2. Creați și activați mediul virtual:

Windows:

```
python -m venv .venv
.venv\Scripts\activate
```

3. Instalați dependențele:

```
pip install -r requirements.txt
```

4. Porniți serverul:

```
python server.py
```

Serverul va rula implicit pe:

```
http://127.0.0.1:5000
```

---

### Aplicația mobilă

1. Navigați în folderul aplicației:

```
cd mobile-android
```

2. Instalați dependențele Flutter:

```
flutter pub get
```

3. Rulați aplicația:

```
flutter run
```

---

### Dispozitive IoT (ESP32)

1. Deschideți folderul `iot-esp32` în VS Code cu PlatformIO
2. Conectați placa ESP32 prin USB
3. Compilați și încărcați firmware-ul:

* Build
* Upload

---

## Comunicarea între componente

* ESP32 transmite date către server prin HTTP / Wi-Fi
* Serverul procesează datele și actualizează baza de date
* Aplicația mobilă solicită datele prin API REST

---

## Funcționalități principale

* Detectarea ocupării locurilor de parcare
* Vizualizarea în timp real a locurilor libere
* Autentificarea utilizatorilor
* Interfață mobilă intuitivă
* Sistem scalabil pentru parcări multiple

---

## Autor

Proiect realizat de:

**Caracuianu Mihail**
Universitatea Tehnică a Moldovei
Facultatea Calculatoare, Informatică și Microelectronică

---

## Licență

Acest proiect este realizat în scop academic.
