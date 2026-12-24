(define (problem flight)
(:domain boeing)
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

slot1
slot2
slot3
)

(:init
(current-position milano)
(current-time tempo1)

(airport-closed san-francisco tempo2)
(airport-closed londra tempo8)
(airport-closed tokyo tempo11)
(airport-closed singapore tempo13)
(airport-closed dubai tempo10)

(wait-slot slot1)
(wait-slot slot2)
(wait-slot slot3)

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
(time-earlier-than tempo3 tempo5)
(time-earlier-than tempo4 tempo7)
(time-earlier-than tempo5 tempo8)
(time-earlier-than tempo6 tempo9)
(time-earlier-than tempo7 tempo10)
(time-earlier-than tempo8 tempo11)
(time-earlier-than tempo8 tempo12)
(time-earlier-than tempo9 tempo13)
(time-earlier-than tempo10 tempo14)
(time-earlier-than tempo12 tempo14)
(time-earlier-than tempo11 tempo15)
(time-earlier-than tempo12 tempo15)

(available-flight milano roma tempo1 tempo3)
(available-flight milano san-francisco tempo1 tempo2)
(available-flight milano dubai tempo2 tempo5)
(available-flight milano parigi tempo2 tempo5)
(available-flight roma londra tempo3 tempo5)
(available-flight roma berlino tempo4 tempo7)
(available-flight roma singapore tempo5 tempo8)
(available-flight roma tokyo tempo7 tempo10)
(available-flight parigi berlino tempo5 tempo6)
(available-flight parigi dubai tempo6 tempo9)
(available-flight parigi singapore tempo8 tempo12)
(available-flight berlino londra tempo7 tempo10)
(available-flight berlino dubai tempo8 tempo11)
(available-flight berlino singapore tempo9 tempo13)
(available-flight berlino bangkok tempo10 tempo14)
(available-flight londra dubai tempo6 tempo9)
(available-flight londra singapore tempo8 tempo12)
(available-flight londra tokyo tempo8 tempo11)
(available-flight dubai singapore tempo10 tempo13)
(available-flight dubai tokyo tempo10 tempo14)
(available-flight dubai bangkok tempo11 tempo15)
(available-flight singapore tokyo tempo13 tempo15)
(available-flight singapore sydney tempo13 tempo14)
(available-flight tokyo singapore tempo13 tempo15)
(available-flight tokyo sydney tempo12 tempo14)
(available-flight tokyo seoul tempo11 tempo12)
(available-flight tokyo las-vegas tempo12 tempo14)
(available-flight seoul bangkok tempo13 tempo14)
(available-flight seoul singapore tempo14 tempo15)
(available-flight seoul las-vegas tempo10 tempo14)
(available-flight bangkok singapore tempo14 tempo15)
(available-flight bangkok tokyo tempo11 tempo13)
(available-flight bangkok sydney tempo10 tempo14)
(available-flight bangkok los-angeles tempo11 tempo14)
(available-flight san-francisco new-york tempo3 tempo5)
(available-flight san-francisco new-york tempo2 tempo3)
(available-flight san-francisco singapore tempo2 tempo12)
(available-flight new-york los-angeles tempo6 tempo9)
(available-flight new-york tokyo tempo9 tempo13)
(available-flight new-york londra tempo5 tempo8)
(available-flight los-angeles las-vegas tempo10 tempo11)
(available-flight los-angeles singapore tempo9 tempo14)
(available-flight las-vegas tokyo tempo11 tempo12)
(available-flight las-vegas san-francisco tempo10 tempo11)
)

(:goal
(and
(current-position sydney)
(current-time tempo14)
(town-visited new-york)
(town-visited los-angeles)
(town-visited las-vegas)
(town-visited tokyo)
)
)
)
