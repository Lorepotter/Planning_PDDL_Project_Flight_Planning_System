# Istanza 03 – Flight Planning System

## Versione Italiana

### Descrizione

Questa istanza utilizza il dominio PDDL `airplane` e descrive un problema con **15 città**, **15 istanti temporali** e **40 voli disponibili**. Il viaggiatore parte da **San Francisco** e deve raggiungere **Sydney**, visitando anche New York, Los Angeles, Las Vegas e Tokyo.

La struttura del Domain e le due azioni sono le stesse della seconda istanza: `time-earlier-than` abilita voli tra istanti non necessariamente consecutivi, mentre `next-time` regola le attese. La novità principale è l'ampliamento del Problem: più città, tempi, voli e un obiettivo che richiede quattro città intermedie.

### File dell'istanza

- [`3_Domain_Flight Planning System_terza istanza.pddl`](3_Domain_Flight%20Planning%20System_terza%20istanza.pddl) – definisce il dominio `airplane`, i predicati e le azioni.
- [`3_Problem_Flight Planning System_terza istanza.pddl`](3_Problem_Flight%20Planning%20System_terza%20istanza.pddl) – definisce gli oggetti, lo stato iniziale, i voli disponibili e il goal specifico.

### Predicati del Domain

Il Domain contiene i seguenti predicati:

- **`current-position ?town`** – Indica la città in cui si trova attualmente il viaggiatore; viene sostituita dalla città di arrivo a ogni volo.
- **`town-visited ?town`** – Memorizza le città raggiunte durante il percorso. Una visita resta registrata anche dopo aver lasciato la città.
- **`current-time ?time`** – Indica il tempo corrente del viaggiatore ed è aggiornato dalle azioni `take-flight` e `wait-time`.
- **`next-time ?time1 ?time2`** – Rappresenta la successione immediata tra due istanti. È usato dall'azione di attesa per passare al tempo successivo.
- **`time-earlier-than ?time1 ?time2`** – Rappresenta l'ordine temporale: il primo istante precede il secondo. Le coppie sono definite esplicitamente nel Problem e consentono voli con durate temporali differenti.
- **`available-flight ?departtown ?arrivetown ?departtime ?arrivetime`** – Descrive ciascun volo disponibile, associando città e orari di partenza e arrivo. È una condizione necessaria per eseguire `take-flight`.

### Azioni del Domain

- **`take-flight`** – Richiede che città e tempo correnti coincidano con quelli di partenza, che il volo sia dichiarato disponibile e che il tempo di partenza preceda quello di arrivo secondo `time-earlier-than`. L'azione aggiorna posizione e tempo e aggiunge la città di arrivo a `town-visited`.
- **`wait-time`** – Richiede il tempo corrente e il suo successivo immediato secondo `next-time`. Avanza il tempo di un intervallo senza spostare il viaggiatore.

### Struttura del Problem

