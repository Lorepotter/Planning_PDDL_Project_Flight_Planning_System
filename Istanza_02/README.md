# Istanza 02 – Flight Planning System

## Versione Italiana

### Descrizione

Questa istanza utilizza il dominio PDDL `plane` e descrive un problema con **9 città**, **10 istanti temporali** e **20 voli disponibili**. Il viaggiatore parte da **Milano** e deve raggiungere **Singapore**, visitando anche Londra e Dubai.

Rispetto alla prima istanza, `take-flight` non usa più `next-time` per validare la durata temporale del volo: richiede invece `time-earlier-than`. Questo permette voli che partono e arrivano in istanti non necessariamente consecutivi. `next-time` rimane utilizzato da `wait-time`, che continua ad avanzare di un solo intervallo.

### File dell'istanza

- [`2_Domain_Flight Planning System_seconda istanza.pddl`](2_Domain_Flight%20Planning%20System_seconda%20istanza.pddl) – definisce il dominio `plane`, i predicati e le azioni.
- [`2_Problem_Flight Planning System_seconda istanza.pddl`](2_Problem_Flight%20Planning%20System_seconda%20istanza.pddl) – definisce gli oggetti, lo stato iniziale, i voli disponibili e il goal specifico.

### Predicati del Domain

Il Domain contiene i seguenti predicati:

- **`current-position ?town`** – Indica la città in cui si trova attualmente il viaggiatore. È aggiornata da `take-flight` a ogni volo.
- **`town-visited ?town`** – Registra che una città è stata raggiunta almeno una volta. `take-flight` aggiunge la città di arrivo e non cancella le visite precedenti.
- **`current-time ?time`** – Indica l'istante temporale corrente; le azioni di volo e attesa sostituiscono il valore precedente con quello di arrivo o successivo.
- **`next-time ?time1 ?time2`** – Indica che `?time2` è l'istante immediatamente successivo a `?time1`. È utilizzato dall'azione `wait-time`, non è più il vincolo temporale applicato ai voli.
- **`time-earlier-than ?time1 ?time2`** – Indica che `?time1` precede `?time2`. Nel Problem vengono elencate le coppie temporali ammesse; `take-flight` la usa per verificare che l'arrivo avvenga dopo la partenza, anche a distanza di più intervalli.
- **`available-flight ?departtown ?arrivetown ?departtime ?arrivetime`** – Dichiara uno specifico volo disponibile, con città e tempi di partenza e arrivo. `take-flight` può essere applicata solo se il fatto corrispondente è presente nello stato.

### Azioni del Domain

- **`take-flight`** – Parametri: città di partenza, città di arrivo, tempo di partenza e tempo di arrivo. Richiede posizione e tempo correnti corrispondenti, disponibilità del volo e relazione `time-earlier-than` tra partenza e arrivo. Aggiorna la posizione e il tempo, quindi registra la città di arrivo come visitata.
- **`wait-time`** – Parametri: due istanti consecutivi. Richiede `current-time` sul primo istante e `next-time` verso il secondo. Aggiorna soltanto il tempo, lasciando invariata la posizione.

### Struttura del Problem

