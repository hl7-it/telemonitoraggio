Profile: CarePlanRelazioneFinaleTM
Parent: CarePlan
Id: CarePlanRelazioneFinaleTM
Description: "Profilo del CarePlan utilizzato per documentare il percorso assistenziale associato alla Relazione Finale di Telemonitoraggio."
* ^status = #draft
* identifier 1..
* identifier ^short = "Codice identificativo del Piano"
* subject 1..
* subject only Reference(PatientTelemonitoraggio)
* subject ^short = "Per chi è destinato il piano di cura"
* activity ^short = "Azione da attuare come parte del piano"
* activity.outcomeReference only Reference(ObservationRelazioneFinaleTm)
* activity.outcomeReference ^short = "parametro rilevato"
