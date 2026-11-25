Profile: EncounterTelemonitoraggio
Parent: Encounter
Id: EncounterTelemonitoraggio
Description: "Profilo dell'Encounter utilizzato per rappresentare l'evento clinico o assistenziale legato alla telemedicina. Distingue il contesto temporale, l'episodio di cura e gli elementi di pianificazione associati."
* ^status = #draft

* extension contains
    actual-period named periodoEffettivo 0..1 and
    planned-start-date named dataInizioPianificata 0..1 and
    planned-end-date named dataFinePianificata 0..1 
* extension[periodoEffettivo] ^short = "Periodo effettivo della visita"
* extension[periodoEffettivo] ^definition = "Periodo temporale che rappresenta l'inizio e la fine effettiva della visita."
* extension[dataInizioPianificata] ^short = "Data di inizio pianificata"
* extension[dataInizioPianificata] ^definition = "Data e ora pianificate di inizio visita (es. data di ammissione)."
* extension[dataFinePianificata] ^short = "Data di fine pianificata"
* extension[dataFinePianificata] ^definition = "Data e ora pianificate di fine visita (es. data di dimissione)."

* identifier 1..
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier contains codiceNosologico 0..1
* identifier[codiceNosologico].system = "http://agenas.gov.it/sid/codiceNosologico" (exactly)

* type ^short = "Disciplina specialistica ambulatoriale"
* type from ValueSet_specialita_PractitionerRole (required)
 
* status ^short = "Descrizione attributo: Stato attuale dell'incontro. Possibili valori: planned | arrived | triaged | in-progress | onleave | finished | cancelled"
* status ^definition = "Descrizione attributo: Stato attuale dell'incontro. Possibili valori: planned | arrived | triaged | in-progress | onleave | finished | cancelled"

* class ^short = "Classificazione dell'incontro con il paziente."

* priority ^short = "Indica la priorità della richiesta."
* priority.coding ^short = "Codice definito da un sistema terminologico"
* priority.coding.system ^short = "Identità del sistema terminologico"

* subject ^short = "Paziente coinvolto nell'incontro"
* subject only Reference(PatientTelemonitoraggio)

* basedOn only Reference(ServiceRequestTelemonitoraggio) 
* basedOn ^short = "La richiesta che ha avviato la visita"

* participant ^short = "Altre figura tecnica coinvolte"
* participant.individual only Reference(PractitionerTelemonitoraggio)

* period ^short = "Data di inizio e di fine dell'incontro"

* reasonReference ^short = "Motivo scatenante l'incontro"
* reasonReference only Reference(ConditionTelemonitoraggio or ProcedureTelemonitoraggio)

* location ^short = "Elenco delle location gestite in questa visita"
* location.location ^short = "reference a Location"

* serviceProvider ^short = "Organizzazione che eroga il il servizio"
* serviceProvider only Reference(OrganizationT1)