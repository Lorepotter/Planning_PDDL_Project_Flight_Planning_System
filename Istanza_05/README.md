# Istanza 05 – Flight Planning System

## Versione Italiana

### Descrizione

Riprende la quarta istanza e aggiunge tre slot (`slot1`, `slot2`, `slot3`). Il viaggiatore parte da Milano e deve raggiungere Sydney al tempo `tempo14`, visitando New York, Los Angeles, Las Vegas e Tokyo. Ogni azione `wait-time` consuma uno slot, limitando a tre il numero massimo di attese utilizzabili.

### Modellazione PDDL

Il problema è suddiviso in due file:

- `5_Domain_Flight Planning System_quinta istanza.pddl` – definisce il dominio ``boeing``, i predicati e le azioni disponibili.
- `5_Problem_Flight Planning System_quinta istanza.pddl` – definisce gli oggetti, lo stato iniziale, i voli disponibili e il goal dell'istanza.

### Predicati principali

`wait-slot ?slot` is added to the airport, time and flight predicates.

### Azioni e responsabilità

`take-flight` retains the airport-closure restriction. `wait-time` now takes `?time1`, `?time2` and `?slot`; it requires an available slot and consumes it in its effects.

### Stato iniziale e goal

La posizione iniziale e il tempo iniziale sono definiti nello stato `:init` di `5_Problem_Flight Planning System_quinta istanza.pddl`. Il goal richiesto è:

```lisp
`current-position sydney`, `current-time tempo14` and visits to New York, Los Angeles, Las Vegas and Tokyo.
```

### Struttura dell'istanza

- `5_Domain_Flight Planning System_quinta istanza.pddl` – modello generale delle regole di pianificazione.
- `5_Problem_Flight Planning System_quinta istanza.pddl` – dati specifici dell'istanza.

### Dipendenze e strumenti

L'istanza viene risolta tramite il planner ENHSP fornito dal docente (`enhsp25.jar`) oppure tramite la sua interfaccia grafica (`enhsp25-gui.jar`), presenti nella cartella principale della repository. È necessario un ambiente Java compatibile.

### Esecuzione

Dalla cartella principale della repository, avviare l'interfaccia grafica con:

```bash
java -jar enhsp25-gui.jar
```

In alternativa, eseguire il planner da terminale:

```bash
java -jar enhsp25.jar -o "Istanza_05/5_Domain_Flight Planning System_quinta istanza.pddl" -f "Istanza_05/5_Problem_Flight Planning System_quinta istanza.pddl" -s gbfs -h hadd
```

L'algoritmo GBFS (Greedy Best-First Search) utilizza l'euristica H-add, come descritto nella presentazione del progetto. I percorsi dei file possono essere adattati se il comando viene eseguito da una directory diversa.

### Risultato atteso

Il planner deve trovare una sequenza di azioni che soddisfi tutte le condizioni del goal rispettando disponibilità dei voli, posizione, tempi e gli eventuali vincoli specifici di questa istanza. La lunghezza del piano di riferimento riportata nella relazione è pari a 9 azioni.

---

## English Version

### Description

Based on the fourth instance, this version adds three slots (`slot1`, `slot2`, `slot3`). The traveller starts in Milan and must reach Sydney at `tempo14`, visiting New York, Los Angeles, Las Vegas and Tokyo. Each `wait-time` action consumes one slot, limiting the maximum number of waits to three.

### PDDL modelling

The problem is divided into two files:

- `5_Domain_Flight Planning System_quinta istanza.pddl` – defines the ``boeing`` domain, predicates and available actions.
- `5_Problem_Flight Planning System_quinta istanza.pddl` – defines the objects, initial state, available flights and the goal for this instance.

### Main predicates

`wait-slot ?slot` is added to the airport, time and flight predicates.

### Actions and responsibilities

`take-flight` retains the airport-closure restriction. `wait-time` now takes `?time1`, `?time2` and `?slot`; it requires an available slot and consumes it in its effects.

### Initial state and goal

The initial position and time are defined in the `:init` section of `5_Problem_Flight Planning System_quinta istanza.pddl`. The required goal is:

```lisp
`current-position sydney`, `current-time tempo14` and visits to New York, Los Angeles, Las Vegas and Tokyo.
```

### Instance structure

- `5_Domain_Flight Planning System_quinta istanza.pddl` – general model of the planning rules.
- `5_Problem_Flight Planning System_quinta istanza.pddl` – data specific to this instance.

### Dependencies and tools

The instance is solved using the ENHSP planner supplied by the instructor (`enhsp25.jar`) or its graphical interface (`enhsp25-gui.jar`), both located in the repository root. A compatible Java environment is required.

### Running

From the repository root, start the graphical interface with:

```bash
java -jar enhsp25-gui.jar
```

Alternatively, run the planner from the command line:

```bash
java -jar enhsp25.jar -o "Istanza_05/5_Domain_Flight Planning System_quinta istanza.pddl" -f "Istanza_05/5_Problem_Flight Planning System_quinta istanza.pddl" -s gbfs -h hadd
```

The GBFS (Greedy Best-First Search) algorithm uses the H-add heuristic, as described in the project presentation. File paths can be adjusted when running the command from a different directory.

### Expected result

The planner must find a sequence of actions satisfying all goal conditions while respecting flight availability, position, time and any constraints specific to this instance. The reference plan length reported in the project report is 9 actions.
