# Istanza 01 – Flight Planning System

## Versione Italiana

### Descrizione

Questa istanza utilizza il dominio PDDL `flights` e descrive un problema con **10 città**, **10 istanti temporali** e **14 voli disponibili**. Il viaggiatore parte da **Milano** e deve raggiungere **Palermo**, visitando anche Parigi e Madrid.

Nel dominio l'azione `take-flight` richiede esplicitamente la relazione `next-time` tra partenza e arrivo. Di conseguenza, un volo è utilizzabile solo se collega due istanti consecutivi.

### File dell'istanza

- [`1_Domain_Flight Planning System_prima istanza.pddl`](1_Domain_Flight%20Planning%20System_prima%20istanza.pddl) – definisce il dominio `flights`, i predicati e le azioni.
- [`1_Problem_Flight Planning System_prima istanza.pddl`](1_Problem_Flight%20Planning%20System_prima%20istanza.pddl) – definisce gli oggetti, lo stato iniziale, i voli disponibili e il goal specifico.

### Predicati del Domain

Il Domain contiene i seguenti predicati:

- **`current-position ?town`** – Indica la città in cui si trova attualmente il viaggiatore. È un predicato dinamico: `take-flight` rimuove la posizione precedente e inserisce quella di arrivo.
- **`town-visited ?town`** – Indica che una città è stata visitata. L'azione `take-flight` aggiunge la città di arrivo; il fatto rimane vero anche quando il viaggiatore successivamente riparte.
- **`current-time ?time`** – Indica l'istante temporale corrente del viaggiatore. Viene aggiornato sia da `take-flight` sia da `wait-time`, rimuovendo il tempo precedente e impostando quello nuovo.
- **`next-time ?time1 ?time2`** – Definisce la successione immediata tra due istanti. È usato da `take-flight` per imporre voli tra tempi consecutivi e da `wait-time` per avanzare di un solo intervallo.
- **`available-flight ?departtown ?arrivetown ?departtime ?arrivetime`** – Dichiara la disponibilità di un volo dalla città e dall'istante di partenza indicati alla città e all'istante di arrivo indicati. È un fatto del problema e viene verificato da `take-flight`.

### Azioni del Domain

- **`take-flight`** – Parametri: città di partenza, città di arrivo, tempo di partenza e tempo di arrivo. Richiede che il viaggiatore si trovi nella città e nel tempo di partenza indicati, che esista il volo corrispondente e che i due tempi siano collegati da `next-time`. L'effetto aggiorna posizione e tempo, e registra la città di arrivo come visitata.
- **`wait-time`** – Parametri: istante corrente e istante successivo. Richiede che il tempo corrente sia il primo e che `next-time` colleghi i due istanti. L'effetto sposta il tempo al successivo senza cambiare la città.

### Struttura del Problem

Il Problem dichiara 10 città e 10 istanti (`tempo1`–`tempo10`). Nello stato iniziale (`:init`) il viaggiatore si trova a Milano a `tempo1`; sono elencate le relazioni `next-time` consecutive e 14 voli disponibili. Non sono dichiarate relazioni temporali aggiuntive né chiusure aeroportuali. Il goal richiede di terminare a Palermo e avere visitato Parigi e Madrid.

Il Problem è organizzato nelle sezioni PDDL seguenti:
- **`define` e `:domain`**: identificano il problema e lo collegano al Domain corrispondente.
- **`:objects`**: dichiara le città, gli istanti temporali e, quando previsti, gli eventuali oggetti aggiuntivi.
- **`:init`**: specifica la posizione e il tempo iniziali, le relazioni temporali, le disponibilità dei voli e gli altri fatti iniziali dell'istanza.
- **`:goal`**: elenca tutte le condizioni che devono essere vere al termine del piano. Le condizioni sono congiunte: devono essere soddisfatte tutte.

### Goal

Il goal PDDL è:

```lisp
(:goal
  (and
    (current-position palermo) ; Posizione finale a Palermo
    (town-visited parigi) ; Visita di Parigi
    (town-visited madrid) ; Visita di Madrid
  )
)
```

### Differenze rispetto all'istanza precedente

È l'istanza di base: introduce posizione, città visitate, tempo, successione immediata degli istanti e voli disponibili. I voli e le attese avanzano entrambi di un solo intervallo temporale.

### Strumenti ed esecuzione

Il progetto utilizza il planner ENHSP fornito dal docente. I file `enhsp25.jar` e `enhsp25-gui.jar` si trovano nella cartella principale della repository. È necessario Java installato e disponibile nel `PATH`.

**Avvio dell'interfaccia grafica:**

```bash
java -jar enhsp25-gui.jar
```

**Esecuzione da terminale con GBFS e H-add:**

