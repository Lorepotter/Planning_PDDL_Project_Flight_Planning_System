# Planning_PDDL_Project_Flight_Planning_System

## Versione Italiana

### Sistemi Intelligenti – Pianificazione Automatica in PDDL per Trovare una Sequenza di Voli

### Descrizione

Questa repository contiene il progetto **Flight Planning System**, realizzato nell'ambito dell'insegnamento universitario di **Sistemi Intelligenti**. Il progetto affronta un problema di pianificazione automatica: determinare una sequenza di voli che consenta a un viaggiatore di partire da una città, raggiungere una destinazione e visitare eventuali città intermedie, rispettando la disponibilità dei voli e le coincidenze temporali.

Il problema è modellato in **PDDL** e risolto mediante il planner **ENHSP** fornito dal docente. La repository include cinque istanze progressive, i file del planner e la relativa interfaccia grafica.

### Informazioni sul corso

- **Università:** Università degli Studi di Brescia (UniBS)
- **Corso di laurea:** Ingegneria delle Tecnologie per l'Impresa Digitale
- **Insegnamento:** Sistemi Intelligenti
- **Anno accademico:** 2025/2026
- **Periodo:** Terzo Anno – Secondo Semestre
- **Linguaggio:** PDDL (Planning Domain Definition Language)
- **Ambiente di sviluppo:** Visual Studio Code

### Struttura della repository

La repository è organizzata in cinque cartelle, una per ciascuna istanza del problema. Ogni cartella contiene un file Domain e un file Problem PDDL, entrambi nominati con numero e descrizione dell’istanza, oltre al README bilingue.

```text
Planning_PDDL_Project_Flight_Planning_System/
├── README.md
├── .gitignore
├── enhsp25.jar
├── enhsp25-gui.jar
├── Istanza_01/
│   ├── 1_Domain_Flight Planning System_prima istanza.pddl
│   ├── 1_Problem_Flight Planning System_prima istanza.pddl
│   └── README.md
├── Istanza_02/
│   ├── 2_Domain_Flight Planning System_seconda istanza.pddl
│   ├── 2_Problem_Flight Planning System_seconda istanza.pddl
│   └── README.md
├── Istanza_03/
│   ├── 3_Domain_Flight Planning System_terza istanza.pddl
│   ├── 3_Problem_Flight Planning System_terza istanza.pddl
│   └── README.md
├── Istanza_04/
│   ├── 4_Domain_Flight Planning System_quarta istanza.pddl
│   ├── 4_Problem_Flight Planning System_quarta istanza.pddl
│   └── README.md
└── Istanza_05/
│     ├── 5_Domain_Flight Planning System_quinta istanza.pddl
│     ├── 5_Problem_Flight Planning System_quinta istanza.pddl
│     └── README.md
```

### Elenco delle istanze

