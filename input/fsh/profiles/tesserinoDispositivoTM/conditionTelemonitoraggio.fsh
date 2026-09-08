Profile: ConditionTelemonitoraggio
Parent: Condition
Id: ConditionTelemonitoraggio
Description: "Profilo della Condition utilizzato per rappresentare le condizioni cliniche o i problemi di salute associati al percorso di Telemonitoraggio."
* code ^short = "Patologia paziente."
* code from ValueSet_DiagnosiICD9CM (required)
* subject only Reference(PatientTelemonitoraggio)