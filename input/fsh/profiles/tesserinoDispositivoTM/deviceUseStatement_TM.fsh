Profile: DeviceUseStatementTelemonitoraggio
Parent: DeviceUseStatement
Id: DeviceUseStatementTelemonitoraggio
Description: "Profilo della DeviceUseStatement utilizzato per rappresentare il legame tra l'assistito e il dispositivo assegnato nell'ambito del telemonitoraggio."
* ^status = #draft
* status = #active
* subject only Reference(PatientTelemonitoraggio)
* timing[x] only Period 
* timingPeriod.start ^short = "Data di impianto del dispositivo in oggetto (data di assegnazione del paziente)"
* timingPeriod.end ^short = "Data di restituzione del dispositivo in oggetto"
* device only Reference(DeviceTelemonitoraggio)
* reasonReference only Reference(Condition)
* reasonReference ^short = "Patologia del paziente"