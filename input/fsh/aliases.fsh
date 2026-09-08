// ===================================================
// ALIAS CENTRALIZZATI - Telemonitoraggio IG
// ===================================================

// --- Terminologie standard ---
Alias: $loinc = http://loinc.org
Alias: $sct = http://snomed.info/sct
Alias: $icd9cm = http://hl7.org/fhir/sid/icd-9-cm
Alias: $v2-0203 = http://terminology.hl7.org/CodeSystem/v2-0203
Alias: $specType = http://terminology.hl7.org/CodeSystem/v2-0487
Alias: $uri      = urn:ietf:rfc:3986
Alias: $iso21090-code-string = http://hl7.org/fhir/StructureDefinition/iso21090-codedString


// --- Identificatori italiani ---
Alias: $cf = http://hl7.it/sid/codiceFiscale
Alias: $anpr = http://hl7.it/sid/anpr

// --- Profili HL7 Italy ---
Alias: $Address = http://hl7.it/fhir/StructureDefinition/Address
Alias: $Condition = http://hl7.it/fhir/StructureDefinition/Condition
Alias: $Observation = http://hl7.it/fhir/StructureDefinition/Observation
Alias: $Procedure = http://hl7.it/fhir/StructureDefinition/Procedure
Alias: $Organization_T1 = http://hl7.it/fhir/StructureDefinition/Organization_T1
Alias: $Organization_T2 = http://hl7.it/fhir/StructureDefinition/Organization_T2
Alias: $Organization_T3 = http://hl7.it/fhir/StructureDefinition/Organization_T3

// --- Estensioni HL7 ---
Alias: $patient-birthPlace = http://hl7.org/fhir/StructureDefinition/patient-birthPlace
Alias: $iso21090-ADXP-streetName = http://hl7.org/fhir/StructureDefinition/iso21090-ADXP-streetName
Alias: $iso21090-ADXP-streetNameBase = http://hl7.org/fhir/StructureDefinition/iso21090-ADXP-streetNameBase
Alias: $iso21090-ADXP-streetNameType = http://hl7.org/fhir/StructureDefinition/iso21090-ADXP-streetNameType
Alias: $iso21090-ADXP-houseNumber = http://hl7.org/fhir/StructureDefinition/iso21090-ADXP-houseNumber
Alias: $iso21090-SC-coding = http://hl7.org/fhir/StructureDefinition/iso21090-SC-coding
Alias: $extension-DiagnosticReport.composition = http://hl7.org/fhir/5.0/StructureDefinition/extension-DiagnosticReport.composition
Alias: $extension-DiagnosticReport-suggestedServices = http://hl7.it/fhir/StructureDefinition/extension-DiagnosticReport-suggestedServices

// --- Terminologia Agenas (risorse definite nella guida) ---
Alias: $brancaPrestazione = http://hl7.it/fhir/telemonitoraggio/ValueSet/specialita-mediche
Alias: $diagnosiICD9CM = http://hl7.it/fhir/telemonitoraggio/ValueSet/diagnosi-icd9cm-vs
Alias: $minsan-fls = http://hl7.it/fhir/telemonitoraggio/CodeSystem/CodesystemMinisteroSaluteASL
Alias: $specialityPractitionerRole = http://hl7.it/fhir/telemonitoraggio/ValueSet/vsspecialityPractitionerRole

// --- Terminologia HL7 Italy ---
Alias: $minsan-hsp = http://hl7.it/fhir/telemonitoraggio/CodeSystem/minsan-hsp
Alias: $uri-idRegionali = http://hl7.it/fhir/telemonitoraggio/ValueSet/vs-anagrafi-regionali
Alias: $uri-idEni = http://hl7.it/fhir/telemonitoraggio/ValueSet/VstipoIdentificatore
Alias: $uri-idStp = http://hl7.it/fhir/telemonitoraggio/ValueSet/VstipoIdentificatore
Alias: $tipoIdentificatore = http://hl7.it/fhir/telemonitoraggio/ValueSet/VstipoIdentificatore
Alias: $istat-dug = http://hl7.it/fhir/telemonitoraggio/CodeSystem/dug
//Alias: $tipoCertificatore = http://hl7.it/fhir/telemonitoraggio/ValueSet/tipoCertificatore

// --- Encounter ---
Alias: $ValueSet-encounter-class.html = http://terminology.hl7.org/ValueSet/encounter-class
Alias: $cs-istat-comune = http://hl7.it/fhir/telemonitoraggio/CodeSystem/istat-unitaAmministrativeTerritoriali
Alias: $cs-provincia = http://hl7.it/fhir/telemonitoraggio/CodeSystem/cs-province-istat
// --- CodeSystem locali (esempi) ---
//Alias: $catTM = http://example.it/fhir/CodeSystem/observation-category-telemonitoraggio
//Alias: $csTipoAlimentazione = http://example.it/fhir/CodeSystem/tipoAlimentazione
// Alias: $csTipoCollegamento = http://example.it/fhir/CodeSystem/tipoCollegamento
