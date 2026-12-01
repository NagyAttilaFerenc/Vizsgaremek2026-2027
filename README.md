<div align="center">

# Közösségi Útitervező és Foglaláskezelő
**Vizsgaremek 2026–2027**

*Egy közös, valós idejű felület a csoportos utazások megtervezéséhez és a foglalások rendszerezéséhez.*

![dbclient](https://img.shields.io/badge/dbclient-v1.0-blue?style=flat)
![Node.js](https://img.shields.io/badge/Node.js-339933?style=flat&logo=nodedotjs&logoColor=white)
![React](https://img.shields.io/badge/React-20232A?style=flat&logo=react&logoColor=61DAFB)
![Állapot](https://img.shields.io/badge/%C3%81llapot-Akt%C3%ADv-brightgreen?style=flat)

[Funkciók](#-főbb-funkciók) • [Struktúra](#-projekt-struktúra) • [Ütemterv](#-fejlesztési-ütemterv) • [Csapat](#-csapat)

</div>

---

## A projekt célja

Csoportos utazást szervezni gyakran káosz: a jegyek e-mailekben, a programötletek pedig végtelen chat-üzenetekben vesznek el. Egyetlen átlátható felületre tereli a szervezést, ahol minden résztvevő valós időben látja és szerkesztheti a közös menetrendet.

---


## Főbb funkciók

* **Utazási szobák és jogosultságok:** Privát utazások létrehozása dátummal, úti céllal, valamint szerkesztői és megtekintői szerepkörökkel.
* **Valós idejű napi útitervező:** Látnivalók, éttermek és programok rögzítése napokra bontva. Minden módosítás azonnal frissül a többi résztvevő képernyőjén.
* **Központi foglaláskezelő:** Szállások, repülő- és vonatjegyek adatainak (kód, helyszín, időpont) tárolása, amelyek automatikusan beépülnek a napi menetrendbe.
* **Ütközésvizsgálat:** A rendszer figyelmeztet, ha két programpont vagy foglalás időben átfedi egymást.

---

## Projekt struktúra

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
## A Rest API terv

| Metódus  | Útvonal | Funkció  |
| :-------------: |:-------------:| :-----:|
| POST      | /api/auth/regisztracio | Új felhasználó regisztrációja (felhasznalok) |
| GET | `/api/felhasznalok/sajat` | A bejelentkezett felhasználó saját profiladatainak lekérdezése |
| PATCH | `/api/felhasznalok/sajat` | Saját profiladatok vagy jelszó részleges módosítása |
| POST | `/api/szolgaltatok` | Szolgáltatói profil létrehozása meglévő felhasználóhoz (`szolgaltatok`) |
| GET | `/api/szolgaltatok` | Szolgáltatók listázása (admin felületre és ellenőrzéshez) |
| PATCH | `/api/szolgaltatok/:id/ellenorzes` | Szolgáltató jóváhagyása admin által (`ellenorzott = TRUE`) |
| GET | `/api/helyszinek` | Elérhető helyszínek (városok) listázása (`helyszinek`) |
| POST | `/api/helyszinek` | Új helyszín (város, ország, irányítószám) felvétele |
| GET | `/api/utitervek` | Nyilvános (`nyilvanos`) és a felhasználó saját útiterveinek listázása (`utitervek`) |
| GET | `/api/utitervek/:id` | Egy konkrét útiterv részletes lekérdezése az állomásaival együtt |
| POST | `/api/utitervek` | Új útiterv létrehozása |
| PUT | `/api/utitervek/:id` | Meglévő útiterv adatainak teljes módosítása |
| PATCH | `/api/utitervek/:id/lathatosag` | Útiterv láthatóságának módosítása (`privat`, `megosztott`, `nyilvanos`) |
| DELETE | `/api/utitervek/:id` | Útiterv törlése (kaszkádolva törli a hozzá tartozó állomásokat és foglalásokat) |
| POST | `/api/utitervek/:id/allomasok` | Új állomás hozzáadása az útitervhez (`utiterv_allomasok`) |
| PUT | `/api/utiterv-allomasok/:id` | Egy útiterv-állomás adatainak, sorrendjének vagy időpontjainak módosítása |
| DELETE | `/api/utiterv-allomasok/:id` | Állomás törlése az útitervből |
| GET | `/api/foglalhato-elemek` | Foglalható elemek listázása és szűrése (helyszín, kategória, ár szerint) (`foglalhato_elemek`) |
| GET | `/api/foglalhato-elemek/:id` | Egy foglalható szolgáltatás részleteinek és értékeléseinek lekérdezése |
| POST | `/api/foglalhato-elemek` | Új foglalható elem (szállás, program, transzfer) meghirdetése szolgáltatóként |
| PUT | `/api/foglalhato-elemek/:id` | Foglalható elem adatainak (pl. egységár, férőhely) módosítása |
| PATCH | `/api/foglalhato-elemek/:id/statusz` | Foglalható elem aktiválása vagy deaktiválása (`aktiv` mező) |
| GET | `/api/foglalasok` | A felhasználó saját foglalásainak lekérdezése (`foglalasok`) |
| GET | `/api/foglalasok/:id` | Egy foglalás részleteinek és tételeinek lekérdezése |
| POST | `/api/foglalasok` | Új foglalás létrehozása egy adott útitervhez |
| PATCH | `/api/foglalasok/:id/statusz` | Foglalás státuszának módosítása (`fuggo`, `megerositve`, `torolve`, `teljesitve`) |
| POST | `/api/foglalasok/:id/tetelek` | Új szolgáltatás (tétel) hozzáadása a foglaláshoz (`foglalas_tetelek`) |
| DELETE | `/api/foglalas-tetelek/:id` | Egy tétel eltávolítása a foglalásból |
| POST | `/api/foglalas-tetelek/:id/ertekeles` | Értékelés és pontszám (1–5) írása egy lefoglalt tételhez (`ertekelesek`) |
| GET | `/api/foglalhato-elemek/:id/ertekelesek` | Egy adott szolgáltatáshoz tartozó összes értékelés lekérdezése |
| POST | `/api/foglalasok/:id/fizetesek` | Fizetési tranzakció indítása és rögzítése a foglaláshoz (`fizetesek`) |
| GET | `/api/foglalasok/:id/fizetesek` | A foglaláshoz tartozó fizetési tranzakciók lekérdezése |
| PATCH | `/api/fizetesek/:id/statusz` | Fizetés státuszának frissítése (`fuggo`, `fizetve`, `sikertelen`, `visszateritve`) |
---

## Adatbázis terv (ERD)
![Adatbázis ER-diagram](docs/AdatbázisEDR.jpg)

---

## Adatbázis terv (ERD)

---
## Fejlesztési ütemterv (Roadmap)

- [x] Projekt specifikáció és rendszerterv elkészítése
- [x] Adatbázis séma (ER-diagram) megtervezése
- [ ] Felhasználókezelés és jogosultsági rendszer (Auth)
- [ ] Utazások és napi útiterv CRUD végpontok
- [ ] Foglaláskezelő modul és időrendi illesztés
- [ ] Valós idejű szinkronizáció (WebSocket) integrálása
- [ ] Tesztelés és végleges dokumentáció

---

## Csapat

* **Apró Abigél** – *Fejlesztő*
* **Nagy Attila Ferenc** – *Fejlesztő*
