<p align="center">
  <img src="docs/logo.png" width="160" alt="Emblema d'Onàlia">
</p>

<h1 align="center">Onàlia</h1>

<p align="center">
  <em>Descobreix nova música</em>
</p>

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
- Navegació independent entre les seccions de cançons i videoclips.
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

L'aplicació permet ordenar els resultats de les cerques
de cançons i videoclips segons tres criteris:

- Títol (A-Z).
- Durada (de menor a major).
- Data de publicació (de més recent a més antiga).

L'ordenació es realitza localment, sense generar noves
peticions a l'API, i es conserva el criteri seleccionat
entre cerques de cada pestanya.

### Pantalla de preferències

L'aplicació incorpora una pantalla de preferències que
permet personalitzar-ne l'aparença visual mitjançant
tres opcions:

- Sistema: adapta l'aparença a la configuració del dispositiu.
- Clar: manté l'aplicació en mode clar.
- Fosc: manté l'aplicació en mode fosc.

Els canvis s'apliquen de manera immediata a tota
l'aplicació i la preferència seleccionada es desa
localment, de manera que es conserva entre sessions.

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

La vista SettingsView permet configurar l'aparença de
l'aplicació. La preferència seleccionada es comparteix
amb ContentView mitjançant @AppStorage, que permet
emmagatzemar-la de manera persistent.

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
        ┌────────────────┼────────────────┐
        │                │                │
    SongsView        VideosView      SettingsView
        ↕                ↕                ↕
    SongStore        VideoStore       @AppStorage
        │                │
        └────────┬───────┘
                 │
            APIService
                 ↕
         iTunes Search API
```

Les seccions de cançons i videoclips disposen de
ViewModels independents i comparteixen el model de dades
i la capa de xarxa.

La pantalla de preferències gestiona la configuració
visual mitjançant @AppStorage, sense necessitat
d'accedir a l'API.


## Estructura del projecte

```text
ProjecteFinalCasPractic/
├── ProjecteFinalCasPractic.xcodeproj/
├── ProjecteFinalCasPractic/
│   ├── Assets.xcassets/
│   ├── Model/
│   │   ├── APIError.swift
│   │   ├── APIService.swift
│   │   ├── APIState.swift
│   │   ├── SortOption.swift
│   │   └── Track.swift
│   ├── View/
│   │   ├── ArtworkView.swift
│   │   ├── ContentView.swift
│   │   ├── SearchWelcomeView.swift
│   │   ├── SettingsView.swift
│   │   ├── SongDetailView.swift
│   │   ├── SongRowView.swift
│   │   ├── SongsView.swift
│   │   ├── VideoDetailView.swift
│   │   ├── VideoRowView.swift
│   │   └── VideosView.swift
│   ├── ViewModel/
│   │   ├── SongStore.swift
│   │   └── VideoStore.swift
│   ├── Utils/
│   │   ├── AppConstants.swift
│   │   ├── TrackFormatter.swift
│   │   └── TrackSorter.swift
│   └── ProjecteFinalCasPracticApp.swift
├── docs/
└── README.md
```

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
- Xcode 26.3.
- Simulador o dispositiu amb iOS 26.2 o posterior.
- Connexió a Internet per accedir a l'API d'iTunes.

### Passos d'instal·lació

1. Clonar el repositori o descarregar-lo en format ZIP. 
2. Obrir el fitxer `ProjecteFinalCasPractic.xcodeproj`
   amb Xcode.
3. Seleccionar un simulador d'iPhone.
4. Executar l'aplicació mitjançant el botó Run de Xcode.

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

## Captures de pantalla

### Cançons

| Pantalla inicial | Resultats de cerca | Detall |
|:---:|:---:|:---:|
| <img src="docs/home.png" width="220"> | <img src="docs/songs.png" width="220"> | <img src="docs/song_detail.png" width="220"> |

### Videoclips

| Resultats de cerca | Detall del videoclip |
| :---: | :---: |
| <img src="docs/videos.jpeg" width="220" alt="Llista de videoclips"> | <img src="docs/video_detail.png" width="220" alt="Detall del videoclip"> |

### Funcionalitats extra

| Ordenació de resultats | Pantalla de preferències |
| :---: | :---: |
| <img src="docs/sorting.png" width="220" alt="Menú d'ordenació"> | <img src="docs/settings.jpeg" width="220" alt="Pantalla de preferències"> |

### Adaptació visual

**Mode fosc**

<p align="left">
  <img src="docs/dark_mode.png" width="220" alt="Mode fosc">
</p>

**Orientació horitzontal**

<p align="left">
  <img src="docs/landscape.png" width="600" alt="Orientació horitzontal">
</p>

## Videotour

Vídeo demostratiu del funcionament de l'aplicació,
les funcionalitats extra, l'arquitectura del projecte
i els principals reptes tècnics del desenvolupament.

[Visualitza el videotour d'Onàlia](https://drive.google.com/file/d/1TlgYMucsCsaekB3_1Ck2JDtu553Hth7K/view?usp=drive_link)

## Autoria

Projecte desenvolupat per:

- Josep Antoni Folch Hidalgo
- Laia Batallé Extremera

**Assignatura:** Programació interactiva iOS  
**Titulació:** Grau d'Enginyeria Multimèdia  
**Centre:** La Salle  
**Curs acadèmic:** 2026-2027