Il Problem dichiara 9 città, 10 istanti (`tempo1`–`tempo10`) e 20 fatti `available-flight`. In `:init` il viaggiatore parte da Milano a `tempo1`; sono definite le relazioni `next-time` per le attese e una serie di relazioni `time-earlier-than`, comprendenti sia coppie consecutive sia salti temporali più ampi. I voli disponibili specificano le tratte e i rispettivi tempi. Il goal richiede Singapore come destinazione e la visita di Londra e Dubai.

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
    (current-position singapore) ; Posizione finale a Singapore
    (town-visited londra) ; Visita di Londra
    (town-visited dubai) ; Visita di Dubai
  )
)
```

### Differenze rispetto all'istanza precedente

Rispetto all'istanza 01, il dominio aggiunge `time-earlier-than` e modifica la precondizione di `take-flight`: i voli possono coprire più intervalli temporali. Il Problem introduce le relazioni temporali aggiuntive e una nuova rete di città e voli; la regola di attesa resta basata su `next-time`.

### Strumenti ed esecuzione

Il progetto utilizza il planner ENHSP fornito dal docente. I file `enhsp25.jar` e `enhsp25-gui.jar` si trovano nella cartella principale della repository. È necessario Java installato e disponibile nel `PATH`.

**Avvio dell'interfaccia grafica:**

```bash
java -jar enhsp25-gui.jar
```

**Esecuzione da terminale con GBFS e H-add:**

```bash
java -jar enhsp25.jar -o "Istanza_02/2_Domain_Flight Planning System_seconda istanza.pddl" -f "Istanza_02/2_Problem_Flight Planning System_seconda istanza.pddl" -s gbfs -h hadd
```

Eseguire il comando dalla cartella principale della repository. I percorsi sono racchiusi tra virgolette perché i nomi dei file contengono spazi.

### Risultato atteso

Il planner deve trovare un piano che soddisfi tutte le condizioni del goal. La lunghezza del piano di riferimento riportata nella relazione è **5 azioni**.

---

## English Version

### Description

This instance uses the PDDL domain `plane` and describes a problem with **9 cities**, **10 time points** and **20 available flights**. The traveller starts in **Milan** and must reach **Singapore**, while also visiting London, Dubai.

Compared with Instance 01, `take-flight` no longer uses `next-time` to validate a flight's temporal interval. It instead requires `time-earlier-than`, allowing flights whose arrival time is later than, but not necessarily immediately after, their departure time. `next-time` is still used by `wait-time`, which continues to advance by one interval.

### Instance files

- [`2_Domain_Flight Planning System_seconda istanza.pddl`](2_Domain_Flight%20Planning%20System_seconda%20istanza.pddl) – defines the `plane` domain, its predicates and actions.
- [`2_Problem_Flight Planning System_seconda istanza.pddl`](2_Problem_Flight%20Planning%20System_seconda%20istanza.pddl) – defines the objects, initial state, available flights and instance-specific goal.

### Domain predicates

The Domain contains the following predicates:

- **`current-position ?town`** – Indicates the city where the traveller is currently located. It is updated by `take-flight` after every flight.
- **`town-visited ?town`** – Records that a city has been visited at least once. `take-flight` adds the arrival city and does not delete previously recorded visits.
- **`current-time ?time`** – Indicates the traveller's current time point. Flight and waiting actions replace the previous value with the arrival or next time point.
- **`next-time ?time1 ?time2`** – Indicates that `?time2` is the immediate successor of `?time1`. It is used by `wait-time` and is no longer the temporal constraint applied to flights.
- **`time-earlier-than ?time1 ?time2`** – Indicates that `?time1` occurs before `?time2`. The permitted time-point pairs are listed in the Problem; `take-flight` uses this predicate to check that arrival occurs after departure, including across multiple intervals.
- **`available-flight ?departtown ?arrivetown ?departtime ?arrivetime`** – Declares a specific available flight, including its departure and arrival cities and times. `take-flight` can be applied only if the corresponding fact is present in the state.

### Domain actions

- **`take-flight`** – Parameters: departure city, arrival city, departure time and arrival time. It requires the current position and time to match the departure values, the flight to be available, and `time-earlier-than` to hold between departure and arrival. It updates the position and time, then records the arrival city as visited.
- **`wait-time`** – Parameters: two consecutive time points. It requires `current-time` at the first point and `next-time` to the second. It updates only the time, leaving the position unchanged.

### Problem structure

The Problem declares 9 cities, 10 time points (`tempo1`–`tempo10`) and 20 `available-flight` facts. In `:init`, the traveller starts in Milan at `tempo1`; `next-time` relations are defined for waiting, together with a set of `time-earlier-than` relations that includes consecutive pairs and larger time jumps. The available flights specify the routes and their departure and arrival times. The goal requires Singapore as the destination and visits to London and Dubai.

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
    (current-position singapore) ; Final position in Singapore
    (town-visited londra) ; Visit to London
    (town-visited dubai) ; Visit to Dubai
  )
)
```

### Changes from the previous instance

Compared with Instance 01, the Domain adds `time-earlier-than` and changes the `take-flight` precondition: flights may span multiple time intervals. The Problem adds the corresponding temporal-order relations and a new network of cities and flights; the waiting rule remains based on `next-time`.

### Tools and execution

The project uses the ENHSP planner supplied by the instructor. The `enhsp25.jar` and `enhsp25-gui.jar` files are located in the repository root. Java must be installed and available in the system `PATH`.

**Launching the graphical interface:**

```bash
java -jar enhsp25-gui.jar
```

**Running from the terminal with GBFS and H-add:**

```bash
java -jar enhsp25.jar -o "Istanza_02/2_Domain_Flight Planning System_seconda istanza.pddl" -f "Istanza_02/2_Problem_Flight Planning System_seconda istanza.pddl" -s gbfs -h hadd
```

Run the command from the repository root. The paths are enclosed in quotation marks because the filenames contain spaces.

### Expected result

The planner must find a plan satisfying all goal conditions. The reference plan length reported in the project report is **5 actions**.

---


