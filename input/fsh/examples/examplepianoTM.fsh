//Esempio del paziente nel contesto del telemonitoraggio
Instance: PatientTelemonitoraggioExample
InstanceOf: PatientTelemonitoraggio
Description: "Esempio di paziente nel contesto del telemonitoraggio"
Usage: #example
* id = "2e7e0fe3-f0bf-4e0a-8228-b8e7fcec8c82"
// * extension[luogoNascita].valueAddress.extension[residenza].valueBoolean = true
// * extension[luogoNascita].valueAddress.line[+].extension[odonimo].valueString = "Via della Vittoria"
//* extension[luogoNascita].valueAddress.line[=].extension[houseNumber].valueString = "1"
* extension[luogoNascita].valueAddress.line[0] = "Via della Vittoria, 1"
* extension[luogoNascita].valueAddress.city = "Milano"
* extension[luogoNascita].valueAddress.postalCode = "20100"
* extension[luogoNascita].valueAddress.country = "IT"
* extension[luogoNascita].valueAddress.state = "Italia"

* identifier
  * system = "http://hl7.it/sid/codiceFiscale"
  * value = "RSSMRA71E01F205E" 

* name.family = "Rossi"
* name.given = "Maria"

* telecom[0].system = #phone
* telecom[0].value = "3331245678"

* telecom[1].system = #email
* telecom[1].value = "maria.rossi@mail.com"
* birthDate = "1971-05-01"
* gender = #female
* address.city = "Milano"
* address.country = "IT"
* address.postalCode = "20100"
* address.line = "Via della Libertà, 52"
* address.use = #home
* address.state = "Italia"
//* address.extension[residenza].valueBoolean = true
//* address.extension[certificazioneIndirizzo].extension[who].valueCodeableConcept = https://www.hl7.it/fhir/terminology/CodeSystem/it-tipoEntita#gov
//* address.line.extension[dugCode].valueCodeableConcept  = $istat-DUG-CS#67 "via"
* contact[0].name.family = "Rossi"
* contact[0].name.given = "Luigi"
* contact[1].name.family = "Bianchi"
* contact[1].name.given = "Maria"
* contact[0].relationship.coding.code = #C
* contact[0].relationship.coding.system = "http://terminology.hl7.org/CodeSystem/v2-0131"
* contact[0].relationship.coding.display = "Emergency Contact"
* contact[1].relationship.coding.code = #C
* contact[1].relationship.coding.system = "http://terminology.hl7.org/CodeSystem/v2-0131"
* contact[1].relationship.coding.display = "Emergency Contact"
* contact[0].telecom.system = #phone
* contact[0].telecom.value = "3312345567"
* contact[1].telecom.system = #phone
* contact[1].telecom.value = "3311234598"

Instance: PractitionerRoleTelemonitoraggioConsulenteExample
InstanceOf: PractitionerRoleTelemonitoraggio
Description: "Esempio di practitionerRole nel contesto della Telemonitoraggio"
Usage: #example
* organization = Reference(AslRoma1)
* practitioner = Reference(PractitionerTelemonitoraggioConsulenteExample)
* specialty = csspecialityPractitionerRole#01 "Allergologia"
* id = "9f1a2b87-7d4c-4a65-8fc7-e8b56f7312f5"

Instance: PractitionerTelemonitoraggioConsulenteExample
InstanceOf: PractitionerTelemonitoraggio
Description: "Esempio di practitioner nel contesto della Telemonitoraggio"
Usage: #example
* id = "d37c3d0a-96d9-4de5-873c-68b6c1c64db2"
* name.given = "John"
* name.family = "Cena"
* identifier
  * system = "http://hl7.it/sid/codiceFiscale"
  * value = "RSSMRA71E01F205E" 

