(define (domain airbus)
 (:predicates
    (current-position ?town)
    (town-visited ?town)
    (current-time ?time)
    (next-time ?time1 ?time2)
    (time-earlier-than ?time1 ?time2)
    (airport-closed ?town ?time)
    (available-flight ?departtown ?arrivetown ?departime ?arrivetime)
 )

 (:action take-flight
  :parameters (?departtown ?arrivetown ?departtime ?arrivetime)
  :precondition
   (and
     (current-position ?departtown)
     (current-time ?departtime)
     (available-flight ?departtown ?arrivetown ?departtime ?arrivetime)
     (time-earlier-than ?departtime ?arrivetime)
     (not (airport-closed ?departtown ?departtime))
   )

  :effect
   (and
     (not (current-position ?departtown))
     (current-position ?arrivetown)
     (not (current-time ?departtime))
     (current-time ?arrivetime)
     (town-visited ?arrivetown)
   )
 )

 (:action wait-time
  :parameters (?time1 ?time2)
  :precondition
   (and
     (current-time ?time1)
     (next-time ?time1 ?time2)
   )

  :effect
   (and
     (not (current-time ?time1))
     (current-time ?time2)
   )
 )

)
