# Istanza 05 – Flight Planning System

## Versione Italiana

### Descrizione

Questa istanza utilizza il dominio PDDL `boeing` e descrive un problema con **15 città**, **15 istanti temporali** e **42 voli disponibili**. Il viaggiatore parte da **Milano** e deve raggiungere **Sydney**, visitando anche New York, Los Angeles, Las Vegas e Tokyo.

Rispetto alla quarta istanza, il Domain aggiunge `wait-slot ?slot` e modifica `wait-time`, che ora riceve anche un parametro `?slot`. L'azione può essere eseguita solo se esiste uno slot disponibile e, come effetto, lo consuma. Il Problem dichiara tre slot disponibili nello stato iniziale: sono quindi consentite al massimo tre azioni di attesa.

### File dell'istanza

- [`5_Domain_Flight Planning System_quinta istanza.pddl`](5_Domain_Flight%20Planning%20System_quinta%20istanza.pddl) – definisce il dominio `boeing`, i predicati e le azioni.
- [`5_Problem_Flight Planning System_quinta istanza.pddl`](5_Problem_Flight%20Planning%20System_quinta%20istanza.pddl) – definisce gli oggetti, lo stato iniziale, i voli disponibili e il goal specifico.

### Predicati del Domain

Il Domain contiene i seguenti predicati:

- **`current-position ?town`** – Indica la città in cui si trova attualmente il viaggiatore; viene aggiornata da `take-flight` e non cambia durante un'attesa.
- **`town-visited ?town`** – Registra le città raggiunte durante il percorso. `take-flight` aggiunge la città di arrivo e non cancella le visite già registrate.
- **`current-time ?time`** – Indica l'istante temporale corrente. È aggiornato dalle azioni di volo e di attesa.
- **`next-time ?time1 ?time2`** – Indica la relazione tra un istante e quello immediatamente successivo. È utilizzato da `wait-time` per avanzare di un intervallo.
- **`time-earlier-than ?time1 ?time2`** – Indica che il primo istante precede il secondo. È utilizzato da `take-flight` per validare l'ordine temporale di partenza e arrivo.
- **`airport-closed ?town ?time`** – Indica che l'aeroporto di una città è chiuso a un determinato istante. La precondizione negativa di `take-flight` impedisce di partire da quella città in quell'istante.
- **`available-flight ?departtown ?arrivetown ?departtime ?arrivetime`** – Dichiara un volo disponibile tra una città di partenza e una di arrivo, con i relativi tempi. È verificato da `take-flight`.
- **`wait-slot ?slot`** – Indica che uno slot di attesa è ancora disponibile. Ogni esecuzione di `wait-time` ne richiede uno e lo rimuove dagli effetti; gli slot non vengono ripristinati.

### Azioni del Domain

- **`take-flight`** – Mantiene le condizioni della quarta istanza: posizione e tempo correnti, volo disponibile, ordine temporale valido e aeroporto di partenza non chiuso. Aggiorna posizione e tempo e registra la città di arrivo come visitata.
- **`wait-time`** – Parametri: tempo corrente, tempo successivo e slot. Richiede `current-time` sul primo tempo, `next-time` tra i due tempi e `wait-slot` sullo slot scelto. L'effetto avanza il tempo e rimuove lo slot consumato. La posizione non cambia. Poiché il Problem inizializza tre slot, il piano può contenere al massimo tre attese.

### Struttura del Problem

Il Problem mantiene le 15 città, i 15 istanti, la partenza da Milano a `tempo1`, le relazioni temporali, i voli disponibili e le cinque chiusure aeroportuali della quarta istanza. Aggiunge tre oggetti (`slot1`, `slot2`, `slot3`) e inizializza i tre fatti `wait-slot`, che rappresentano le risorse consumabili per attendere. Il goal è lo stesso della quarta istanza: Sydney a `tempo14` e visita di New York, Los Angeles, Las Vegas e Tokyo.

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

Rispetto alla quarta istanza, il Domain aggiunge `wait-slot` e modifica i parametri, le precondizioni e gli effetti di `wait-time` per consumare uno slot a ogni attesa. Il Problem aggiunge tre oggetti slot e li rende inizialmente disponibili. La rete di voli, le chiusure e il goal restano invariati.

### Strumenti ed esecuzione

Il progetto utilizza il planner ENHSP fornito dal docente. I file `enhsp25.jar` e `enhsp25-gui.jar` si trovano nella cartella principale della repository. È necessario Java installato e disponibile nel `PATH`.

**Avvio dell'interfaccia grafica:**

```bash
java -jar enhsp25-gui.jar
```

**Esecuzione da terminale con GBFS e H-add:**

