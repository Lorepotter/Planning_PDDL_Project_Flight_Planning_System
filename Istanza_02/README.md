# Istanza 02 – Flight Planning System

## Versione Italiana

### Descrizione

9 città e 10 istanti temporali, con 20 voli disponibili. Partenza da Milano; destinazione Singapore, con visita obbligatoria a Londra e Dubai. Viene introdotto `time-earlier-than` per consentire voli il cui arrivo è successivo, non necessariamente immediatamente consecutivo, alla partenza.

### Modellazione PDDL

Il problema è suddiviso in due file:

- `2_Domain_Flight Planning System_seconda istanza.pddl` – definisce il dominio ``plane``, i predicati e le azioni disponibili.
- `2_Problem_Flight Planning System_seconda istanza.pddl` – definisce gli oggetti, lo stato iniziale, i voli disponibili e il goal dell'istanza.

### Predicati principali

`current-position`, `town-visited`, `current-time`, `next-time`, `time-earlier-than`, `available-flight`.

### Azioni e responsabilità

`take-flight` uses `time-earlier-than` to validate the departure/arrival interval; `wait-time` still advances through consecutive time points using `next-time`.

### Stato iniziale e goal

La posizione iniziale e il tempo iniziale sono definiti nello stato `:init` di `2_Problem_Flight Planning System_seconda istanza.pddl`. Il goal richiesto è:

```lisp
`current-position singapore`, `town-visited londra`, `town-visited dubai`.
```

### Struttura dell'istanza

- `2_Domain_Flight Planning System_seconda istanza.pddl` – modello generale delle regole di pianificazione.
- `2_Problem_Flight Planning System_seconda istanza.pddl` – dati specifici dell'istanza.

### Dipendenze e strumenti

L'istanza viene risolta tramite il planner ENHSP fornito dal docente (`enhsp25.jar`) oppure tramite la sua interfaccia grafica (`enhsp25-gui.jar`), presenti nella cartella principale della repository. È necessario un ambiente Java compatibile.

### Esecuzione

Dalla cartella principale della repository, avviare l'interfaccia grafica con:

```bash
java -jar enhsp25-gui.jar
```

In alternativa, eseguire il planner da terminale:

```bash
java -jar enhsp25.jar -o "Istanza_02/2_Domain_Flight Planning System_seconda istanza.pddl" -f "Istanza_02/2_Problem_Flight Planning System_seconda istanza.pddl" -s gbfs -h hadd
```

L'algoritmo GBFS (Greedy Best-First Search) utilizza l'euristica H-add, come descritto nella presentazione del progetto. I percorsi dei file possono essere adattati se il comando viene eseguito da una directory diversa.

### Risultato atteso

Il planner deve trovare una sequenza di azioni che soddisfi tutte le condizioni del goal rispettando disponibilità dei voli, posizione, tempi e gli eventuali vincoli specifici di questa istanza. La lunghezza del piano di riferimento riportata nella relazione è pari a 5 azioni.

---

## English Version

### Description

9 cities and 10 time points, with 20 available flights. The traveller starts in Milan; the destination is Singapore, with mandatory visits to London and Dubai. `time-earlier-than` is introduced to allow flights whose arrival is later than, but not necessarily immediately after, their departure.

### PDDL modelling

The problem is divided into two files:

- `2_Domain_Flight Planning System_seconda istanza.pddl` – defines the ``plane`` domain, predicates and available actions.
- `2_Problem_Flight Planning System_seconda istanza.pddl` – defines the objects, initial state, available flights and the goal for this instance.

### Main predicates

`current-position`, `town-visited`, `current-time`, `next-time`, `time-earlier-than`, `available-flight`.

### Actions and responsibilities

`take-flight` uses `time-earlier-than` to validate the departure/arrival interval; `wait-time` still advances through consecutive time points using `next-time`.

### Initial state and goal

The initial position and time are defined in the `:init` section of `2_Problem_Flight Planning System_seconda istanza.pddl`. The required goal is:

```lisp
`current-position singapore`, `town-visited londra`, `town-visited dubai`.
```

### Instance structure

- `2_Domain_Flight Planning System_seconda istanza.pddl` – general model of the planning rules.
- `2_Problem_Flight Planning System_seconda istanza.pddl` – data specific to this instance.

### Dependencies and tools

The instance is solved using the ENHSP planner supplied by the instructor (`enhsp25.jar`) or its graphical interface (`enhsp25-gui.jar`), both located in the repository root. A compatible Java environment is required.

### Running

From the repository root, start the graphical interface with:

```bash
java -jar enhsp25-gui.jar
```

Alternatively, run the planner from the command line:

```bash
java -jar enhsp25.jar -o "Istanza_02/2_Domain_Flight Planning System_seconda istanza.pddl" -f "Istanza_02/2_Problem_Flight Planning System_seconda istanza.pddl" -s gbfs -h hadd
```

The GBFS (Greedy Best-First Search) algorithm uses the H-add heuristic, as described in the project presentation. File paths can be adjusted when running the command from a different directory.

### Expected result

The planner must find a sequence of actions satisfying all goal conditions while respecting flight availability, position, time and any constraints specific to this instance. The reference plan length reported in the project report is 5 actions.
