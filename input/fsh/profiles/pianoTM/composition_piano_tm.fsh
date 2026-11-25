Profile: CompositionPianoTM
Parent: Composition
Id: CompositionPianoTM
Description: "Profilo della Composition utilizzato per strutturare il documento del Piano di Telemonitoraggio, aggregando le sezioni cliniche dedicate al piano di cura e alle diagnosi."
* ^status = #draft
* subject ^definition = "Il soggetto a cui si riferisce la Composition, ad esempio un paziente sottoposto a monitoraggio remoto"
* title = "Piano di Telemonitoraggio" (exactly)
* title ^definition = "Titolo human-readable ufficiale per la Composition."

* encounter only Reference(EncounterTelemonitoraggio)


* identifier ^short = "Identificatore indipendente dalla versione."

* status ^short = "Stato di completezza della risorsa Composition. Lo stato della risorsa rappresenta anche lo stato del documento."

* type from vsTipologiaDocumentale (required)
* type ^short = "Tipo di Composition."

* subject only Reference(PatientTelemonitoraggio)

* encounter ^short = "Contesto in cui è stato generato il documento."

* date ^short = "Data di modifica della risorsa da parte del firmatario."

* author only Reference(PractitionerRoleTelemonitoraggio)
* author ^short = "Autore della Composition (Medico Refertante)."

* title ^short = "Titolo del documento"

* attester ^slicing.discriminator.type = #value
* attester ^slicing.discriminator.path = "mode"
* attester ^slicing.rules = #open
* attester ^short = "Professionisti che attestano la validità del documento. Se la risorsa è creata a fine documentale uno degli attester dovrebbe essere il firmatario, ovvero chi allega la firma digitale al documento."
* attester contains legalAuthenticator 1..1
* attester[legalAuthenticator].mode = #legal (exactly)
* attester[legalAuthenticator].time 1..
* attester[legalAuthenticator].time ^short = "Data di firma del documento"
* attester[legalAuthenticator].party 1..
* attester[legalAuthenticator].party only Reference(PractitionerRoleTelemonitoraggio)
* attester[legalAuthenticator].party ^short = "Medico firmatario del documento"

* relatesTo ^short = "Ulteriori documenti correlati"

* event.code ^short = "Tipologia di accesso"

* section.title ^short = "Titolo della sezione."
* section.code ^short = "Codice della sezione."

//Section
* section.entry 1..
* section ^slicing.discriminator.type = #value
* section ^slicing.discriminator.path = "code"
* section ^slicing.rules = #open
* section ^slicing.ordered = false
* section contains
    pianoDiCura 0..1 and
    diagnosi 0..1
* section[pianoDiCura] ^sliceName = "pianoDiCura"
* section[pianoDiCura].code = $loinc#18776-5 (exactly)
* section[pianoDiCura].entry only Reference(CarePlanPianoDiCuraTelemonitoraggio)
* section[diagnosi] ^sliceName = "diagnosi"
* section[diagnosi].code = $loinc#29548-5 (exactly)
* section[diagnosi].entry only Reference(ObservationPianoTelemonitoraggio)