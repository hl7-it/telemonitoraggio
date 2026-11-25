Profile: CarePlanPianoDiCuraTelemonitoraggio
Parent: CarePlan
Id: CarePlanPianoDiCuraTelemonitoraggio
Description: "Profilo del CarePlan utilizzato per descrivere il piano di cura previsto nel contesto del telemonitoraggio, includendo le attività programmati e i parametri clinici da monitorare."
* ^status = #draft

* extension contains
    TipoProgrammazione named tipoProgrammazione 0..1 and
    CarePlanStato named statoDelPiano 0..1
* extension[tipoProgrammazione] ^short = "Tipologia di programmazione"
* extension[tipoProgrammazione] ^definition = "Indica se il piano delle attività è di prima programmazione o di riprogrammazione."
* extension[statoDelPiano] ^short = "Stato di redazione del piano"
* extension[statoDelPiano] ^definition = "Indica se il piano è una prima stesura, un rinnovo o una modifica."

* identifier 1..
* identifier ^short = "Codice identificativo del Piano"
* identifier ^definition = "Identificativi aziendali assegnati a questo piano di cura dall'esecutore o da altri sistemi, che rimangono costanti man mano che la risorsa viene aggiornata e propagata da server a server."

* category from tipologia-piano 
* category ^short = "Tipologia di Piano"

* subject only Reference(PatientTelemonitoraggio)
* subject ^short = "Per chi è destinato il piano di cura"
* subject ^definition = "Identifica il paziente la cui cura prevista è descritta dal piano."

* period ^short = "Durata prevista del piano delle attività"

* author only Reference(PractitionerRoleTelemonitoraggio)
* author ^short = "Autore del piano di cura del paziente"
* author ^definition = "Autore del piano di cura del paziente. Quando popolato l'autore è il responsabile del piano di cura."

* replaces ^short = "Piano assistenziale precedente sostituito in caso di riprogrammazione."

* activity ^short = "Azione da attuare come parte del piano"
* activity ^definition = "Identifica un'azione pianificata da attuare come parte del piano."
* activity.detail.code ^short = "Codice e descrizione dell'attività del piano di Telemonitoraggio." 
* activity ^short = "Azione da attuare come parte del piano di Telemonitoraggio"
* activity.detail.extension contains
    ActivityType named tipologiaAttivita 0..1 and
    ActivityNumberOfCycles named numeroCicli 0..1 and
    ActivityCycleDuration named durataCiclo 0..1 and
    ActivityNumberPerCycle named numeroAttivitaPerCiclo 0..1
* activity.detail.extension[tipologiaAttivita] ^short = "Tipologia di attività"
* activity.detail.extension[numeroCicli] ^short = "Numero di cicli"
* activity.detail.extension[durataCiclo] ^short = "Durata del ciclo"
* activity.detail.extension[numeroAttivitaPerCiclo] ^short = "Numero di attività per ciclo"
* activity.detail.code ^short = "Codice e descrizione dell'attività del piano di Telemonitoraggio."
* activity.detail.scheduledTiming.repeat ^short = "Ripetizione temporale dell'attività del piano di Telemonitoraggio."
* activity.detail.scheduledTiming.repeat.timeOfDay ^short = "Orario specifico della ripetizione dell'attività del piano di Telemonitoraggio."
* activity.detail.performer ^short = "Dispositivo per il telemonitoraggio"
* activity.detail.performer ^definition = "Dispositivo per il telemonitoraggio che raccoglie e trasmette dati clinici in tempo reale, supportando il monitoraggio remoto del paziente."
* activity.detail.reasonReference ^short = "Parametri necessari per l'esecuzione delle attività."
* activity.detail.reasonReference only Reference(ObservationTelemonitoraggio)

* activity.outcomeReference only Reference(ObservationTelemonitoraggio)
* activity.outcomeReference ^short = "Parametro rilevato durante il telemonitoraggio."

* note ^short = "Permette di indicare che si tratta della prima stesura, di un rinnovo o di una modifica del piano delle attività"