Instance: AslRoma1
InstanceOf: OrganizationT1
Title: "ASL Roma 1"
Description: "Esempio di Azienda Sanitaria Locale (ASL)"
Usage: #example
* id = "asl-roma-1"
* name = "ASL Roma 1"
* identifier[asl].system = "http://hl7.it/sid/fls"
* identifier[asl].value = "RM0011"
* identifier[aslRegione].system = "https://www.hl7.it/fhir/terminology/ValueSet/uri-idAslRegione"
* identifier[aslRegione].value = "RM1"
* identifier[partitaIva].system = "http://hl7.it/sid/partitaIva"
* identifier[partitaIva].value = "12345678901"
* identifier[codiceFiscale].system = "http://hl7.it/sid/codiceFiscale"
* identifier[codiceFiscale].value = "01234567890"


Instance: PresidioSandroPertini
InstanceOf: OrganizationT2
Title: "Presidio Sandro Pertini"
Description: "Esempio di Presidio ospedaliero facente parte di ASL Roma 1"
Usage: #example

* id = "osp-pertini"
* name = "Ospedale Sandro Pertini"
* partOf = Reference(Organization/asl-roma-1)
* identifier.system = "http://hl7.it/sid/hsp"
* identifier.value = "HSP00123"


Instance: UOCardiologiaPertini
InstanceOf: OrganizationT3
Title: "U.O. Cardiologia - Ospedale Pertini"
Description: "Esempio di Unità Operativa di Cardiologia afferente all'Ospedale Pertini"
Usage: #example

* id = "uo-cardiologia-pertini"
* name = "U.O. Cardiologia"
* partOf = Reference(Organization/osp-pertini)
* identifier.system = "http://hl7.it/sid/hsp"
* identifier.value = "UO12345"

Instance: Device-Pulsossimetro-Esempio
InstanceOf: DeviceTelemonitoraggio
Usage: #example
Title: "Pulsossimetro - Esempio"
Description: "Esempio di device di teleassistenza per monitoraggio SpO2"
* id = "7cbbe77d-dcdb-409b-a215-pulsioss"
* status = #active
* identifier[0].system = "http://example.org/fhir/id/device"
* identifier[0].value = "DEV-SPO2-0021"

* udiCarrier.deviceIdentifier = "98765432109876"
* udiCarrier.carrierHRF = "(01)98765432109876(21)SNSPO20021(10)BATCH9"

* manufacturer = "Meditech Italia S.r.l."
* manufactureDate = "2023-11-02"
* expirationDate = "2028-11-01"
* lotNumber = "BATCH9"
* serialNumber = "SNSPO20021"

* deviceName[modelloDelDevice].name = "Meditech OxiCare Pro"
* deviceName[modelloDelDevice].type = http://hl7.org/fhir/device-nametype#model-name "Model name"

/*
  PIANO DI TELEMONITORAGGIO: Caso d’uso: Scompenso cardiaco in follow-up (Telemonitoraggio di Tipo I)
  Paziente: Maria Rossi (67 anni), dimessa da 10 giorni dopo riacutizzazione di scompenso cardiaco (HFrEF).
  Obiettivo del TM: intercettare precocemente segni di congestione e variazioni pressorie/frequenza.
  Parametri e frequenze:
  - Peso: 1 volta/die (mattina, a digiuno).
  - PA e FC: 1 volta/die.
  - SpO₂: 1 volta/die (a riposo).
  - Durata iniziale del piano: 30 giorni (rinnovabile).
  - Attori: Medico referente ambulatorio scompenso; infermieri territoriali; caregiver.
  - Dispositivi domiciliari: bilancia connessa (BLE→gateway), sfigmomanometro BT, pulsossimetro BT.
  - Modalità di revisione dati: revisione periodica (giornaliera/settimanale) secondo protocollo; nessuna gestione “real-time” degli allarmi (Tipo I).
*/

//**********Helper Res di telemonitoraggio**********

Instance: RoleMedicoBianchiTM
InstanceOf: PractitionerRoleTelemonitoraggio
Description: "Esempio di practitionerRole nel contesto del Telemonitoraggio"
Usage: #example
* practitioner = Reference(MedicoBianchi)         
* organization = Reference(PresidioSandroPertini)
* active = true
* id = "practrole-bianchi-tm"
* period.start = "2025-01-01"
* period.end = "2026-12-31"
* code[0].text = "Medico Referente Telemonitoraggio"
* specialty = csspecialityPractitionerRole#07 "Cardiochirurgia"

