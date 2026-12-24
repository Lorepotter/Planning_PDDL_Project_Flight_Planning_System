(define (problem flight)
 (:domain flights)

 (:objects
  milano
  londra
  parigi
  roma
  palermo
  venezia
  manchester
  nizza
  madrid
  barcellona

  tempo1
  tempo2
  tempo3
  tempo4
  tempo5
  tempo6
  tempo7
  tempo8
  tempo9
  tempo10
 )

 (:init
   (current-position milano)
   (current-time tempo1)
   
  (next-time tempo1 tempo2)
   (next-time tempo2 tempo3)
   (next-time tempo3 tempo4)
   (next-time tempo4 tempo5)
   (next-time tempo5 tempo6)
   (next-time tempo6 tempo7)
   (next-time tempo7 tempo8)
   (next-time tempo8 tempo9)
   (next-time tempo9 tempo10)
   
   (available-flight milano parigi tempo1 tempo2)
   (available-flight parigi barcellona tempo3 tempo4)
   (available-flight barcellona palermo tempo5 tempo6)
   (available-flight milano roma tempo1 tempo2)
   (available-flight roma madrid tempo3 tempo4)
   (available-flight madrid palermo tempo5 tempo6)
   (available-flight roma londra tempo2 tempo3)
   (available-flight londra  nizza tempo4 tempo5)
   (available-flight milano venezia tempo2 tempo3)
   (available-flight venezia manchester tempo4 tempo5)
   (available-flight nizza madrid  tempo6 tempo7)
   (available-flight parigi madrid tempo4 tempo5)
   (available-flight manchester londra tempo5 tempo6)
   (available-flight londra palermo tempo6 tempo7)
   (available-flight nizza barcellona tempo5 tempo6)
)

 (:goal
  (and
   (current-position palermo)
   (town-visited parigi)
   (town-visited madrid)
  )
 )
)
