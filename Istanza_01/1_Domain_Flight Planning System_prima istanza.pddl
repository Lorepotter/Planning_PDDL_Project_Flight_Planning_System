(define (domain flights)
(:predicates
    (current-position ?town)
    (town-visited ?town)
    (current-time ?time)
    (next-time ?time1 ?time2)
    (available-flight ?departtown ?arrivetown ?departtime ?arrivetime)
 )

 (:action take-flight
  :parameters (?departtown ?arrivetown ?departtime ?arrivetime)
  :precondition (and
    (current-position ?departtown)
    (current-time ?departtime)
    (next-time ?departtime ?arrivetime)
    (available-flight ?departtown ?arrivetown ?departtime ?arrivetime)
  )
  :effect (and
    (not (current-position ?departtown))
    (not (current-time ?departtime))
    (current-position ?arrivetown)
    (current-time ?arrivetime)
    (town-visited ?arrivetown)
  )
 )

 (:action wait-time
  :parameters (?time1 ?time2)
  :precondition (and
    (current-time ?time1)
    (next-time ?time1 ?time2)
  )
  :effect (and
    (not (current-time ?time1))
    (current-time ?time2)
  )
 )

)
