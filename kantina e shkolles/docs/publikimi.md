
# PUBLIKIMI I PROJEKTIT

## 1. Hyrje

Publikimi i projektit bëhet përmes platformës
GitHub, ku ruhen dhe menaxhohen skedarët
e projektit.

Projekti quhet:

Kantina-e-Shkolles

## 2. Përgatitja e projektit

Para publikimit kontrollohen skedarët:

- index.html
- style.css
- script.js
- skema.sql
- seed.sql
- teste.sql
- bazat.md
- dizajnimi.md
- publikimi.md
- testimi.md

## 3. Krijimi i Repository në GitHub

Hapat për krijimin e repository:

1. Hapet faqja https://github.com
2. Kyçemi në llogarinë tonë.
3. Klikojmë New Repository.
4. Shkruajmë emrin Kantina-e-Shkolles.
5. Zgjedhim Public ose Private.
6. Klikojmë Create Repository.

## 4. Ngarkimi i skedarëve

Pasi të krijohet repository:

1. Klikojmë Add File.
2. Zgjedhim Upload Files.
3. Përzgjedhim skedarët e projektit.
4. Klikojmë Commit Changes.

## 5. Publikimi përmes Git

Në Visual Studio Code hapim terminalin
dhe shkruajmë:

```bash
git init
git add .
git commit -m "Projekti Kantina e Shkolles"
git branch -M main
git remote add origin LINKU_I_REPOSITORY
git push -u origin main
```

Në vend të LINKU_I_REPOSITORY vendoset
adresa reale e repository në GitHub.

## 6. GitHub Pages

Për publikimin e pjesës statike të faqes:

1. Hapim repository në GitHub.
2. Klikojmë Settings.
3. Zgjedhim Pages.
4. Te Build and Deployment zgjedhim Deploy from a branch.
5. Zgjedhim branch main.
6. Zgjedhim folderin /root.
7. Klikojmë Save.

Pas publikimit GitHub jep adresën e faqes.

## 7. Përfundimi

Përmes GitHub projekti mund të ruhet,
të ndahet me persona të tjerë dhe të
shikohet online.

Shënim: GitHub Pages publikon HTML, CSS
dhe JavaScript statik. Nuk ekzekuton
direkt MySQL ose backend-in e aplikacionit.
