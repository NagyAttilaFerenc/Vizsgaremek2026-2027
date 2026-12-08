<div align="center">

# PlanMate
### Közösségi Útitervező és Foglaláskezelő REST API

![dbclient](https://img.shields.io/badge/dbclient-v1.0-blue?style=flat)
![Node.js](https://img.shields.io/badge/Node.js-339933?style=flat&logo=nodedotjs&logoColor=white)
![React](https://img.shields.io/badge/React-20232A?style=flat&logo=react&logoColor=61DAFB)
![Állapot](https://img.shields.io/badge/%C3%81llapot-Akt%C3%ADv-brightgreen?style=flat)
</div>

<div align="left">
  
  > **Projektterv:** Egy közös, valós idejű felület a csoportos utazások megtervezéséhez és a foglalások rendszerezéséhez.
</div>


---

## 📑 Tartalomjegyzék

1. [A projekt célja](#a-projekt-célja)
2. [Főbb funkciók](#Főbb-funkciók)
3. [Projektstruktúra](#projektstruktúra)
4. [Funkcionális követelmények](#funkcionális-követelmények)
5. [REST API terv](#rest-api-terv)
6. [Adatbázistáblák](#adatbázistáblák)
7. [Adatbázis terv (ERD)](#Adatbázis-terv-ERD-model)
8. [Üzleti szabályok](#üzleti-szabályok)
9. [Fejlesztési ütemterv (Roadmap)](#fejlesztési-ütemterv-(Roadmap))
10. [Projektcsapat és feladatmegosztás](#projektcsapat-és-feladatmegosztás)

---

## 🏁 A projekt célja

Csoportos utazást szervezni gyakran káosz: a jegyek e-mailekben, a programötletek pedig végtelen chat-üzenetekben vesznek el. A PlanMate egyetlen átlátható felületre tereli a szervezést, ahol minden résztvevő valós időben látja és szerkesztheti a közös menetrendet.

---

### Célcsoport és oktatási célok

Az alkalmazás tervezett felhasználói a csoportos utazásokat szervező és azokon részt vevő utazók, a foglalható szolgáltatásokat kínáló szolgáltatók, valamint a rendszert felügyelő adminisztrátorok. A fejlesztési projekt a szoftverfejlesztő és -tesztelő képzésben gyakoroltatja az adatbázis-tervezést, az SQL-t, a REST API készítését, a React komponenseket, a tesztelést és a dokumentálást.

**Tervezett végeredmény:** a felhasználó létrehozhat és megoszthat egy közös útitervet, összeállíthatja a napi állomásokat, valamint lefoglalhatja a hozzájuk kapcsolódó szállásokat, programokat és transzfereket. A szolgáltatók meghirdethetik és kezelhetik saját ajánlataikat, az adminisztrátorok pedig jóváhagyhatják a szolgáltatói profilokat.

> [!NOTE]
> Ez a README jelenleg a projekt **tervét** dokumentálja. A backend, a frontend, az adatbázis-scriptek és a valós idejű szinkronizáció későbbi megvalósítási lépések; jelenleg nem állítjuk, hogy futtatható alkalmazás tartozik a csomaghoz.

---

## ⚙️ Főbb funkciók

* **Utazási szobák és jogosultságok:** Privát utazások létrehozása dátummal, úti céllal, valamint szerkesztői és megtekintői szerepkörökkel.
* **Valós idejű napi útitervező:** Látnivalók, éttermek és programok rögzítése napokra bontva. Minden módosítás azonnal frissül a többi résztvevő képernyőjén.
* **Központi foglaláskezelő:** Szállások, repülő- és vonatjegyek adatainak (kód, helyszín, időpont) tárolása, amelyek automatikusan beépülnek a napi menetrendbe.
* **Ütközésvizsgálat:** A rendszer figyelmeztet, ha két programpont vagy foglalás időben átfedi egymást.

---

## 🏗️ Projektstruktúra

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
│   ├── EDRfrisitett.png       # Végleges és javított Adatbázis séma (ERD)
│   └── api-spec.md            # Végpontok leírása
└── README.md
```

## Funkcionális követelmények

| Modul | Elvárt funkció |
|---|---|
| Útitervek | Útitervek létrehozása, szerkesztése, törlése, valamint láthatóság beállítása (`privat`, `megosztott`, `nyilvanos`) |
| Napi programok | Útiterv-állomások hozzáadása, sorrendjének és időpontjainak módosítása, valamint valós idejű szinkronizálása |
| Helyszínek | Városok és úti célok nyilvántartása, valamint új helyszínek felvétele |
| Foglalható elemek | Szállások, programok és transzferek meghirdetése, módosítása, aktiválása, illetve szűrése (helyszín, kategória, ár szerint) |
| Foglalások | Foglalások létrehozása útitervekhez, tételek kezelése és státuszfrissítés (`fuggo`, `megerositve`, `torolve`, `teljesitve`) |
| Fizetések | Fizetési tranzakciók indítása, rögzítése és státuszkezelése (`fuggo`, `fizetve`, `sikertelen`, `visszateritve`) |
| Értékelések | Szöveges értékelések és pontszámok (1–5) rögzítése, illetve lekérdezése a lefoglalt szolgáltatásokhoz |
| Felhasználók | Utazó, szolgáltató és adminisztrátor szerepkörök kezelése, szolgáltatói profilok jóváhagyása |

---
##  REST API terv

### 1. Felhasználók és szolgáltatók

| Metódus | Útvonal | Funkció |
| :--- | :--- | :--- |
| `POST` | `/api/auth/regisztracio` | Új felhasználó regisztrációja (`felhasznalok`) |
| `GET` | `/api/felhasznalok/sajat` | Bejelentkezett felhasználó saját profiladatainak lekérdezése |
| `PATCH` | `/api/felhasznalok/sajat` | Saját profiladatok vagy jelszó részleges módosítása |
| `POST` | `/api/szolgaltatok` | Szolgáltatói profil létrehozása meglévő felhasználóhoz (`szolgaltatok`) |
| `GET` | `/api/szolgaltatok` | Szolgáltatók listázása (admin felületre és ellenőrzéshez) |
| `PATCH` | `/api/szolgaltatok/:id/ellenorzes` | Szolgáltató jóváhagyása admin által (`ellenorzott = TRUE`) |

### 2. Helyszínek és útitervek

| Metódus | Útvonal | Funkció |
| :--- | :--- | :--- |
| `GET` | `/api/helyszinek` | Elérhető helyszínek (városok) listázása (`helyszinek`) |
| `POST` | `/api/helyszinek` | Új helyszín (város, ország, irányítószám) felvétele |
| `GET` | `/api/utitervek` | Nyilvános és saját útitervek listázása (`utitervek`) |
| `GET` | `/api/utitervek/:id` | Egy konkrét útiterv részletes lekérdezése az állomásaival együtt |
| `POST` | `/api/utitervek` | Új útiterv létrehozása |
| `PUT` | `/api/utitervek/:id` | Meglévő útiterv adatainak teljes módosítása |
| `PATCH` | `/api/utitervek/:id/lathatosag` | Láthatóság módosítása (`privat`, `megosztott`, `nyilvanos`) |
| `DELETE` | `/api/utitervek/:id` | Útiterv törlése (a kapcsolódó állomásokkal és foglalásokkal együtt) |
| `POST` | `/api/utitervek/:id/allomasok` | Új állomás hozzáadása az útitervhez (`utiterv_allomasok`) |
| `PUT` | `/api/utiterv-allomasok/:id` | Útiterv-állomás adatainak, sorrendjének vagy időpontjainak módosítása |
| `DELETE` | `/api/utiterv-allomasok/:id` | Állomás törlése az útitervből |

### 3. Foglalható szolgáltatások és értékelések

| Metódus | Útvonal | Funkció |
| :--- | :--- | :--- |
| `GET` | `/api/foglalhato-elemek` | Szolgáltatások listázása és szűrése helyszín, kategória, ár szerint (`foglalhato_elemek`) |
| `GET` | `/api/foglalhato-elemek/:id` | Egy szolgáltatás részleteinek és értékeléseinek lekérdezése |
| `POST` | `/api/foglalhato-elemek` | Új foglalható elem (szállás, program, transzfer) meghirdetése |
| `PUT` | `/api/foglalhato-elemek/:id` | Foglalható elem adatainak (pl. egységár, férőhely) módosítása |
| `PATCH` | `/api/foglalhato-elemek/:id/statusz` | Foglalható elem aktiválása vagy deaktiválása (`aktiv` mező) |
| `POST` | `/api/foglalas-tetelek/:id/ertekeles` | Értékelés és pontszám (1–5) írása egy lefoglalt tételhez (`ertekelesek`) |
| `GET` | `/api/foglalhato-elemek/:id/ertekelesek` | Egy szolgáltatáshoz tartozó összes értékelés lekérdezése |

### 4. Foglalások és fizetések

| Metódus | Útvonal | Funkció |
| :--- | :--- | :--- |
| `GET` | `/api/foglalasok` | A felhasználó saját foglalásainak lekérdezése (`foglalasok`) |
| `GET` | `/api/foglalasok/:id` | Egy foglalás részleteinek és tételeinek lekérdezése |
| `POST` | `/api/foglalasok` | Új foglalás létrehozása egy adott útitervhez |
| `PATCH` | `/api/foglalasok/:id/statusz` | Foglalás státuszának módosítása (`fuggo`, `megerositve`, `torolve`, `teljesitve`) |
| `POST` | `/api/foglalasok/:id/tetelek` | Új szolgáltatás (tétel) hozzáadása a foglaláshoz (`foglalas_tetelek`) |
| `DELETE` | `/api/foglalas-tetelek/:id` | Egy tétel eltávolítása a foglalásból |
| `POST` | `/api/foglalasok/:id/fizetesek` | Fizetési tranzakció indítása és rögzítése (`fizetesek`) |
| `GET` | `/api/foglalasok/:id/fizetesek` | A foglaláshoz tartozó fizetési tranzakciók lekérdezése |
| `PATCH` | `/api/fizetesek/:id/statusz` | Fizetés státuszának frissítése (`fuggo`, `fizetve`, `sikertelen`, `visszateritve`) |

---

## 🪧 Adatbázistáblák

<details>
<summary><strong>felhasznalok</strong> – regisztrált felhasználók</summary>

`id` (PK), `felhasznalonev`, `email`, `jelszo_hash`, `teljes_nev`, `letrehozva`.

- A `felhasznalonev` és az `email` egyedi azonosításra szolgál.
- A jelszót kizárólag biztonságos, korszerű hash formájában (`jelszo_hash`) szabad tárolni.

</details>

<details>
<summary><strong>szolgaltatok</strong> – szolgáltatói profilok</summary>

`id` (PK), `felhasznalo_id` (FK), `megjelenitendo_nev`, `telefonszam`, `ellenorzott`.

- Egy felhasználóhoz legfeljebb egy szolgáltatói profil tartozhat (`1:0..1` kapcsolat).
- `ellenorzott`: logikai (`BOOLEAN`) mező, amely jelzi, hogy az adminisztrátor jóváhagyta-e a szolgáltatót.

</details>

<details>
<summary><strong>helyszinek</strong> – városok és úti célok</summary>

`id` (PK), `varos`, `orszag`, `iranyitoszam`.

- Egységes törzsadatként szolgál mind az útiterv-állomásokhoz, mind a foglalható szolgáltatásokhoz.

</details>

<details>
<summary><strong>utitervek</strong> – csoportos és egyéni utazási tervek</summary>

`id` (PK), `tulajdonos_id` (FK), `cim`, `leiras`, `kezdes_datum`, `veg_datum`, `lathatosag`, `letrehozva`.

- `tulajdonos_id`: a létrehozó felhasználóra (`felhasznalok.id`) hivatkozik.
- `lathatosag`: `privat`, `megosztott` vagy `nyilvanos`.

</details>

<details>
<summary><strong>utiterv_allomasok</strong> – napi programpontok és állomások</summary>

`id` (PK), `utiterv_id` (FK), `helyszin_id` (FK), `sorszam`, `megjegyzes`, `erkezes`, `indulas`.

- A `sorszam`, valamint az `erkezes` és `indulas` időbélyegek határozzák meg a napi menetrend sorrendjét és az esetleges időbeli ütközéseket.

</details>

<details>
<summary><strong>foglalhato_elemek</strong> – meghirdetett szállások, programok és transzferek</summary>

`id` (PK), `szolgaltato_id` (FK), `helyszin_id` (FK), `megnevezes`, `kategoria`, `egysegar`, `ferohely`, `aktiv`.

- `egysegar`: pontos pénzügyi típus (`DECIMAL(10,2)`).
- `aktiv`: logikai (`BOOLEAN`) mező, amely szabályozza, hogy az adott elem jelenleg foglalható-e.

</details>

<details>
<summary><strong>foglalasok</strong> – útitervekhez kapcsolódó foglalások</summary>

`id` (PK), `utiterv_id` (FK), `statusz`, `vegosszeg`, `foglalva`.

- `statusz`: `fuggo`, `megerositve`, `torolve` vagy `teljesitve`.
- `vegosszeg`: a foglaláshoz tartozó tételek összesített értéke (`DECIMAL(10,2)`).

</details>

<details>
<summary><strong>foglalas_tetelek</strong> – foglalások konkrét szolgáltatásai</summary>

`id` (PK), `foglalas_id` (FK), `foglalhato_elem_id` (FK), `mennyiseg`, `foglalaskori_egysegar`, `szolgaltatas_datuma`.

- A `foglalaskori_egysegar` rögzíti a foglalás pillanatában érvényes árat, így a későbbi árváltozások nem módosítják a már leadott foglalásokat.

</details>

<details>
<summary><strong>fizetesek</strong> – pénzügyi tranzakciók</summary>

`id` (PK), `foglalas_id` (FK), `osszeg`, `fizetesi_mod`, `statusz`, `fizetve`.

- `statusz`: `fuggo`, `fizetve`, `sikertelen` vagy `visszateritve`.
- `fizetve`: opcionális (`NULL` megengedett) időbélyeg, amely a sikeres teljesítés időpontját tárolja.

</details>

<details>
<summary><strong>ertekelesek</strong> – szolgáltatások visszajelzései</summary>

`id` (PK), `foglalas_tetel_id` (FK), `pontszam`, `velemeny`, `letrehozva`.

- Egy lefoglalt tételhez (`foglalas_tetelek.id`) legfeljebb egy értékelés tartozhat (`1:0..1` kapcsolat).
- `pontszam`: 1 és 5 közötti egész érték.

</details>

---

## Adatbázis terv ERD-model
Az adatmodell a rendszer 10 táblájának oszlopait, adattípusait, az elsődleges (`PK`) és idegen (`FK`) kulcsokat, valamint a táblák közötti kapcsolatokat mutatja.
![Közösségi Útitervező MySQL adatmodell](docs/EDRfrisitett.png)

---

## Üzleti szabályok

* Inaktív (`aktiv = FALSE`) vagy jóváhagyatlan szolgáltatóhoz tartozó elemet nem lehet lefoglalni.
* A foglaláskori egységár (`foglalaskori_egysegar`) rögzítésre kerül a tételnél, így az utólagos árváltozások nem módosítják a korábbi foglalásokat.
* Negatív egységár, férőhely, mennyiség vagy fizetési összeg nem engedélyezett, az értékelési pontszám pedig kizárólag 1 és 5 közötti egész szám lehet.
* Egy útiterven belül az állomások érkezési ideje nem lehet későbbi az indulási időnél, és az ütköző időpontokat a rendszer jelzi.
* A backend minden bemeneti adatot validál, és paraméterezett SQL-lekérdezéseket használ az SQL-injekció megelőzésére.
* A foglalás létrehozása, a tételek rögzítése és a végösszeg (`vegosszeg`) frissítése egy adatbázis-tranzakcióban történik.
* A személyes és pénzügyi adatokat megfelelő jogosultságkezelés (szerepkörök és láthatósági szintek) és adatvédelmi szabályok mellett kezeljük.
* A teljesített foglalások és pénzügyi tranzakciók megőrzése elsőbbséget élvez a fizikai törléssel szemben (helyettük státuszváltás, pl. `torolve` vagy `visszateritve` alkalmazandó).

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
## Projektcsapat és feladatmegosztás

* **Apró Abigél** – *Backend,Frontend,Adatbázis*
* **Nagy Attila Ferenc** – *Backend,Frontend,Adatbázis*