Instance: MedicoBianchi
InstanceOf: PractitionerTelemonitoraggio
Description: "Esempio di practitioner nel contesto del Telemonitoraggio"
Usage: #example
* id = "pract-bianchi"
* name[0].family = "Bianchi"
* name[0].given[0] = "Laura"
* identifier
  * system = "http://hl7.it/sid/codiceFiscale"
  * value = "BNCLRA71E41D612A"

// ===== Fabbricante (profilo: OrganizationFabbricante) =====
Instance: OrgFab-AcmeHealth
InstanceOf: OrganizationFabbricante
Description: "Esempio di azienda produttrice di device nel contesto del telemonitoraggio"
Usage: #example
* identifier[0].system = "http://hl7.it/sid/partitaIVA"
* identifier[0].value = "09876543210"
* name = "Acme Health S.p.A."
* address[0].line[0] = "Via delle Industrie 12"
* address[0].city = "Milano"
* address[0].district = "MI"         
* address[0].state = "Lombardia"     
* address[0].postalCode = "20100"
* address[0].country = "IT"
* telecom[Website].system = #url
* telecom[Website].value = "https://www.acmehealth.example.it"


// ===== DeviceDefinition conformi a DeviceDefinitionTelemonitoraggio =====

// --- Bilancia connessa ACME-B100 ---
Instance: DevDef-Bilancia-B100
InstanceOf: DeviceDefinitionTelemonitoraggio
Description: "Esempio di deviceDefinition per il dispositivo bilancia ACME-B100 nel contesto del telemonitoraggio"
Usage: #example
* manufacturerReference = Reference(OrgFab-AcmeHealth)
* modelNumber = "ACME-B100"
* type = $sct#39857003 "Weighing patient"

// * property[tipoAlimentazione].type.text = "Tipo di alimentazione"
// * property[tipoAlimentazione].type = CSTipoPropertyDeviceDefinitionTM#tipoAlimentazione "Tipo di alimentazione"
// * property[tipoAlimentazione].valueCode.coding[0].system = $csTipoAlimentazione
// * property[tipoAlimentazione].valueCode.coding[0].code = #BAT
// * property[tipoAlimentazione].valueCode.coding[0].display = "Batterie"

// * property[tipoCollegamento].type.text = "Tipo di collegamento"
// * property[tipoCollegamento].type = CSTipoPropertyDeviceDefinitionTM#tipoCollegamento "Tipo di collegamento"
// * property[tipoCollegamento].valueCode.coding[0].system = $csTipoCollegamento
// * property[tipoCollegamento].valueCode.coding[0].code = #BLE
// * property[tipoCollegamento].valueCode.coding[0].display = "Bluetooth Low Energy"

// --- Sfigmomanometro BT ACME-P200 ---
Instance: DevDef-Sfigmo-P200
InstanceOf: DeviceDefinitionTelemonitoraggio
Description: "Esempio di deviceDefinition per il dispositivo Sfigmomanometro ACME-P200 nel contesto del telemonitoraggio"
Usage: #example
* manufacturerReference = Reference(OrgFab-AcmeHealth)
* modelNumber = "ACME-P200"
* type = $sct#75367002 "Blood pressure"

// * property[tipoAlimentazione].type.text = "Tipo di alimentazione"
// * property[tipoAlimentazione].valueCode.coding[0].system = $csTipoAlimentazione
// * property[tipoAlimentazione].valueCode.coding[0].code = #BAT
// * property[tipoAlimentazione].valueCode.coding[0].display = "Batterie"

// * property[tipoCollegamento].type.text = "Tipo di collegamento"
// * property[tipoCollegamento].valueCode.coding[0].system = $csTipoCollegamento
// * property[tipoCollegamento].valueCode.coding[0].code = #BT
// * property[tipoCollegamento].valueCode.coding[0].display = "Bluetooth"

