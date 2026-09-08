Profile: AllergyIntoleranceTelemedicina
Parent: AllergyIntolerance
Id: AllergyIntoleranceTelemedicina
Title: "AllergyIntolerance telemedicina"
Description: "Profilo base dell'AllergyIntolerance utilizzato per rappresentare allergie e intolleranze nel contesto dei documenti di telemedicina. Consente di codificare la tipologia della reazione, la gravità clinica e il paziente associato."
* code 1..1
* code ^short = "Codice dell'allergia o intolleranza"
* code ^definition = "Codice dell'allergia o intolleranza"
* criticality ^short = "Criticità"
* patient only Reference(PatientTelemonitoraggio)
* reaction.severity ^short = "Gravità della reazione"