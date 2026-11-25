Profile: ObservationTelemonitoraggio
Parent: Observation
Id: ObservationTelemonitoraggio
Description: "Profilo base dell'Observation utilizzato per rappresentare misurazioni, esami e parametri clinici raccolti nel contesto della telemedicina."
* ^version = "1.0.0"
* ^status = #draft
* effective[x] ^short = "Data di rilevazione del parametro"

* code ^short = "Codice del parametro rilevato durante l'attività di telemonitoraggio"
* method ^short = "Metodo utilizzato per la rilevazione del parametro"
* method ^definition = "Metodo utilizzato per la rilevazione del parametro"
* referenceRange ^short = "Soglia di allarme configurata sullo strumento"
* referenceRange ^definition = "Valori predefiniti per parametri che, se superati, indicano un potenziale rischio per il paziente."
* referenceRange.text ^short = "Testo descrittivo delle regole di comportamento in violazione delle soglie"

* device ^short = "Device utilizzato per la rilevazione del parametro."
* device only Reference(DeviceTelemonitoraggio)

* value[x] ^short = "Valore del parametro rilevato."