// --- Pulsossimetro BT ACME-O50 ---
Instance: DevDef-Pulsossimetro-O50
InstanceOf: DeviceDefinitionTelemonitoraggio
Description: "Esempio di deviceDefinition per il pulsiossimetro ACME-O50 nel contesto del telemonitoraggio"
Usage: #example
* manufacturerReference = Reference(OrgFab-AcmeHealth)
* modelNumber = "ACME-O50"
* type = $sct#448703006 "Pulse oximeter"

// * property[tipoAlimentazione].type.text = "Tipo di alimentazione"
// * property[tipoAlimentazione].valueCode.coding[0].system = $csTipoAlimentazione
// * property[tipoAlimentazione].valueCode.coding[0].code = #BAT
// * property[tipoAlimentazione].valueCode.coding[0].display = "Batterie"

// * property[tipoCollegamento].type.text = "Tipo di collegamento"
// * property[tipoCollegamento].valueCode.coding[0].system = $csTipoCollegamento
// * property[tipoCollegamento].valueCode.coding[0].code = #BT
// * property[tipoCollegamento].valueCode.coding[0].display = "Bluetooth"


// ===== Dispositivi conformi a DeviceTelemonitoraggio =====

// --- Bilancia connessa ---
Instance: DevBilancia
InstanceOf: DeviceTelemonitoraggio
Description: "Esempio di deviceTelemonitoraggio per il dispositivo bilancia"
Usage: #example
* status = #active
* id = "device-bilancia"
* manufacturer = "Acme Health"
* manufactureDate = "2025-01-15"
* serialNumber = "SN-B100-00987"
* lotNumber = "LOT-2025-01-A"
* definition = Reference(DevDef-Bilancia-B100)
* owner = Reference(PresidioSandroPertini)
// UDI (esempio GS1)
* udiCarrier[0].deviceIdentifier = "12345678901234"
* udiCarrier[0].issuer = "urn:oid:1.3.160.10.3"          // esempio
* udiCarrier[0].carrierHRF = "(01)12345678901234(21)SN-B100-00987"
// deviceName slicing: nomeDelDevice + modelloDelDevice
* deviceName[nomeDelDevice].name = "Bilancia Connessa ACME-B100"
* deviceName[nomeDelDevice].type = #user-friendly-name
* deviceName[modelloDelDevice].name = "ACME-B100"
* deviceName[modelloDelDevice].type = #model-name
// Tipologia
* type = $sct#39857003 "Weighing patient"
// (facoltativo) estensione di “technicalCheck” — lasciare la sola URL se non modelli i sotto-campi
//* extension[technicalCheck].url = "http://hl7.it/fhir/StructureDefinition/DeviceTechnicalCheck"

// --- Sfigmomanometro BT ---
Instance: DevSfigmo
InstanceOf: DeviceTelemonitoraggio
Description: "Esempio di deviceTelemonitoraggio per il dispositivo sfigmomanometro"
Usage: #example
* status = #active
* id = "device-sfigmo"
* manufacturer = "Acme Health"
* manufactureDate = "2025-02-10"
* serialNumber = "SN-P200-00421"
* lotNumber = "LOT-2025-02-B"
* definition = Reference(DevDef-Sfigmo-P200)
* owner = Reference(PresidioSandroPertini)
// UDI (esempio GS1)
* udiCarrier[0].deviceIdentifier = "22345678901231"
* udiCarrier[0].issuer = "urn:oid:1.3.160.10.3"
* udiCarrier[0].carrierHRF = "(01)22345678901231(21)SN-P200-00421"
// deviceName slicing
* deviceName[nomeDelDevice].name = "Sfigmomanometro BT ACME-P200"
* deviceName[nomeDelDevice].type = #user-friendly-name
* deviceName[modelloDelDevice].name = "ACME-P200"
* deviceName[modelloDelDevice].type = #model-name
// Tipologia
* type = $sct#95691000146106 "Blood pressure using automatic blood pressure monitor"

