Profile: CompositionTesserinoDispositiviTM
Parent: CompositionTelemedicina
Id: CompositionTesserinoDispositiviTM
Description: "Profilo della Composition utilizzato per strutturare il Tesserino Dispositivi Telemonitoraggio e raccogliere i riferimenti ai dispositivi assegnati."
* ^status = #draft
// Capire come gestire il type (non è possibie mettere 0..1)
// * type 0..1
* encounter only Reference(EncounterTelemonitoraggio)
* section ^slicing.discriminator.type = #value
* section ^slicing.discriminator.path = "code"
* section ^slicing.rules = #open
* section contains informazioniDevice 1..1
* section[informazioniDevice] ^sliceName = "informazioniDevice"
* section[informazioniDevice].code = $loinc#104972-5 (exactly)
* section[informazioniDevice].entry only Reference(DeviceUseStatementTelemonitoraggio)