```bash
java -jar enhsp25.jar -o "Istanza_05/5_Domain_Flight Planning System_quinta istanza.pddl" -f "Istanza_05/5_Problem_Flight Planning System_quinta istanza.pddl" -s gbfs -h hadd
```

Eseguire il comando dalla cartella principale della repository. I percorsi sono racchiusi tra virgolette perché i nomi dei file contengono spazi.

### Risultato atteso

Il planner deve trovare un piano che soddisfi tutte le condizioni del goal. La lunghezza del piano di riferimento riportata nella relazione è **9 azioni**.

---

## English Version

### Description

This instance uses the PDDL domain `boeing` and describes a problem with **15 cities**, **15 time points** and **42 available flights**. The traveller starts in **Milan** and must reach **Sydney**, while also visiting New York, Los Angeles, Las Vegas and Tokyo.

Compared with Instance 04, the Domain adds `wait-slot ?slot` and modifies `wait-time`, which now also takes a `?slot` parameter. The action can be executed only if an available slot exists and consumes that slot in its effects. The Problem declares three available slots, so at most three waiting actions can be performed.

### Instance files

- [`5_Domain_Flight Planning System_quinta istanza.pddl`](5_Domain_Flight%20Planning%20System_quinta%20istanza.pddl) – defines the `boeing` domain, its predicates and actions.
- [`5_Problem_Flight Planning System_quinta istanza.pddl`](5_Problem_Flight%20Planning%20System_quinta%20istanza.pddl) – defines the objects, initial state, available flights and instance-specific goal.

### Domain predicates

The Domain contains the following predicates:

- **`current-position ?town`** – Indicates the city where the traveller is currently located; it is updated by `take-flight` and does not change while waiting.
- **`town-visited ?town`** – Records the cities reached during the journey. `take-flight` adds the arrival city and does not remove previously recorded visits.
- **`current-time ?time`** – Indicates the current time point. It is updated by flight and waiting actions.
- **`next-time ?time1 ?time2`** – Indicates the relation between a time point and its immediate successor. It is used by `wait-time` to advance by one interval.
- **`time-earlier-than ?time1 ?time2`** – Indicates that the first time point occurs before the second. It is used by `take-flight` to validate the temporal order of departure and arrival.
- **`airport-closed ?town ?time`** – Indicates that a city's airport is closed at a specific time. The negative precondition of `take-flight` prevents departure from that city at that time.
- **`available-flight ?departtown ?arrivetown ?departtime ?arrivetime`** – Declares an available flight between a departure city and an arrival city, with the corresponding times. It is checked by `take-flight`.
- **`wait-slot ?slot`** – Indicates that a waiting slot is still available. Each execution of `wait-time` requires one slot and removes it in the effects; slots are not restored.

### Domain actions

- **`take-flight`** – It retains the conditions from Instance 04: current position and time, an available flight, valid temporal ordering, and a departure airport that is not closed. It updates the position and time and records the arrival city as visited.
- **`wait-time`** – Parameters: current time, next time and slot. It requires `current-time` at the first time point, `next-time` between the two time points, and `wait-slot` for the selected slot. Its effects advance time and remove the consumed slot. The position does not change. Since the Problem initializes three slots, the plan can contain at most three waiting actions.

### Problem structure

The Problem retains the 15 cities, 15 time points, departure from Milan at `tempo1`, temporal relations, available flights and five airport closures from Instance 04. It adds three objects (`slot1`, `slot2`, `slot3`) and initializes three `wait-slot` facts, representing the resources available for waiting. The goal is unchanged from Instance 04: reach Sydney at `tempo14` and visit New York, Los Angeles, Las Vegas and Tokyo.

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

Compared with Instance 04, the Domain adds `wait-slot` and modifies the parameters, preconditions and effects of `wait-time` so that each waiting action consumes one slot. The Problem adds three slot objects and makes them available initially. The flight network, airport closures and goal remain unchanged.

### Tools and execution

The project uses the ENHSP planner supplied by the instructor. The `enhsp25.jar` and `enhsp25-gui.jar` files are located in the repository root. Java must be installed and available in the system `PATH`.

**Launching the graphical interface:**

```bash
java -jar enhsp25-gui.jar
```

**Running from the terminal with GBFS and H-add:**

```bash
java -jar enhsp25.jar -o "Istanza_05/5_Domain_Flight Planning System_quinta istanza.pddl" -f "Istanza_05/5_Problem_Flight Planning System_quinta istanza.pddl" -s gbfs -h hadd
```

Run the command from the repository root. The paths are enclosed in quotation marks because the filenames contain spaces.

### Expected result

The planner must find a plan satisfying all goal conditions. The reference plan length reported in the project report is **9 actions**.

---


