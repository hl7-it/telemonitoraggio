Profile: PractitionerRoleTelemonitoraggio
Parent: PractitionerRole
Id: PractitionerRoleTelemonitoraggio
Title: "PractitionerRoleTelemonitoraggio"
Description: "Profilo del PractitionerRole utilizzato per rappresentare il ruolo professionale del personale sanitario coinvolto nella gestione dei percorsi di telemedicina e telemonitoraggio."
* ^version = "0.1.0"
* ^status = #active
* ^jurisdiction = urn:iso:std:iso:3166#IT

* identifier ^short = "Identificativo dell'operatore (e.g. Codice Fiscale, ID Regionale)"

* period ^short = "Il periodo durante il quale il professionista è autorizzato a svolgere questi ruoli"

* practitioner 1..
* practitioner only Reference(PractitionerTelemonitoraggio)
* practitioner ^short = "Dettagli dell'operatore"

* organization only Reference(OrganizationT1 or OrganizationT2 or OrganizationT3)
* organization ^short = "Organizzazione di Appartenenza"

* code ^short = "Ruoli che questo professionista può svolgere"

* specialty from vsspecialityPractitionerRole (required)