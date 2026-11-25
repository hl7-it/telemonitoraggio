// Alias: $CarePlan_Report_Rilevazione_TM = http://hl7.it/fhir/StructureDefinition/CarePlan_ReportRilevazioneTM

Profile: CompositionReportRilevazioneTM
Parent: CompositionTelemedicina
Id: CompositionReportRilevazioneTM
Description: "Profilo della Composition utilizzato per strutturare il Report Rilevazione Telemonitoraggio, aggregando i dati raccolti e le sezioni informative rilevanti."
* ^status = #draft
* type = $loinc#64296-7 (exactly)

* encounter only Reference(EncounterTelemonitoraggio)

* section ^slicing.discriminator.type = #value
* section ^slicing.discriminator.path = "code"
* section ^slicing.rules = #open
* section contains
    pianoDiCura 0..1

* section.entry 1..
* section[pianoDiCura] ^sliceName = "pianoDiCura"
* section[pianoDiCura].code = $loinc#18776-5 (exactly)
* section[pianoDiCura].entry only Reference(CarePlanPianoDiCuraTelemonitoraggio)