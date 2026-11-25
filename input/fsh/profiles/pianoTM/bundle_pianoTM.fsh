Profile: BundlePianoTM
Parent: Bundle
Id: BundlePianoTM
Description: "Profilo del Bundle utilizzato per rappresentare il documento di Piano di Telemonitoraggio. Contiene la Composition principale e tutte le risorse cliniche, organizzative e di supporto necessarie alla piena comprensione del piano previsto."
* ^status = #draft

* identifier 1..1
* identifier ^short = "Identificativo univoco del piano di telemonitoraggio."

* type = #document (exactly)
* entry ^slicing.discriminator[0].type = #type
* entry ^slicing.discriminator[0].path = "resource"
* entry ^slicing.ordered = false
* entry ^slicing.rules = #open
* entry contains
    composition 1..1 and
    carePlan 0..* and
    patient 1..1 and
    practitionerRole 0..* and
    organization 0..* and
    practitioner 0..* and
    encounter 0..1 and
    device 0..* and
    serviceRequest 0..1 and
    observation 0..*

* entry.resource 1..
* entry[composition].resource only CompositionPianoTM
* entry[carePlan].resource only CarePlanPianoDiCuraTelemonitoraggio
* entry[patient].resource only PatientTelemonitoraggio
* entry[practitionerRole].resource only PractitionerRoleTelemonitoraggio
* entry[organization].resource only OrganizationT2
* entry[practitioner].resource only PractitionerTelemonitoraggio
* entry[device].resource only DeviceTelemonitoraggio
* entry[observation].resource only ObservationPianoTelemonitoraggio
* entry[serviceRequest].resource only ServiceRequestTelemonitoraggio
* entry[encounter].resource only EncounterTelemonitoraggio