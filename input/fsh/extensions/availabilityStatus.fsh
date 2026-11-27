Extension: availabiltyStatus
Id: availabiltyStatus
Title: "Risultato check tecnico"
Description: "Indica il risultato ottenuto dal check tecnico."
* valueCodeableConcept from VsDeviceAvailabilityStatus (extensible)

//-------------------------------------------------------------------------

CodeSystem: CsDeviceAvailabilityStatus
Id: cs-device-availability-status
Title: "Device Availability Status"
Description: "Stato di disponibilità del dispositivo rilevato in esito al check tecnico (allineato a FHIR R5 Device.availabilityStatus)."

* ^status = #active
* ^experimental = false
* ^caseSensitive = true
* ^content = #complete

* #lost "Lost" "The device was lost."
* #damaged "Damaged" "The device has been damaged."
* #destroyed "Destroyed" "The device has been destroyed."
* #available "Available" "The device is available."


ValueSet: VsDeviceAvailabilityStatus
Id: vs-device-availability-status
Title: "Device Availability Status"
Description: "Valori ammessi per lo stato di disponibilità del dispositivo."

* ^status = #active
* ^experimental = false
* include codes from system CsDeviceAvailabilityStatus


