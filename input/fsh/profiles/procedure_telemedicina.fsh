Profile: ProcedureTelemonitoraggio
Parent: Procedure
Id: ProcedureTelemonitoraggio
Description:  "Profilo della Procedure utilizzato per rappresentare le procedure cliniche o assistenziali eseguite nel contesto della telemedicina."

* ^status = #draft
* extension contains http://hl7.org/fhir/StructureDefinition/procedure-method named modalitaEsecuzioneProcedura 0..1
* extension[modalitaEsecuzioneProcedura] ^short = "Modalità esecuzione procedura operativa"
* basedOn ^short = "La richiesta su cui si basa questa procedura"
* partOf only Reference(Procedure or ObservationTelemonitoraggio)
* status ^comment = "Il codice \"unknown\" non deve essere utilizzato per comunicare altri stati.  Il codice \"unknown\" deve essere usato quando si applica uno degli stati, ma il sistema autore non conosce lo stato attuale della procedura.\n\nQuesto elemento è etichettato come modificatore perché lo stato contiene codici che contrassegnano la risorsa come non valida al momento."
* code ^short = "Codice della prestazione eseguita"
* code from VsCatalogoNazionalePrestazioni (required)
* subject only Reference(PatientTelemonitoraggio)
* subject ^short = "Paziente coinvolto nella procedura"
* performed[x] only Period
* performed[x] ^short = "Data e ora della prestazione eseguita."
* recorder ^short = "Chi ha registrato la procedura"
* performer ^short = "Le persone che hanno eseguito la procedura"
* performer.actor only Reference(PractitionerTelemonitoraggio or PractitionerRoleTelemonitoraggio or OrganizationT1 or Patient or DeviceTelemonitoraggio)
* outcome ^short = "Parametri rilevanti al fine di caratterizzare la procedura"
* outcome.text ^short = "Testo libero per la relazione alla fine della procedura"
* usedReference ^short = "Strumentazione utilizzata nel corso della procedura"
* usedReference only Reference(DeviceTelemonitoraggio)
* category ^short = "procedura operativa eseguita"
* note ^short = "Note"