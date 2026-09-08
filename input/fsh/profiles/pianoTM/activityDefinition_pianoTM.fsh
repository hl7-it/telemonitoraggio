Profile: ActivityDefinitionPianoTM
Parent: ActivityDefinition
Id: ActivityDefinitionPianoTM
Description: "Profilo dell'ActivityDefinition utilizzato per definire una singola attività pianificata nel contesto del telemonitoraggio, inclusi tempi, frequenza e parametri da rilevare."
* ^status = #draft
* description ^short = "Descrizione della prestazione pianificata"
* description ^definition = "Descrizione attività"

* extension contains NumberOfActivitiesPerCycle named numberOfActivitiesPerCycle 0..1

* code ^short = "Codice della prestazione pianificata."
* timing[x] only Timing
* timingTiming.repeat.count ^short = "Numero di cicli di attività previsti durante la durata del piano."
* timingTiming.repeat.duration ^short = "Durata del singolo ciclo."
* timingTiming.repeat.frequency ^short = "Frequenza e Numero di attivià per ciclo" //da rivedere
* timingTiming.repeat.frequency 0..
* timingTiming.repeat.timeOfDay ^short = "Fascia orario di svolgimento dell'attività programmata."

* observationRequirement only Reference(ObservationDefinitionPianoTM)
* observationRequirement ^short = "Elenco dei parametri da rilevare"
* observationRequirement ^definition = "Elenco di parametri da rilevare durante il telemonitoraggio."