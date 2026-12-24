(define (problem flight)
 (:domain plane)
(:objects
  milano
  londra
  dubai
  singapore
  tokyo
  bangkok
  seoul
  new-york
  los-angeles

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

   (time-earlier-than tempo1 tempo2)
   (time-earlier-than tempo2 tempo3)
   (time-earlier-than tempo3 tempo4)
   (time-earlier-than tempo4 tempo5)
   (time-earlier-than tempo5 tempo6)
   (time-earlier-than tempo6 tempo7)
   (time-earlier-than tempo7 tempo8)
   (time-earlier-than tempo8 tempo9)
   (time-earlier-than tempo9 tempo10)

   (time-earlier-than tempo1 tempo4)
   (time-earlier-than tempo2 tempo5)
   (time-earlier-than tempo3 tempo5)
   (time-earlier-than tempo4 tempo7)
   (time-earlier-than tempo4 tempo8)
   (time-earlier-than tempo5 tempo9)
   (time-earlier-than tempo6 tempo8)
   (time-earlier-than tempo6 tempo9)
   (time-earlier-than tempo7 tempo9)
   (time-earlier-than tempo8 tempo10)
   (time-earlier-than tempo5 tempo7)
   (time-earlier-than tempo6 tempo7)
   (time-earlier-than tempo8 tempo9)
   (time-earlier-than tempo9 tempo10)
   
   (available-flight milano londra tempo1 tempo2)
   (available-flight londra dubai tempo3 tempo5)
   (available-flight dubai singapore tempo6 tempo8)
   (available-flight milano dubai tempo1 tempo4)
   (available-flight milano new-york tempo2 tempo5)
   (available-flight milano tokyo tempo3 tempo4)
   (available-flight londra singapore tempo5 tempo9)
   (available-flight londra tokyo tempo4 tempo8)
   (available-flight londra bangkok tempo4 tempo7)
   (available-flight dubai bangkok tempo5 tempo7)
   (available-flight dubai seoul tempo6 tempo9)
   (available-flight bangkok singapore tempo8 tempo9)
   (available-flight bangkok tokyo tempo7 tempo9)
   (available-flight tokyo singapore tempo8 tempo10)
   (available-flight tokyo seoul tempo8 tempo9)
   (available-flight singapore seoul tempo9 tempo10)
   (available-flight seoul tokyo tempo9 tempo10)
   (available-flight milano new-york tempo1 tempo4)
   (available-flight new-york los-angeles tempo6 tempo7)
   (available-flight los-angeles tokyo tempo9 tempo10)
 )

 (:goal
  (and
   (current-position singapore)
   (town-visited londra)
   (town-visited dubai)
  )
 )

)
