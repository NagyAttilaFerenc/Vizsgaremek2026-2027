<div align="center">

# ✈️ TripSync – Közösségi Útitervező és Foglaláskezelő
**Vizsgaremek 2026–2027**

*Egy közös, valós idejű felület a csoportos utazások megtervezéséhez és a foglalások rendszerezéséhez.*

[Funkciók](#-főbb-funkciók) • [Működés](#-valós-idejű-működés) • [Struktúra](#-projekt-struktúra) • [Ütemterv](#-fejlesztési-ütemterv) • [Csapat](#-csapat)

</div>

---

## 🎯 A projekt célja

Csoportos utazást szervezni gyakran káosz: a jegyek e-mailekben, a programötletek pedig végtelen chat-üzenetekben vesznek el. A **TripSync** egyetlen átlátható felületre tereli a szervezést, ahol minden résztvevő valós időben látja és szerkesztheti a közös menetrendet.

---

## 🚀 Főbb funkciók

* **👥 Utazási szobák és jogosultságok:** Privát utazások létrehozása dátummal, úti céllal, valamint szerkesztői és megtekintői szerepkörökkel.
* **📅 Valós idejű napi útitervező:** Látnivalók, éttermek és programok rögzítése napokra bontva. Minden módosítás azonnal frissül a többi résztvevő képernyőjén.
* **🎟️ Központi foglaláskezelő:** Szállások, repülő- és vonatjegyek adatainak (kód, helyszín, időpont) tárolása, amelyek automatikusan beépülnek a napi menetrendbe.
* **⚠️ Ütközésvizsgálat:** A rendszer figyelmeztet, ha két programpont vagy foglalás időben átfedi egymást.

---

## 🔄 Valós idejű működés

```mermaid
sequenceDiagram
    actor A as 👤 Utazó A
    participant S as ⚙️ Backend & WebSocket
    participant DB as 🗄️ Adatbázis
    actor B as 👤 Utazó B

    A->>S: Új programpont hozzáadása
    S->>DB: Mentés + ütközésvizsgálat
    DB-->>S: Sikeres mentés
    S-->>B: ⚡ Azonnali frissítés (WebSocket)
```

---

## 📂 Projekt struktúra

A repó moduláris felépítésű, amely különválasztja a kliensoldali felületet, a szerveroldali API-t, az adatbázist és a dokumentációt:

```text
tripsync/
├── backend/                   # REST API és valós idejű kommunikáció
│   ├── src/
│   │   ├── controllers/       # Végpontok üzleti logikája
│   │   ├── models/            # Adatbázis modellek
│   │   ├── routes/            # API útvonalak (auth, trips, bookings)
│   │   └── sockets/           # WebSocket eseménykezelők
│   └── package.json
├── frontend/                  # Felhasználói felület
│   ├── src/
│   │   ├── components/        # Újrafelhasználható UI elemek
│   │   ├── pages/             # Oldalak (Napi nézet, Foglalások, Login)
│   │   └── services/          # API és WebSocket kliens
│   └── package.json
├── database/                  # Adatbázis fájlok
│   ├── migrations/            # Táblák létrehozása
│   └── seeders/               # Tesztadatok
├── docs/                      # Dokumentáció és tervek
│   ├── er-diagram.png         # Adatbázis séma (ERD)
│   └── api-spec.md            # Végpontok leírása
└── README.md
```

---

## 🗄️ Adatbázis terv (ERD)

*(Ha feltöltöttétek a képet a `docs/` mappába, ez a sor automatikusan megjeleníti itt)*

![Adatbázis ER-diagram](docs/AdatbázisEDR.png)

---

## 📌 Fejlesztési ütemterv (Roadmap)

- [x] Projekt specifikáció és rendszerterv elkészítése
- [x] Adatbázis séma (ER-diagram) megtervezése
- [ ] Felhasználókezelés és jogosultsági rendszer (Auth)
- [ ] Utazások és napi útiterv CRUD végpontok
- [ ] Foglaláskezelő modul és időrendi illesztés
- [ ] Valós idejű szinkronizáció (WebSocket) integrálása
- [ ] Tesztelés és végleges dokumentáció

---

## 👨‍💻 Csapat

* **Apró Abigél** – *Fejlesztő*
* **Nagy Attila Ferenc** – *Fejlesztő*