```bash
java -jar enhsp25.jar -o "Istanza_01/1_Domain_Flight Planning System_prima istanza.pddl" -f "Istanza_01/1_Problem_Flight Planning System_prima istanza.pddl" -s gbfs -h hadd
```

Eseguire il comando dalla cartella principale della repository. I percorsi sono racchiusi tra virgolette perché i nomi dei file contengono spazi.

### Risultato atteso

Il planner deve trovare un piano che soddisfi tutte le condizioni del goal. La lunghezza del piano di riferimento riportata nella relazione è **5 azioni**.

---

## English Version

### Description

This instance uses the PDDL domain `flights` and describes a problem with **10 cities**, **10 time points** and **14 available flights**. The traveller starts in **Milan** and must reach **Palermo**, while also visiting Paris, Madrid.

In this Domain the `take-flight` action explicitly requires the `next-time` relation between departure and arrival. Therefore, a flight can be used only when it connects two consecutive time points.

### Instance files

- [`1_Domain_Flight Planning System_prima istanza.pddl`](1_Domain_Flight%20Planning%20System_prima%20istanza.pddl) – defines the `flights` domain, its predicates and actions.
- [`1_Problem_Flight Planning System_prima istanza.pddl`](1_Problem_Flight%20Planning%20System_prima%20istanza.pddl) – defines the objects, initial state, available flights and instance-specific goal.

### Domain predicates

The Domain contains the following predicates:

- **`current-position ?town`** – Indicates the city where the traveller is currently located. It is a dynamic predicate: `take-flight` removes the previous position and adds the arrival city.
- **`town-visited ?town`** – Indicates that a city has been visited. The `take-flight` action adds the arrival city; this fact remains true even after the traveller leaves that city.
- **`current-time ?time`** – Indicates the traveller's current time point. It is updated by both `take-flight` and `wait-time`, which remove the previous time and set the new one.
- **`next-time ?time1 ?time2`** – Defines the immediate succession relation between two time points. It is used by `take-flight` to require flights between consecutive time points and by `wait-time` to advance by one interval.
- **`available-flight ?departtown ?arrivetown ?departtime ?arrivetime`** – Declares a flight from the specified departure city and time to the specified arrival city and time. It is a fact defined in the Problem and checked by `take-flight`.

### Domain actions

- **`take-flight`** – Parameters: departure city, arrival city, departure time and arrival time. It requires the traveller to be at the specified departure city and time, the corresponding flight to be available, and the two time points to be connected by `next-time`. Its effects update the position and time and record the arrival city as visited.
- **`wait-time`** – Parameters: current time and next time. It requires the current time to be the first time point and `next-time` to connect the two points. Its effect advances the time without changing the city.

### Problem structure

The Problem declares 10 cities and 10 time points (`tempo1`–`tempo10`). In the initial state (`:init`), the traveller is in Milan at `tempo1`; the consecutive `next-time` relations and 14 available flights are listed. No additional temporal-order relations or airport closures are declared. The goal requires the traveller to finish in Palermo and to have visited Paris and Madrid.

The Problem is organized into the following PDDL sections:
- **`define` and `:domain`**: identify the problem and associate it with the corresponding Domain.
- **`:objects`**: declares the cities, time points and any additional objects used by the instance.
- **`:init`**: specifies the initial position and time, temporal relations, available flights and other initial facts.
- **`:goal`**: lists all conditions that must hold at the end of the plan. All conditions are conjoined and must be satisfied.

### Goal

The PDDL goal is:

```lisp
(:goal
  (and
    (current-position palermo) ; Final position in Palermo
    (town-visited parigi) ; Visit to Paris
    (town-visited madrid) ; Visit to Madrid
  )
)
```

### Changes from the previous instance

This is the baseline instance. It introduces the traveller's position, visited cities, current time, immediate time succession and available flights. Both flights and waiting advance by exactly one time interval.

### Tools and execution

The project uses the ENHSP planner supplied by the instructor. The `enhsp25.jar` and `enhsp25-gui.jar` files are located in the repository root. Java must be installed and available in the system `PATH`.

**Launching the graphical interface:**

```bash
java -jar enhsp25-gui.jar
```

**Running from the terminal with GBFS and H-add:**

```bash
java -jar enhsp25.jar -o "Istanza_01/1_Domain_Flight Planning System_prima istanza.pddl" -f "Istanza_01/1_Problem_Flight Planning System_prima istanza.pddl" -s gbfs -h hadd
```

Run the command from the repository root. The paths are enclosed in quotation marks because the filenames contain spaces.

### Expected result

The planner must find a plan satisfying all goal conditions. The reference plan length reported in the project report is **5 actions**.

---


