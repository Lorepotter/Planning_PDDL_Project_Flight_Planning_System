# Istanza 03 – Flight Planning System

## Versione Italiana

### Descrizione

15 città, 15 istanti temporali e circa 40 voli. Il viaggiatore parte da San Francisco e deve raggiungere Sydney, visitando New York, Los Angeles, Las Vegas e Tokyo. Mantiene la modellazione temporale della seconda istanza, aumentando città, tempi, voli e condizioni del goal.

### Modellazione PDDL

Il problema è suddiviso in due file:

- `3_Domain_Flight Planning System_terza istanza.pddl` – definisce il dominio ``airplane``, i predicati e le azioni disponibili.
- `3_Problem_Flight Planning System_terza istanza.pddl` – definisce gli oggetti, lo stato iniziale, i voli disponibili e il goal dell'istanza.

### Predicati principali

`current-position`, `town-visited`, `current-time`, `next-time`, `time-earlier-than`, `available-flight`.

### Azioni e responsabilità

`take-flight` supports non-consecutive departure/arrival times; `wait-time` advances one consecutive time interval.

### Stato iniziale e goal

La posizione iniziale e il tempo iniziale sono definiti nello stato `:init` di `3_Problem_Flight Planning System_terza istanza.pddl`. Il goal richiesto è:

```lisp
`current-position sydney`, with `town-visited` for `new-york`, `los-angeles`, `las-vegas` and `tokyo`.
```

### Struttura dell'istanza

- `3_Domain_Flight Planning System_terza istanza.pddl` – modello generale delle regole di pianificazione.
- `3_Problem_Flight Planning System_terza istanza.pddl` – dati specifici dell'istanza.

### Dipendenze e strumenti

L'istanza viene risolta tramite il planner ENHSP fornito dal docente (`enhsp25.jar`) oppure tramite la sua interfaccia grafica (`enhsp25-gui.jar`), presenti nella cartella principale della repository. È necessario un ambiente Java compatibile.

### Esecuzione

Dalla cartella principale della repository, avviare l'interfaccia grafica con:

```bash
java -jar enhsp25-gui.jar
```

In alternativa, eseguire il planner da terminale:

```bash
java -jar enhsp25.jar -o "Istanza_03/3_Domain_Flight Planning System_terza istanza.pddl" -f "Istanza_03/3_Problem_Flight Planning System_terza istanza.pddl" -s gbfs -h hadd
```

L'algoritmo GBFS (Greedy Best-First Search) utilizza l'euristica H-add, come descritto nella presentazione del progetto. I percorsi dei file possono essere adattati se il comando viene eseguito da una directory diversa.

### Risultato atteso

Il planner deve trovare una sequenza di azioni che soddisfi tutte le condizioni del goal rispettando disponibilità dei voli, posizione, tempi e gli eventuali vincoli specifici di questa istanza. La lunghezza del piano di riferimento riportata nella relazione è pari a 8 azioni.

---

## English Version

### Description

15 cities, 15 time points and about 40 flights. The traveller starts in San Francisco and must reach Sydney, visiting New York, Los Angeles, Las Vegas and Tokyo. It retains the temporal model of the second instance while increasing the cities, time points, flights and goal conditions.

### PDDL modelling

The problem is divided into two files:

- `3_Domain_Flight Planning System_terza istanza.pddl` – defines the ``airplane`` domain, predicates and available actions.
- `3_Problem_Flight Planning System_terza istanza.pddl` – defines the objects, initial state, available flights and the goal for this instance.

### Main predicates

`current-position`, `town-visited`, `current-time`, `next-time`, `time-earlier-than`, `available-flight`.

### Actions and responsibilities

`take-flight` supports non-consecutive departure/arrival times; `wait-time` advances one consecutive time interval.

### Initial state and goal

The initial position and time are defined in the `:init` section of `3_Problem_Flight Planning System_terza istanza.pddl`. The required goal is:

```lisp
`current-position sydney`, with `town-visited` for `new-york`, `los-angeles`, `las-vegas` and `tokyo`.
```

### Instance structure

- `3_Domain_Flight Planning System_terza istanza.pddl` – general model of the planning rules.
- `3_Problem_Flight Planning System_terza istanza.pddl` – data specific to this instance.

### Dependencies and tools

The instance is solved using the ENHSP planner supplied by the instructor (`enhsp25.jar`) or its graphical interface (`enhsp25-gui.jar`), both located in the repository root. A compatible Java environment is required.

### Running

From the repository root, start the graphical interface with:

```bash
java -jar enhsp25-gui.jar
```

Alternatively, run the planner from the command line:

```bash
java -jar enhsp25.jar -o "Istanza_03/3_Domain_Flight Planning System_terza istanza.pddl" -f "Istanza_03/3_Problem_Flight Planning System_terza istanza.pddl" -s gbfs -h hadd
```

The GBFS (Greedy Best-First Search) algorithm uses the H-add heuristic, as described in the project presentation. File paths can be adjusted when running the command from a different directory.

### Expected result

The planner must find a sequence of actions satisfying all goal conditions while respecting flight availability, position, time and any constraints specific to this instance. The reference plan length reported in the project report is 8 actions.