// --- Pulsossimetro BT ---
Instance: DevPulsossimetro
InstanceOf: DeviceTelemonitoraggio
Description: "Esempio di deviceTelemonitoraggio per il dispositivo pulsiossimetro"
Usage: #example
* status = #active
* id = "device-spo2"
* manufacturer = "Acme Health"
* manufactureDate = "2025-03-05"
* serialNumber = "SN-O50-00033"
* lotNumber = "LOT-2025-03-C"
* definition = Reference(DevDef-Pulsossimetro-O50)
* owner = Reference(PresidioSandroPertini)
// UDI (esempio GS1)
* udiCarrier[0].deviceIdentifier = "32345678901230"
* udiCarrier[0].issuer = "urn:oid:1.3.160.10.3"
* udiCarrier[0].carrierHRF = "(01)32345678901230(21)SN-O50-00033"
// deviceName slicing
* deviceName[nomeDelDevice].name = "Pulsossimetro BT ACME-O50"
* deviceName[nomeDelDevice].type = #user-friendly-name
* deviceName[modelloDelDevice].name = "ACME-O50"
* deviceName[modelloDelDevice].type = #model-name
// Tipologia
* type = $sct#448703006 "Pulse oximeter"


Instance: ObsDiagnosiTM
InstanceOf: ObservationPianoTelemonitoraggio
Description: "Esempio di ObservationPianoTelemonitoraggio relativa ad una diagnosi di scompenso cardiaco."
Usage: #example
* id = "obs-diagnosi-tm"
* status = #final
* code = CodeSystem_DiagnosiICD9CM#428 "INSUFFICIENZA CARDIACA (SCOMPENSO CARDIACO)"
* code.text = "Scompenso cardiaco"
* subject = Reference(PatientTelemonitoraggioExample)
* effectiveDateTime = "2025-11-07"
// preferibile referenziare il ruolo se il profilo ObservationTelemonitoraggio lo consente
* performer[0] = Reference(RoleMedicoBianchiTM)
// facoltativo: mantenere un mapping clinico descrittivo nel value
* valueCodeableConcept.text = "Scompenso cardiaco a frazione di eiezione ridotta (HFrEF)"


//**********Composition Piano di telemonitoraggio**********

Instance: CompositionPianoTelemonitoraggio
InstanceOf: CompositionPianoTM
Title: "CompositionPianoTelemonitoraggio"
Description: "Esempio di Composition nel contesto del Piano di Telemonitoraggio"
Usage: #example
* status = #final
* type = $loinc#53576-5 "Personal Health Monitoring Report"
* date = "2025-11-07T10:00:00+01:00"
* subject = Reference(PatientTelemonitoraggioExample)
* author = Reference(RoleMedicoBianchiTM)
* id = "composition-piano-tm-1"
* attester[legalAuthenticator].mode = #legal
* attester[legalAuthenticator].time = "2025-11-07T10:15:00+01:00"
* attester[legalAuthenticator].party = Reference(RoleMedicoBianchiTM)

* event[0].period.start = "2025-11-07"
* event[0].period.end = "2025-12-07"

* section[pianoDiCura].code = $loinc#18776-5
* section[pianoDiCura].entry[0] = Reference(CarePlanPianoTM)

* section[diagnosi].code = $loinc#29548-5
* section[diagnosi].entry[0] = Reference(ObsDiagnosiTM)


//**********Care Plan Piano di telemonitoraggio**********
Instance: CarePlanPianoTM
InstanceOf: CarePlanPianoDiCuraTelemonitoraggio
Description: "Esempio di CarePlan nel contesto del Piano di Telemonitoraggio"
Usage: #example

* identifier[0].system = "http://example.it/fhir/CarePlan/identifier"
* identifier[0].value = "TM-2025-000123"
* category = csTipologiaPiano#01 "Piano di Telemonitoraggio"
* subject = Reference(PatientTelemonitoraggioExample)
* id = "careplan-tm-1"
* status = #active
* intent = #plan

* period.start = "2025-11-07"
* period.end = "2025-12-07"

* author = Reference(RoleMedicoBianchiTM)

