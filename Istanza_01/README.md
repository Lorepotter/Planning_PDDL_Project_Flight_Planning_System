# Istanza 01 – Flight Planning System

## Versione Italiana

### Descrizione

10 città e 10 istanti temporali. Il viaggiatore parte da Milano e deve raggiungere Palermo, avendo visitato Parigi e Madrid. I voli possono collegare solo istanti consecutivi; l’attesa avanza di un solo intervallo tramite `next-time`.

### Modellazione PDDL

Il problema è suddiviso in due file:

- `1_Domain_Flight Planning System_prima istanza.pddl` – definisce il dominio ``flights``, i predicati e le azioni disponibili.
- `1_Problem_Flight Planning System_prima istanza.pddl` – definisce gli oggetti, lo stato iniziale, i voli disponibili e il goal dell'istanza.

### Predicati principali

`current-position`, `town-visited`, `current-time`, `next-time`, `available-flight`.

### Azioni e responsabilità

`take-flight` (requires the current city/time, a matching flight and consecutive times); `wait-time` (advances to the next time point).

### Stato iniziale e goal

La posizione iniziale e il tempo iniziale sono definiti nello stato `:init` di `1_Problem_Flight Planning System_prima istanza.pddl`. Il goal richiesto è:

```lisp
`current-position palermo`, `town-visited parigi`, `town-visited madrid`.
```

### Struttura dell'istanza

- `1_Domain_Flight Planning System_prima istanza.pddl` – modello generale delle regole di pianificazione.
- `1_Problem_Flight Planning System_prima istanza.pddl` – dati specifici dell'istanza.

### Dipendenze e strumenti

L'istanza viene risolta tramite il planner ENHSP fornito dal docente (`enhsp25.jar`) oppure tramite la sua interfaccia grafica (`enhsp25-gui.jar`), presenti nella cartella principale della repository. È necessario un ambiente Java compatibile.

### Esecuzione

Dalla cartella principale della repository, avviare l'interfaccia grafica con:

```bash
java -jar enhsp25-gui.jar
```

In alternativa, eseguire il planner da terminale:

```bash
java -jar enhsp25.jar -o "Istanza_01/1_Domain_Flight Planning System_prima istanza.pddl" -f "Istanza_01/1_Problem_Flight Planning System_prima istanza.pddl" -s gbfs -h hadd
```

L'algoritmo GBFS (Greedy Best-First Search) utilizza l'euristica H-add, come descritto nella presentazione del progetto. I percorsi dei file possono essere adattati se il comando viene eseguito da una directory diversa.

### Risultato atteso

Il planner deve trovare una sequenza di azioni che soddisfi tutte le condizioni del goal rispettando disponibilità dei voli, posizione, tempi e gli eventuali vincoli specifici di questa istanza. La lunghezza del piano di riferimento riportata nella relazione è pari a 5 azioni.

---

## English Version

### Description

10 cities and 10 time points. The traveller starts in Milan and must reach Palermo, having visited Paris and Madrid. Flights can connect only consecutive time points; waiting advances by one interval through `next-time`.

### PDDL modelling

The problem is divided into two files:

- `1_Domain_Flight Planning System_prima istanza.pddl` – defines the ``flights`` domain, predicates and available actions.
- `1_Problem_Flight Planning System_prima istanza.pddl` – defines the objects, initial state, available flights and the goal for this instance.

### Main predicates

`current-position`, `town-visited`, `current-time`, `next-time`, `available-flight`.

### Actions and responsibilities

`take-flight` (requires the current city/time, a matching flight and consecutive times); `wait-time` (advances to the next time point).

### Initial state and goal

The initial position and time are defined in the `:init` section of `1_Problem_Flight Planning System_prima istanza.pddl`. The required goal is:

```lisp
`current-position palermo`, `town-visited parigi`, `town-visited madrid`.
```

### Instance structure

- `1_Domain_Flight Planning System_prima istanza.pddl` – general model of the planning rules.
- `1_Problem_Flight Planning System_prima istanza.pddl` – data specific to this instance.

### Dependencies and tools

The instance is solved using the ENHSP planner supplied by the instructor (`enhsp25.jar`) or its graphical interface (`enhsp25-gui.jar`), both located in the repository root. A compatible Java environment is required.

### Running

From the repository root, start the graphical interface with:

```bash
java -jar enhsp25-gui.jar
```

Alternatively, run the planner from the command line:

```bash
java -jar enhsp25.jar -o "Istanza_01/1_Domain_Flight Planning System_prima istanza.pddl" -f "Istanza_01/1_Problem_Flight Planning System_prima istanza.pddl" -s gbfs -h hadd
```

The GBFS (Greedy Best-First Search) algorithm uses the H-add heuristic, as described in the project presentation. File paths can be adjusted when running the command from a different directory.

### Expected result

The planner must find a sequence of actions satisfying all goal conditions while respecting flight availability, position, time and any constraints specific to this instance. The reference plan length reported in the project report is 5 actions.
