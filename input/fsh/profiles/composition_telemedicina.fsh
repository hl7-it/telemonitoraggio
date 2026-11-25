Profile: CompositionTelemedicina
Parent: Composition
Id: CompositionTelemedicina
Title: "Composition Telemedicina"
Description: "Profilo base della Composition utilizzato per i documenti clinici prodotti nell'ambito della telemedicina."
* ^status = #draft

* subject only Reference(PatientTelemonitoraggio)
* subject ^short = "Il soggetto a cui si riferisce la Composition, ad esempio un paziente sottoposto a monitoraggio remoto."

* encounter ^short = "Contesto in cui è stato generato il documento."

* author only Reference(PractitionerRoleTelemonitoraggio)
* author ^short = "Autore della Composition."

* attester ^slicing.discriminator.type = #value
* attester ^slicing.discriminator.path = "mode"
* attester ^slicing.rules = #open
* attester ^short = "Professionisti che attestano la validità del documento. Se la risorsa è creata a fine documentale uno degli attester dovrebbe essere il firmatario, ovvero chi allega la firma digitale al documento."
* attester contains legalAuthenticator 0..1
* attester[legalAuthenticator].mode = #legal (exactly)
* attester[legalAuthenticator].time 1..
* attester[legalAuthenticator].time ^short = "Data di firma del documento"
* attester[legalAuthenticator].party 1..
* attester[legalAuthenticator].party only Reference(PractitionerRoleTelemonitoraggio)
