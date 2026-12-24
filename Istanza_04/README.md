# Istanza 04 – Flight Planning System

## Versione Italiana

### Descrizione

Questa istanza utilizza il dominio PDDL `airbus` e descrive un problema con **15 città**, **15 istanti temporali** e **42 voli disponibili**. Il viaggiatore parte da **Milano** e deve raggiungere **Sydney**, visitando anche New York, Los Angeles, Las Vegas e Tokyo.

Rispetto alla terza istanza, il Domain aggiunge `airport-closed ?town ?time`. La precondizione di `take-flight` include la condizione negativa `(not (airport-closed ?departtown ?departtime))`: non è possibile partire da una città quando il relativo aeroporto risulta chiuso all'istante di partenza. Il Problem specifica cinque chiusure aeroportuali e aggiunge al goal il vincolo di arrivo a `tempo14`.

### File dell'istanza

- [`4_Domain_Flight Planning System_quarta istanza.pddl`](4_Domain_Flight%20Planning%20System_quarta%20istanza.pddl) – definisce il dominio `airbus`, i predicati e le azioni.
- [`4_Problem_Flight Planning System_quarta istanza.pddl`](4_Problem_Flight%20Planning%20System_quarta%20istanza.pddl) – definisce gli oggetti, lo stato iniziale, i voli disponibili e il goal specifico.

### Predicati del Domain

Il Domain contiene i seguenti predicati:

- **`current-position ?town`** – Indica la città in cui si trova attualmente il viaggiatore; viene aggiornata dall'azione `take-flight`.
- **`town-visited ?town`** – Registra le città raggiunte durante il viaggio. Il predicato viene aggiunto per ogni città di arrivo e conserva la memoria delle visite.
- **`current-time ?time`** – Indica l'istante corrente del viaggiatore. Viene aggiornato quando si prende un volo o si attende.
- **`next-time ?time1 ?time2`** – Indica il successivo immediato di un istante. È utilizzato da `wait-time` per avanzare di un intervallo.
- **`time-earlier-than ?time1 ?time2`** – Indica che il primo istante precede il secondo. È richiesto da `take-flight` per assicurare che il volo arrivi dopo la partenza.
- **`airport-closed ?town ?time`** – Indica che l'aeroporto della città specificata è chiuso all'istante indicato. La precondizione negativa di `take-flight` impedisce la partenza da quella città in quel momento. Nel Domain il controllo riguarda la città di partenza.
- **`available-flight ?departtown ?arrivetown ?departtime ?arrivetime`** – Dichiara la disponibilità di un volo tra due città in una specifica fascia temporale. L'azione `take-flight` verifica la presenza del fatto corrispondente.

### Azioni del Domain

- **`take-flight`** – Richiede posizione e tempo correnti coincidenti con città e tempo di partenza, un volo disponibile, una relazione temporale `time-earlier-than` e che l'aeroporto di partenza non sia chiuso in quel momento. Aggiorna posizione e tempo e registra la città di arrivo come visitata. Il controllo di chiusura è applicato alla partenza, non all'aeroporto di arrivo.
- **`wait-time`** – Richiede che il viaggiatore si trovi al primo dei due istanti e che il secondo sia il successivo immediato secondo `next-time`. Avanza il tempo senza modificare la posizione e non verifica il predicato `airport-closed`.

### Struttura del Problem