Il Problem dichiara 15 città e 15 istanti (`tempo1`–`tempo15`). Il viaggiatore parte da San Francisco a `tempo1`. Lo stato iniziale contiene la catena `next-time`, le relazioni `time-earlier-than` che descrivono l'ordine temporale ammesso e 40 voli disponibili. Il goal richiede di raggiungere Sydney e di aver visitato New York, Los Angeles, Las Vegas e Tokyo. Non sono presenti predicati di chiusura aeroportuale né slot di attesa.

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
    (current-position sydney) ; Posizione finale a Sydney
    (town-visited new-york) ; Visita di New York
    (town-visited los-angeles) ; Visita di Los Angeles
    (town-visited las-vegas) ; Visita di Las Vegas
    (town-visited tokyo) ; Visita di Tokyo
  )
)
```

### Differenze rispetto all'istanza precedente

Rispetto alla seconda istanza, il Domain mantiene gli stessi predicati e le stesse azioni; cambia il Problem, che amplia la rete a 15 città e 15 tempi e aumenta il numero di voli. Cambiano inoltre città di partenza, destinazione e città obbligatorie da visitare.

### Strumenti ed esecuzione

Il progetto utilizza il planner ENHSP fornito dal docente. I file `enhsp25.jar` e `enhsp25-gui.jar` si trovano nella cartella principale della repository. È necessario Java installato e disponibile nel `PATH`.

**Avvio dell'interfaccia grafica:**

```bash
java -jar enhsp25-gui.jar
```

**Esecuzione da terminale con GBFS e H-add:**

```bash
java -jar enhsp25.jar -o "Istanza_03/3_Domain_Flight Planning System_terza istanza.pddl" -f "Istanza_03/3_Problem_Flight Planning System_terza istanza.pddl" -s gbfs -h hadd
```

Eseguire il comando dalla cartella principale della repository. I percorsi sono racchiusi tra virgolette perché i nomi dei file contengono spazi.

### Risultato atteso

Il planner deve trovare un piano che soddisfi tutte le condizioni del goal. La lunghezza del piano di riferimento riportata nella relazione è **8 azioni**.

---

## English Version

### Description

This instance uses the PDDL domain `airplane` and describes a problem with **15 cities**, **15 time points** and **40 available flights**. The traveller starts in **San Francisco** and must reach **Sydney**, while also visiting New York, Los Angeles, Las Vegas and Tokyo.

The Domain structure and its two actions are the same as in Instance 02: `time-earlier-than` allows flights between non-consecutive time points, while `next-time` governs waiting. The main change is the larger Problem: more cities, time points and flights, and a goal requiring four intermediate cities to be visited.

### Instance files

- [`3_Domain_Flight Planning System_terza istanza.pddl`](3_Domain_Flight%20Planning%20System_terza%20istanza.pddl) – defines the `airplane` domain, its predicates and actions.
- [`3_Problem_Flight Planning System_terza istanza.pddl`](3_Problem_Flight%20Planning%20System_terza%20istanza.pddl) – defines the objects, initial state, available flights and instance-specific goal.

### Domain predicates

The Domain contains the following predicates:

- **`current-position ?town`** – Indicates the city where the traveller is currently located; it is replaced by the arrival city after each flight.
- **`town-visited ?town`** – Stores the cities reached during the journey. A visit remains recorded even after the traveller leaves the city.
- **`current-time ?time`** – Indicates the traveller's current time point and is updated by the `take-flight` and `wait-time` actions.
- **`next-time ?time1 ?time2`** – Represents the immediate succession relation between two time points. It is used by the waiting action to move to the next time point.
- **`time-earlier-than ?time1 ?time2`** – Represents temporal ordering: the first time point occurs before the second. The pairs are explicitly defined in the Problem and allow flights spanning different time intervals.
- **`available-flight ?departtown ?arrivetown ?departtime ?arrivetime`** – Describes each available flight by specifying its departure and arrival cities and times. It is a necessary condition for executing `take-flight`.

### Domain actions

- **`take-flight`** – It requires the current city and time to match the departure values, the flight to be declared available, and departure to precede arrival according to `time-earlier-than`. The action updates the position and time and adds the arrival city to `town-visited`.
- **`wait-time`** – It requires the current time and its immediate successor according to `next-time`. It advances time by one interval without moving the traveller.

### Problem structure

The Problem declares 15 cities and 15 time points (`tempo1`–`tempo15`). The traveller starts in San Francisco at `tempo1`. The initial state contains the `next-time` chain, `time-earlier-than` relations defining the permitted temporal ordering, and 40 available flights. The goal requires reaching Sydney and having visited New York, Los Angeles, Las Vegas and Tokyo. No airport-closure predicates or waiting slots are present.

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
    (current-position sydney) ; Final position in Sydney
    (town-visited new-york) ; Visit to New York
    (town-visited los-angeles) ; Visit to Los Angeles
    (town-visited las-vegas) ; Visit to Las Vegas
    (town-visited tokyo) ; Visit to Tokyo
  )
)
```

### Changes from the previous instance

Compared with Instance 02, the Domain retains the same predicates and actions. The Problem expands the network to 15 cities and 15 time points and increases the number of flights. The departure city, destination and required intermediate cities also change.

### Tools and execution

The project uses the ENHSP planner supplied by the instructor. The `enhsp25.jar` and `enhsp25-gui.jar` files are located in the repository root. Java must be installed and available in the system `PATH`.

**Launching the graphical interface:**

```bash
java -jar enhsp25-gui.jar
```

**Running from the terminal with GBFS and H-add:**

```bash
java -jar enhsp25.jar -o "Istanza_03/3_Domain_Flight Planning System_terza istanza.pddl" -f "Istanza_03/3_Problem_Flight Planning System_terza istanza.pddl" -s gbfs -h hadd
```

Run the command from the repository root. The paths are enclosed in quotation marks because the filenames contain spaces.

### Expected result

The planner must find a plan satisfying all goal conditions. The reference plan length reported in the project report is **8 actions**.

---


