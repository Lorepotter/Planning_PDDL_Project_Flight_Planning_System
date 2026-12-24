(define (problem flight)
(:domain airplane)
(:objects
milano
roma
londra
parigi
berlino
dubai
singapore
tokyo
bangkok
seoul
sydney
new-york
los-angeles
las-vegas
san-francisco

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
tempo11
tempo12
tempo13
tempo14
tempo15
)
(:init
(current-position san-francisco)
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
(next-time tempo10 tempo11)
(next-time tempo11 tempo12)
(next-time tempo12 tempo13)
(next-time tempo13 tempo14)
(next-time tempo14 tempo15)

(time-earlier-than tempo1 tempo2)
(time-earlier-than tempo2 tempo3)
(time-earlier-than tempo3 tempo4)
(time-earlier-than tempo4 tempo5)
(time-earlier-than tempo5 tempo6)
(time-earlier-than tempo6 tempo7)
(time-earlier-than tempo7 tempo8)
(time-earlier-than tempo8 tempo9)
(time-earlier-than tempo9 tempo10)
(time-earlier-than tempo10 tempo11)
(time-earlier-than tempo11 tempo12)
(time-earlier-than tempo12 tempo13)
(time-earlier-than tempo13 tempo14)
(time-earlier-than tempo14 tempo15)

(time-earlier-than tempo1 tempo3)
(time-earlier-than tempo2 tempo5)
(time-earlier-than tempo3 tempo6)
(time-earlier-than tempo4 tempo7)
(time-earlier-than tempo5 tempo8)
(time-earlier-than tempo6 tempo9)
(time-earlier-than tempo7 tempo10)
(time-earlier-than tempo7 tempo11)
(time-earlier-than tempo8 tempo11)
(time-earlier-than tempo8 tempo12)
(time-earlier-than tempo9 tempo12)
(time-earlier-than tempo9 tempo13)
(time-earlier-than tempo10 tempo13)
(time-earlier-than tempo10 tempo14)
(time-earlier-than tempo11 tempo14)
(time-earlier-than tempo11 tempo15)
(time-earlier-than tempo12 tempo15)
(time-earlier-than tempo13 tempo15)

(available-flight milano roma tempo1 tempo2)
(available-flight roma londra tempo3 tempo5)
(available-flight londra dubai tempo6 tempo9)
(available-flight dubai singapore tempo10 tempo13)
(available-flight milano parigi tempo2 tempo5)
(available-flight parigi berlino tempo6 tempo7)
(available-flight berlino londra tempo8 tempo10)
(available-flight singapore tokyo tempo14 tempo15)
(available-flight tokyo seoul tempo11 tempo12)
(available-flight seoul bangkok tempo13 tempo14)
(available-flight bangkok singapore tempo14 tempo15)
(available-flight san-francisco new-york tempo1 tempo3)
(available-flight new-york los-angeles tempo4 tempo7)
(available-flight los-angeles las-vegas tempo8 tempo9)
(available-flight las-vegas tokyo tempo10 tempo13)
(available-flight san-francisco singapore tempo2 tempo12)
(available-flight roma tokyo tempo7 tempo11)
(available-flight new-york tokyo tempo9 tempo13)
(available-flight berlino bangkok tempo10 tempo14)
(available-flight londra singapore tempo8 tempo12)
(available-flight roma singapore tempo5 tempo10)
(available-flight parigi dubai tempo7 tempo10)
(available-flight berlino singapore tempo9 tempo13)
(available-flight dubai tokyo tempo10 tempo13)
(available-flight tokyo singapore tempo13 tempo15)
(available-flight bangkok tokyo tempo11 tempo13)
(available-flight seoul singapore tempo14 tempo15)
(available-flight roma berlino tempo4 tempo6)
(available-flight berlino dubai tempo8 tempo11)
(available-flight new-york londra tempo5 tempo8)
(available-flight tokyo sydney tempo13 tempo15)
(available-flight singapore sydney tempo13 tempo15)
(available-flight bangkok sydney tempo10 tempo14)
(available-flight los-angeles singapore tempo9 tempo14)
(available-flight las-vegas san-francisco tempo10 tempo11)
(available-flight tokyo las-vegas tempo13 tempo15)
(available-flight bangkok los-angeles tempo11 tempo15)
(available-flight tokyo san-francisco tempo11 tempo15)
(available-flight seoul las-vegas tempo10 tempo14)
(available-flight bangkok roma tempo12 tempo15)
)
(:goal
(and
(current-position sydney)
(town-visited new-york)
(town-visited los-angeles)
(town-visited las-vegas)
(town-visited tokyo)
)
)
)
