
# TESTIMI I PROJEKTIT

## 1. Hyrje

Testimi është një pjesë e rëndësishme
e projektit "Kantina e Shkollës".

Qëllimi i testimit është të kontrollohet
nëse faqja funksionon siç duhet dhe
nëse përdoruesit mund ta përdorin pa problem.

## 2. Testimi i faqes HTML

Gjatë testimit të HTML kontrollohen:

- Hapja e faqes në browser.
- Shfaqja e titujve.
- Funksionimi i navigacionit.
- Shfaqja e formularëve.
- Lidhja me CSS dhe JavaScript.

## 3. Testimi i CSS

Kontrollohen:

- Ngjyrat e faqes.
- Madhësitë e tekstit.
- Pozicionimi i elementeve.
- Pamja e kartelave të produkteve.
- Përshtatja në telefon.
- Përshtatja në kompjuter.

## 4. Testimi i JavaScript

Kontrollohen funksionet:

- Shfaqja e produkteve.
- Shtimi në shportë.
- Fshirja e produkteve.
- Llogaritja e totalit.
- Konfirmimi i porosisë.
- Ruajtja e porosive në localStorage.

## 5. Testimi i databazës

Databaza testohet në MySQL përmes
phpMyAdmin.

Kontrollohen tabelat:

- nxenesit
- kategorite
- produktet
- porosite
- detajet_porosise
- administratoret
- historiku_porosive

## 6. Rastet e testimit

| Nr. | Testimi | Rezultati i pritur |
|---|---|---|
| 1 | Hapja e faqes | Faqja hapet |
| 2 | Shfaqja e menusë | Produktet shfaqen |
| 3 | Shtimi në shportë | Produkti shtohet |
| 4 | Fshirja e produktit | Produkti largohet |
| 5 | Llogaritja e totalit | Totali llogaritet |
| 6 | Porosia pa emër | Shfaqet njoftimi |
| 7 | Porosia pa produkte | Shfaqet njoftimi |
| 8 | Konfirmimi i porosisë | Porosia regjistrohet |
| 9 | Kërkimi i produktit | Shfaqen rezultatet |
| 10 | Testimi i databazës | Tabelat lexohen |

## 7. Testimi i databazës me SQL

Për kontrollimin e produkteve përdoret:

```sql
SELECT * FROM produktet;
```

Për kontrollimin e nxënësve:

```sql
SELECT * FROM nxenesit;
```

Për kontrollimin e porosive:

```sql
SELECT * FROM porosite;
```

Për kontrollimin e kategorive:

```sql
SELECT * FROM kategorite;
```

## 8. Testimi në pajisje të ndryshme

Faqja testohet në:

- Google Chrome.
- Microsoft Edge.
- Mozilla Firefox.
- Telefon.
- Laptop.
- Kompjuter.

## 9. Përfundimi

Pas testimit kontrollohen gabimet dhe
bëhen përmirësimet e nevojshme.

Testimi ndihmon që projekti të jetë
më i qëndrueshëm, më i sigurt dhe
më i lehtë për përdorim.
