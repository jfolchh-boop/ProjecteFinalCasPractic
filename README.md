<p align="center">  <img src="docs/logo.png" width="160" alt="Emblema d'Onàlia"></p><h1 align="center">Onàlia</h1><p align="center">  <em>Descobreix nova música</em></p>

## Descripció

Onàlia és una aplicació iOS desenvolupada amb SwiftUI que
permet descobrir i explorar cançons i videoclips mitjançant
l'API pública d'iTunes.

L'aplicació permet cercar contingut musical, consultar-ne
la informació detallada i reproduir previsualitzacions
de videoclips.

El projecte s'ha desenvolupat com a cas pràctic de
l'assignatura Programació interactiva iOS del Grau
d'Enginyeria Multimèdia de La Salle, durant el curs
2026-2027.

## Funcionalitats principals

- Cerca de cançons i videoclips mitjançant l'API d'iTunes.
- Navegació independent entre les dues seccions de l'aplicació.
- Visualització dels resultats amb caràtula, títol i artista.
- Consulta de la informació detallada de cançons i videoclips.
- Reproducció de previsualitzacions de videoclips.
- Gestió dels estats de cerca, càrrega, absència de resultats
  i errors de connexió.
- Identitat visual pròpia.
- Adaptació a les orientacions vertical i horitzontal.
- Compatibilitat amb els modes clar i fosc.

## Funcionalitats extra

### Ordenació de resultats

L'aplicació permet ordenar els resultats segons tres criteris:

- Títol (A-Z).
- Durada (de menor a major).
- Data de publicació (de més recent a més antiga).

L'ordenació es realitza localment, sense generar noves
peticions a l'API, i es conserva el criteri seleccionat
entre cerques.

### Segona funcionalitat extra

> [!WARNING]
> **TODO:** Incorporar la descripció de la funcionalitat
> extra desenvolupada per en Josep.

## Arquitectura

L'aplicació segueix el patró d'arquitectura MVVM
(Model-View-ViewModel), amb una capa de xarxa independent.

Aquesta arquitectura permet separar les responsabilitats
del codi i facilita el manteniment i la reutilització
dels diferents components.

### Model

Defineix les estructures de dades de l'aplicació i permet
descodificar les respostes JSON de l'API d'iTunes mitjançant
el protocol Codable.

### View

Conté les vistes desenvolupades amb SwiftUI i s'encarrega
de presentar la informació i gestionar la interacció
amb l'usuari.

### ViewModel

Gestiona la lògica de l'aplicació, els estats de les cerques
i les dades que es mostren a les vistes.

S'han implementat dos ViewModels independents, SongStore
i VideoStore, mitjançant @Observable i accessibles des
de les vistes amb @Environment.

### APIService

Centralitza la comunicació amb l'API d'iTunes, la construcció
de les URL, les peticions asíncrones, la descodificació
de les respostes JSON i la gestió dels errors de xarxa.

### Recursos compartits

S'han creat components visuals i utilitats compartides
per evitar la duplicació de codi i mantenir la coherència
visual i funcional de l'aplicació.

### Esquema de l'arquitectura

```text
              ContentView
                   │
        ┌──────────┴──────────┐
        │                     │
    SongsView             VideosView
        ↕                     ↕
    SongStore             VideoStore
        │                     │
        └──────────┬──────────┘
                   │
              APIService
                   ↕
           iTunes Search API
```

## Estructura del projecte

> [!WARNING]
> **TODO:** Incorporar l'estructura definitiva de carpetes
> i fitxers del projecte.

## Tecnologies utilitzades

| Tecnologia | Ús |
|---|---|
| Swift | Llenguatge de programació. |
| SwiftUI | Desenvolupament de la interfície d'usuari. |
| Observation | Gestió dels ViewModels amb @Observable. |
| Foundation | Peticions de xarxa, tractament de dades i format de la informació. |
| AVKit i AVFoundation | Reproducció de videoclips. |
| iTunes Search API | Obtenció de dades de cançons i videoclips. |
| Xcode | Entorn de desenvolupament. |
| Git | Sistema de control de versions. |
| GitHub | Allotjament del repositori remot i treball col·laboratiu. |

L'aplicació utilitza les eines i els frameworks natius
d'Apple, sense dependències externes.

## Instal·lació i execució

### Requisits

- Ordinador amb macOS.
- Xcode.
- Simulador d'iOS o dispositiu iOS compatible.
- Connexió a Internet per accedir a l'API d'iTunes.

> [!WARNING]
> **TODO:** Especificar la versió mínima d'iOS i la versió
> de Xcode utilitzada durant el desenvolupament.

### Passos d'instal·lació

1. Clonar el repositori o descarregar-lo en format ZIP. 
2. Obrir el fitxer `ProjecteFinalCasPractic.xcodeproj`
   amb Xcode.
4. Seleccionar un simulador d'iPhone.
5. Executar l'aplicació mitjançant el botó Run de Xcode.

No cal instal·lar dependències externes ni configurar
cap clau d'accés a l'API.

### Clonació del repositori des del Terminal

```bash
git clone https://github.com/jfolchh-boop/ProjecteFinalCasPractic.git
```

## Identitat visual

Onàlia disposa d'una identitat visual pròpia inspirada
en la descoberta musical, amb un logotip que combina
una brúixola i una ona sonora.

La paleta cromàtica corporativa combina tons violetes
i magentes, adaptats als modes clar i fosc.

## Captures de pantalla### Cançons| Pantalla inicial | Resultats de cerca | Detall ||:---:|:---:|:---:|| <img src="docs/home.png" width="220"> | <img src="docs/songs.png" width="220"> | <img src="docs/song_detail.png" width="220"> |### Videoclips| Resultats de cerca | Detall i reproducció ||:---:|:---:|| <img src="docs/video_detail.png" width="220">

> [!WARNING]> **TODO:** Incorporar la captura dels resultats de cerca> de videoclips amb el selector d'ordenació implementat.### Ordenació i mode fosc| Menú d'ordenació | Dark Mode ||:---:|:---:|| <img src="docs/sorting.png" width="220"> | <img src="docs/dark_mode.png" width="220"> |### Orientació horitzontal<p align="center">  <img src="docs/landscape.png" width="600"></p>

## Videotour

Vídeo de presentació d'Onàlia, en què es mostra el
funcionament de l'aplicació, les funcionalitats extra,
l'arquitectura del projecte i els principals reptes
tècnics del desenvolupament.

> [!WARNING]
> **TODO:** Incorporar l'enllaç al videotour.

## Autoria

Projecte desenvolupat per:

- Josep Antoni Folch Hidalgo
- Laia Batallé Extremera

**Assignatura:** Programació interactiva iOS  
**Titulació:** Grau d'Enginyeria Multimèdia  
**Centre:** La Salle  
**Curs acadèmic:** 2026-2027