| Istanza | Descrizione | File e documentazione |
|---|---|---|
| 01 | [Modello base con voli e coincidenze consecutive](Istanza_01/README.md) | [Domain](Istanza_01/1_Domain_Flight%20Planning%20System_prima%20istanza.pddl) · [Problem](Istanza_01/1_Problem_Flight%20Planning%20System_prima%20istanza.pddl) |
| 02 | [Voli con intervalli temporali non consecutivi](Istanza_02/README.md) | [Domain](Istanza_02/2_Domain_Flight%20Planning%20System_seconda%20istanza.pddl) · [Problem](Istanza_02/2_Problem_Flight%20Planning%20System_seconda%20istanza.pddl) |
| 03 | [Aumento del numero di città, tempi e voli](Istanza_03/README.md) | [Domain](Istanza_03/3_Domain_Flight%20Planning%20System_terza%20istanza.pddl) · [Problem](Istanza_03/3_Problem_Flight%20Planning%20System_terza%20istanza.pddl) |
| 04 | [Aeroporti chiusi e vincolo sull'orario di arrivo](Istanza_04/README.md) | [Domain](Istanza_04/4_Domain_Flight%20Planning%20System_quarta%20istanza.pddl) · [Problem](Istanza_04/4_Problem_Flight%20Planning%20System_quarta%20istanza.pddl) |
| 05 | [Limitazione delle attese tramite slot](Istanza_05/README.md) | [Domain](Istanza_05/5_Domain_Flight%20Planning%20System_quinta%20istanza.pddl) · [Problem](Istanza_05/5_Problem_Flight%20Planning%20System_quinta%20istanza.pddl) |

### Evoluzione della modellazione

- **Prima istanza:** modello essenziale con voli tra istanti consecutivi e azione di attesa che avanza di un intervallo.
- **Seconda istanza:** introduce `time-earlier-than`, consentendo voli con intervalli temporali non necessariamente consecutivi.
- **Terza istanza:** aumenta la dimensione del problema, includendo più città, istanti temporali e voli, oltre a un goal con più città da visitare.
- **Quarta istanza:** introduce il predicato `airport-closed` e un vincolo sul tempo di arrivo a destinazione.
- **Quinta istanza:** introduce `wait-slot`; ogni attesa consuma uno slot, limitando il numero massimo di azioni `wait-time` eseguibili.

### Modellazione PDDL

Ogni istanza è descritta da due file:

- **Domain (file con prefisso `_Domain_`):** contiene i predicati e le azioni che definiscono le regole generali del problema.
- **Problem (file con prefisso `_Problem_`):** contiene gli oggetti, lo stato iniziale, i voli disponibili e le condizioni del goal per la specifica istanza.

Le azioni fondamentali sono `take-flight`, che aggiorna posizione e tempo in seguito a un volo, e `wait-time`, che consente di avanzare nel tempo. Le istanze successive aggiungono progressivamente ulteriori vincoli.

### Ambiente di sviluppo e strumenti

Il progetto è stato sviluppato utilizzando **Visual Studio Code (VS Code)** come ambiente di sviluppo principale.

Per la scrittura e la modifica dei file PDDL è stata installata in VS Code l'estensione **PDDL**, pubblicata da `jan-dolejsi`, versione **2.28.22** (`jan-dolejsi.pddl@2.28.22`). L'estensione fornisce il supporto alla sintassi PDDL durante la modifica dei file.

Per eseguire i planner ENHSP forniti dal docente (`enhsp25.jar` e `enhsp25-gui.jar`) è stato installato **Eclipse Adoptium Temurin OpenJDK 17.0.18+8**, versione a 64 bit. Si tratta di un **JDK (Java Development Kit)** e non del solo JRE: la presenza del compilatore `javac` versione 17.0.18 e del relativo eseguibile conferma l'installazione del kit di sviluppo.

Java è installato a livello di sistema ed è accessibile dal terminale integrato di VS Code tramite il `PATH`. VS Code viene quindi utilizzato come ambiente di sviluppo e terminale, mentre Java è installato separatamente nel sistema operativo.

Le versioni sono state verificate con i comandi `java -version` e `javac -version`. I comandi utilizzati per avviare i planner sono i seguenti.

**Verifica dell'installazione di Java:**

```bash
java -version
```

**Avvio dell'interfaccia grafica (GUI):**

```bash
java -jar enhsp25-gui.jar
```

**Esecuzione del planner da riga di comando (CLI), utilizzando la prima istanza:**

```bash
java -jar enhsp25.jar -o "Istanza_01/1_Domain_Flight Planning System_prima istanza.pddl" -f "Istanza_01/1_Problem_Flight Planning System_prima istanza.pddl" -s gbfs -h hadd
```

Nel comando CLI: `-o` identifica il file Domain, `-f` identifica il file Problem, `-s gbfs` seleziona la strategia di ricerca GBFS e `-h hadd` seleziona l'euristica H-add. Per eseguire un'altra istanza è sufficiente sostituire i percorsi con quelli dei file presenti nella relativa cartella. I percorsi sono racchiusi tra virgolette perché i nomi dei file contengono spazi.

### Planner, algoritmi e strumenti

- **ENHSP (`enhsp25.jar`):** planner da riga di comando fornito dal docente.
- **ENHSP GUI (`enhsp25-gui.jar`):** interfaccia grafica fornita dal docente per caricare i file PDDL e avviare la pianificazione.
- **PDDL:** linguaggio utilizzato per descrivere dominio e problema.
- **Java:** Eclipse Adoptium Temurin OpenJDK 17.0.18+8 (64 bit), utilizzato per eseguire i file JAR.
- **GBFS (Greedy Best-First Search):** algoritmo di ricerca utilizzato nell'analisi del progetto.
- **H-add:** euristica additiva utilizzata insieme a GBFS.

I due file JAR sono inclusi nell'archivio e vengono mantenuti come forniti dal docente.

### Avvio dell'interfaccia grafica

È necessario avere Java installato e disponibile nel `PATH`. Aprire un terminale nella cartella principale della repository ed eseguire:

```bash
java -jar enhsp25-gui.jar
```

Dall’interfaccia grafica selezionare il file Domain e il corrispondente file Problem della cartella dell’istanza da risolvere, quindi configurare ed eseguire la ricerca.

L'interfaccia grafica richiede un ambiente desktop con supporto grafico.

### Esecuzione da riga di comando

Per eseguire, ad esempio, la prima istanza con GBFS e H-add:

```bash
java -jar enhsp25.jar -o "Istanza_01/1_Domain_Flight Planning System_prima istanza.pddl" -f "Istanza_01/1_Problem_Flight Planning System_prima istanza.pddl" -s gbfs -h hadd
```

Per risolvere un'altra istanza, utilizzare i corrispondenti file Domain e Problem presenti nella relativa cartella. Poiché i nomi contengono spazi, racchiudere sempre i percorsi tra virgolette. Il planner stampa il piano trovato e le statistiche della ricerca nel terminale.

### Risultati sperimentali riportati

La relazione di progetto riporta i seguenti valori di riferimento per le cinque istanze:

| Istanza | Lunghezza piano | Tempo (ms) | Nodi espansi | Stati valutati | Dead ends | Distanza iniziale<br>H-add |
|---|---:|---:|---:|---:|---:|---:|
| 01 | 5 | 5 | 6 | 6 | 5 | 14.0 |
| 02 | 5 | 18 | 7 | 7 | 6 | 6.0 |
| 03 | 8 | 27 | 9 | 10 | 7 | 40.0 |
| 04 | 9 | 58 | 11 | 11 | 10 | 53.0 |
| 05 | 9 | 37 | 12 | 15 | 13 | 53.0 |

I tempi riportati sono quelli misurati durante le prove descritte nella relazione e possono variare in esecuzioni successive in funzione dell'ambiente e delle condizioni di esecuzione. Le statistiche sono riportate come riferimento sperimentale, non come garanzia di identici risultati su ogni macchina.

#### Nota sulla cronologia dei commit
La cronologia del repository è organizzata in un unico commit, denominato Initial Commit PDDL Project Flight Planning System, che contiene la versione completa e definitiva del progetto, inclusi tutti i file PDDL Domain e Problem relativi alle cinque istanze del Flight Planning System, i file del planner ENHSP e della relativa interfaccia grafica, la documentazione generale e i README specifici di ciascuna istanza. Eventuali modifiche future al repository saranno registrate attraverso nuovi commit dedicati, ciascuno identificato da un messaggio descrittivo che ne indichi chiaramente il contenuto e le modifiche apportate.

---

## English Version

### Intelligent Systems – Automated Planning in PDDL to Find a Sequence of Flights

### Description

This repository contains the **Flight Planning System** project, developed for the university course **Intelligent Systems**. The project addresses an automated planning problem: finding a sequence of flights that allows a traveller to depart from a city, reach a destination and visit any required intermediate cities while respecting flight availability and temporal connections.

The problem is modelled in **PDDL** and solved using the **ENHSP** planner supplied by the instructor. The repository includes five progressively more complex instances, the planner files and its graphical interface.

### Course information

- **University:** University of Brescia (UniBS)
- **Degree programme:** Digital Business Technologies Engineering
- **Course:** Intelligent Systems
- **Academic year:** 2025/2026
- **Period:** Third year – Second semester
- **Language:** PDDL (Planning Domain Definition Language)
- **Development environment:** Visual Studio Code

### Repository structure

The repository is organized into five folders, one for each problem instance. Each folder contains a specifically named Domain PDDL file, a specifically named Problem PDDL file and a bilingual README. The filenames identify the instance number and its descriptive name.

```text
Planning_PDDL_Project_Flight_Planning_System/
├── README.md
├── .gitignore
├── enhsp25.jar
├── enhsp25-gui.jar
├── Istanza_01/
│   ├── 1_Domain_Flight Planning System_prima istanza.pddl
│   ├── 1_Problem_Flight Planning System_prima istanza.pddl
│   └── README.md
├── Istanza_02/
│   ├── 2_Domain_Flight Planning System_seconda istanza.pddl
│   ├── 2_Problem_Flight Planning System_seconda istanza.pddl
│   └── README.md
├── Istanza_03/
│   ├── 3_Domain_Flight Planning System_terza istanza.pddl
│   ├── 3_Problem_Flight Planning System_terza istanza.pddl
│   └── README.md
├── Istanza_04/
│   ├── 4_Domain_Flight Planning System_quarta istanza.pddl
│   ├── 4_Problem_Flight Planning System_quarta istanza.pddl
│   └── README.md
└── Istanza_05/
│  ├── 5_Domain_Flight Planning System_quinta istanza.pddl
│    ├── 5_Problem_Flight Planning System_quinta istanza.pddl
│     └── README.md
```

### Instance list

| Instance | Description | Files and documentation |
|---|---|---|
| 01 | [Basic model with consecutive flights and connections](Istanza_01/README.md) | [Domain](Istanza_01/1_Domain_Flight%20Planning%20System_prima%20istanza.pddl) · [Problem](Istanza_01/1_Problem_Flight%20Planning%20System_prima%20istanza.pddl) |
| 02 | [Flights with non-consecutive time intervals](Istanza_02/README.md) | [Domain](Istanza_02/2_Domain_Flight%20Planning%20System_seconda%20istanza.pddl) · [Problem](Istanza_02/2_Problem_Flight%20Planning%20System_seconda%20istanza.pddl) |
| 03 | [Larger number of cities, time points and flights](Istanza_03/README.md) | [Domain](Istanza_03/3_Domain_Flight%20Planning%20System_terza%20istanza.pddl) · [Problem](Istanza_03/3_Problem_Flight%20Planning%20System_terza%20istanza.pddl) |
| 04 | [Airport closures and arrival-time constraint](Istanza_04/README.md) | [Domain](Istanza_04/4_Domain_Flight%20Planning%20System_quarta%20istanza.pddl) · [Problem](Istanza_04/4_Problem_Flight%20Planning%20System_quarta%20istanza.pddl) |
| 05 | [Limiting waits through slots](Istanza_05/README.md) | [Domain](Istanza_05/5_Domain_Flight%20Planning%20System_quinta%20istanza.pddl) · [Problem](Istanza_05/5_Problem_Flight%20Planning%20System_quinta%20istanza.pddl) |

### Evolution of the model

- **First instance:** a basic model with flights between consecutive time points and a waiting action that advances by one interval.
- **Second instance:** introduces `time-earlier-than`, allowing flights with non-consecutive time intervals.
- **Third instance:** increases problem size with more cities, time points and flights, as well as a goal requiring visits to multiple cities.
- **Fourth instance:** introduces the `airport-closed` predicate and a constraint on the arrival time at the destination.
- **Fifth instance:** introduces `wait-slot`; each waiting action consumes one slot, limiting the maximum number of `wait-time` actions.

### PDDL modelling

Each instance is described by two files:

- **Domain (file con prefisso `_Domain_`):** contains predicates and actions defining the general problem rules.
- **Problem (file con prefisso `_Problem_`):** contains objects, the initial state, available flights and goal conditions for the specific instance.

The main actions are `take-flight`, which updates the traveller's position and time after a flight, and `wait-time`, which advances time. Later instances progressively introduce additional constraints.

### Development environment and tools

The project was developed using **Visual Studio Code (VS Code)** as the main development environment.

The **PDDL** extension, published by `jan-dolejsi`, version **2.28.22** (`jan-dolejsi.pddl@2.28.22`), was installed in VS Code to write and edit PDDL files, providing language-specific syntax support.

To run the ENHSP planners supplied by the instructor (`enhsp25.jar` and `enhsp25-gui.jar`), **Eclipse Adoptium Temurin OpenJDK 17.0.18+8 (64-bit)** was installed. This is a **JDK (Java Development Kit)**, not just a JRE: the presence of the `javac` compiler, version 17.0.18, confirms that the development kit is installed.

Java is installed at system level and is available from the VS Code integrated terminal through the system `PATH`. VS Code is therefore used as the development environment and terminal, while Java is installed separately on the operating system.

The installed versions were checked using `java -version` and `javac -version`. The following commands were used to launch the planners.

**Checking the Java installation:**

```bash
java -version
```

**Launching the graphical user interface (GUI):**

```bash
java -jar enhsp25-gui.jar
```

**Running the command-line planner (CLI) with the first instance:**

```bash
java -jar enhsp25.jar -o "Istanza_01/1_Domain_Flight Planning System_prima istanza.pddl" -f "Istanza_01/1_Problem_Flight Planning System_prima istanza.pddl" -s gbfs -h hadd
```

In the CLI command, `-o` specifies the Domain file, `-f` specifies the Problem file, `-s gbfs` selects the GBFS search strategy, and `-h hadd` selects the H-add heuristic. To run another instance, replace the paths with those of the files in the corresponding folder. The paths are enclosed in quotation marks because the filenames contain spaces.

### Planner, algorithms and tools

- **ENHSP (`enhsp25.jar`):** command-line planner supplied by the instructor.
- **ENHSP GUI (`enhsp25-gui.jar`):** graphical interface supplied by the instructor to load PDDL files and run planning.
- **PDDL:** language used to describe the domain and problem.
- **Java:** Eclipse Adoptium Temurin OpenJDK 17.0.18+8 (64-bit), used to run the JAR files.
- **GBFS (Greedy Best-First Search):** search algorithm used in the project analysis.
- **H-add:** additive heuristic used with GBFS.

Both JAR files are included in the archive and retained as supplied by the instructor.

### Starting the graphical interface

Java must be installed and available in the `PATH`. Open a terminal in the repository root and run:

```bash
java -jar enhsp25-gui.jar
```

In the graphical interface, select the Domain file and its matching Problem file from the instance folder, then configure and run the search.

The graphical interface requires a desktop environment with graphical support.

### Command-line execution

For example, to run the first instance using GBFS and H-add:

```bash
java -jar enhsp25.jar -o "Istanza_01/1_Domain_Flight Planning System_prima istanza.pddl" -f "Istanza_01/1_Problem_Flight Planning System_prima istanza.pddl" -s gbfs -h hadd
```

To solve another instance, use the corresponding Domain and Problem files in its folder. Since the filenames contain spaces, always enclose the paths in quotation marks. The planner prints the resulting plan and search statistics in the terminal.

### Reported experimental results

The project report provides the following reference values for the five instances:

| Instance | Plan length | Time (ms) | Expanded nodes | Evaluated states | Dead ends | Initial H-add distance |
|---|---:|---:|---:|---:|---:|---:|
| 01 | 5 | 5 | 6 | 6 | 5 | 14.0 |
| 02 | 5 | 18 | 7 | 7 | 6 | 6.0 |
| 03 | 8 | 27 | 9 | 10 | 7 | 40.0 |
| 04 | 9 | 58 | 11 | 11 | 10 | 53.0 |
| 05 | 9 | 37 | 12 | 15 | 13 | 53.0 |

The reported times are those measured in the experiments described in the project report. They may vary in subsequent runs depending on the environment and execution conditions. These statistics are experimental references, not a guarantee of identical results on every machine.

#### Note on the commit history
The repository history consists of a single commit, named Initial Commit PDDL Project Flight Planning System, which contains the complete and final version of the project, including all PDDL Domain and Problem files for the five Flight Planning System instances, the ENHSP planner files and its graphical interface, the general documentation, and the individual README files for each instance. Any future changes to the repository will be recorded through additional dedicated commits, each identified by a descriptive commit message clearly indicating its content and the modifications made.