Il Problem dichiara 15 città e 15 istanti (`tempo1`–`tempo15`). Il viaggiatore parte da Milano a `tempo1`. In `:init` sono definite la successione temporale, le relazioni `time-earlier-than`, i voli disponibili e cinque chiusure: San Francisco a `tempo2`, Londra a `tempo8`, Tokyo a `tempo11`, Singapore a `tempo13` e Dubai a `tempo10`. Il goal richiede Sydney, l'arrivo esattamente a `tempo14` e la visita di New York, Los Angeles, Las Vegas e Tokyo.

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
    (current-time tempo14) ; Arrivo esattamente a tempo14
    (town-visited new-york) ; Visita di New York
    (town-visited los-angeles) ; Visita di Los Angeles
    (town-visited las-vegas) ; Visita di Las Vegas
    (town-visited tokyo) ; Visita di Tokyo
  )
)
```

### Differenze rispetto all'istanza precedente

Rispetto alla terza istanza, il Domain aggiunge il predicato `airport-closed` e il vincolo negativo nella precondizione di `take-flight`. Il Problem introduce le cinque chiusure aeroportuali, cambia la partenza da San Francisco a Milano e aggiunge al goal il tempo finale esatto `tempo14`.

### Strumenti ed esecuzione

Il progetto utilizza il planner ENHSP fornito dal docente. I file `enhsp25.jar` e `enhsp25-gui.jar` si trovano nella cartella principale della repository. È necessario Java installato e disponibile nel `PATH`.

**Avvio dell'interfaccia grafica:**

```bash
java -jar enhsp25-gui.jar
```

**Esecuzione da terminale con GBFS e H-add:**

```bash
java -jar enhsp25.jar -o "Istanza_04/4_Domain_Flight Planning System_quarta istanza.pddl" -f "Istanza_04/4_Problem_Flight Planning System_quarta istanza.pddl" -s gbfs -h hadd
```

Eseguire il comando dalla cartella principale della repository. I percorsi sono racchiusi tra virgolette perché i nomi dei file contengono spazi.

### Risultato atteso

Il planner deve trovare un piano che soddisfi tutte le condizioni del goal. La lunghezza del piano di riferimento riportata nella relazione è **9 azioni**.

---

## English Version

### Description

This instance uses the PDDL domain `airbus` and describes a problem with **15 cities**, **15 time points** and **42 available flights**. The traveller starts in **Milan** and must reach **Sydney**, while also visiting New York, Los Angeles, Las Vegas and Tokyo.

Compared with Instance 03, the Domain adds `airport-closed ?town ?time`. The `take-flight` precondition includes the negative condition `(not (airport-closed ?departtown ?departtime))`: departure from a city is forbidden when its airport is closed at the departure time. The Problem specifies five airport closures and adds the requirement to reach the destination at `tempo14`.

### Instance files

- [`4_Domain_Flight Planning System_quarta istanza.pddl`](4_Domain_Flight%20Planning%20System_quarta%20istanza.pddl) – defines the `airbus` domain, its predicates and actions.
- [`4_Problem_Flight Planning System_quarta istanza.pddl`](4_Problem_Flight%20Planning%20System_quarta%20istanza.pddl) – defines the objects, initial state, available flights and instance-specific goal.

### Domain predicates

The Domain contains the following predicates:

- **`current-position ?town`** – Indicates the city where the traveller is currently located; it is updated by the `take-flight` action.
- **`town-visited ?town`** – Records the cities reached during the journey. The predicate is added for each arrival city and preserves the visit history.
- **`current-time ?time`** – Indicates the traveller's current time point. It is updated when a flight is taken or the traveller waits.
- **`next-time ?time1 ?time2`** – Indicates the immediate successor of a time point. It is used by `wait-time` to advance by one interval.
- **`time-earlier-than ?time1 ?time2`** – Indicates that the first time point occurs before the second. It is required by `take-flight` to ensure that the flight arrives after departure.
- **`airport-closed ?town ?time`** – Indicates that the airport in the specified city is closed at the specified time. The negative precondition of `take-flight` prevents departure from that city at that time. In the Domain, the check applies to the departure city.
- **`available-flight ?departtown ?arrivetown ?departtime ?arrivetime`** – Declares the availability of a flight between two cities at specified times. The `take-flight` action checks that the corresponding fact is present.

### Domain actions

- **`take-flight`** – It requires the current position and time to match the departure city and time, an available flight, a `time-earlier-than` relation, and the departure airport to be open at that time. It updates the position and time and records the arrival city as visited. The closure check applies to the departure airport, not the arrival airport.
- **`wait-time`** – It requires the traveller to be at the first of the two time points and the second to be its immediate successor according to `next-time`. It advances time without changing the position and does not check `airport-closed`.

### Problem structure

The Problem declares 15 cities and 15 time points (`tempo1`–`tempo15`). The traveller starts in Milan at `tempo1`. The `:init` section defines the time sequence, `time-earlier-than` relations, available flights and five airport closures: San Francisco at `tempo2`, London at `tempo8`, Tokyo at `tempo11`, Singapore at `tempo13`, and Dubai at `tempo10`. The goal requires Sydney, arrival exactly at `tempo14`, and visits to New York, Los Angeles, Las Vegas and Tokyo.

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
    (current-time tempo14) ; Arrival exactly at tempo14
    (town-visited new-york) ; Visit to New York
    (town-visited los-angeles) ; Visit to Los Angeles
    (town-visited las-vegas) ; Visit to Las Vegas
    (town-visited tokyo) ; Visit to Tokyo
  )
)
```

### Changes from the previous instance

Compared with Instance 03, the Domain adds the `airport-closed` predicate and a negative condition to the `take-flight` precondition. The Problem introduces five airport closures, changes the departure city from San Francisco to Milan, and adds the exact final-time requirement `tempo14` to the goal.

### Tools and execution

The project uses the ENHSP planner supplied by the instructor. The `enhsp25.jar` and `enhsp25-gui.jar` files are located in the repository root. Java must be installed and available in the system `PATH`.

**Launching the graphical interface:**

```bash
java -jar enhsp25-gui.jar
```

**Running from the terminal with GBFS and H-add:**

```bash
java -jar enhsp25.jar -o "Istanza_04/4_Domain_Flight Planning System_quarta istanza.pddl" -f "Istanza_04/4_Problem_Flight Planning System_quarta istanza.pddl" -s gbfs -h hadd
```

Run the command from the repository root. The paths are enclosed in quotation marks because the filenames contain spaces.

### Expected result

The planner must find a plan satisfying all goal conditions. The reference plan length reported in the project report is **9 actions**.

---