* extension[statoDelPiano].url = "http://hl7.it/fhir/telemonitoraggio/StructureDefinition/careplan-stato-type"
* extension[statoDelPiano].valueCodeableConcept = CSCarePlanStato#initial "Prima stesura"

* activity[+].detail.status = #in-progress
* activity[=].detail.code = $sct#879780004 "Telehealth monitoring for chronic heart failure (regime/therapy)"
* activity[=].detail.code.text = "Peso quotidiano"
* activity[=].detail.performer[0] = Reference(DevBilancia)
* activity[=].detail.description = "Misurazione mattutina a digiuno, 1/die."

* activity[+].detail.status = #in-progress
* activity[=].detail.code = $sct#879780004 "Telehealth monitoring for chronic heart failure (regime/therapy)"
* activity[=].detail.code.text = "PA e FC quotidiane"
* activity[=].detail.performer[0] = Reference(DevSfigmo)
* activity[=].detail.description = "1 misurazione/die, posizione seduta, bracciale adeguato."

* activity[+].detail.status = #in-progress
* activity[=].detail.code = $sct#879780004 "Telehealth monitoring for chronic heart failure (regime/therapy)"
* activity[=].detail.code.text = "SpO₂ quotidiana"
* activity[=].detail.performer[0] = Reference(DevPulsossimetro)
* activity[=].detail.description = "A riposo, dito indice, 1 misurazione/die."

* note[0].text = "Prima stesura del Piano di Telemonitoraggio (30 giorni)."

//************Bundle document piano di telemonitoraggio************

// ===============================================
// BUNDLE DOCUMENT del Piano di Telemonitoraggio
// ===============================================
Instance: BundlePianoDiTelemonitoraggio
InstanceOf: BundlePianoTM
Usage: #example
Description: "Esempio di Bundle nel contesto del Piano di Telemonitoraggio."
* type = #document
* identifier.system = "urn:ietf:rfc:39861"
* identifier.value = "urn:uuid:bnd-tm-2025-000123"
* timestamp = "2025-11-07T10:20:00+01:00"

* entry[0].fullUrl = "http://example.org/fhir/Composition/composition-piano-tm-1"
* entry[0].resource = CompositionPianoTelemonitoraggio

* entry[1].fullUrl = "http://example.org/fhir/CarePlan/careplan-tm-1"
* entry[1].resource = CarePlanPianoTM

* entry[2].fullUrl = "http://example.org/fhir/Patient/2e7e0fe3-f0bf-4e0a-8228-b8e7fcec8c82"
* entry[2].resource = PatientTelemonitoraggioExample

* entry[3].fullUrl = "http://example.org/fhir/PractitionerRole/practrole-bianchi-tm"
* entry[3].resource = RoleMedicoBianchiTM

// * entry[4].fullUrl = "http://example.org/fhir/PractitionerRole/9f1a2b87-7d4c-4a65-8fc7-e8b56f7312f5"
// * entry[4].resource = PractitionerRoleTelemonitoraggioConsulenteExample

// * entry[4].fullUrl = "http://example.org/fhir/Organization/asl-roma-1"
// * entry[4].resource = AslRoma1

* entry[4].fullUrl = "http://example.org/fhir/Practitioner/pract-bianchi"
* entry[4].resource = MedicoBianchi

// * entry[7].fullUrl = "http://example.org/fhir/Practitioner/d37c3d0a-96d9-4de5-873c-68b6c1c64db2"
// * entry[7].resource = PractitionerTelemonitoraggioConsulenteExample

* entry[5].fullUrl = "http://example.org/fhir/Device/device-bilancia"
* entry[5].resource = DevBilancia

* entry[6].fullUrl = "http://example.org/fhir/Device/device-sfigmo"
* entry[6].resource = DevSfigmo

* entry[7].fullUrl = "http://example.org/fhir/Device/device-spo2"
* entry[7].resource = DevPulsossimetro

* entry[8].fullUrl = "http://example.org/fhir/Observation/obs-diagnosi-tm"
* entry[8].resource = ObsDiagnosiTM



