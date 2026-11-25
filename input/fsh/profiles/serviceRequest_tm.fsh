Profile: ServiceRequestTelemonitoraggio
Parent: ServiceRequest
Id: ServiceRequestTelemonitoraggio
Description: "Profilo della ServiceRequest utilizzato per rappresentare la richiesta di una prestazione sanitaria o di un servizio nel contesto della telemedicina."
* ^version = "1.0.0"
* ^status = #draft
* ^date = "2024-04-29T16:08:42+02:00"

* identifier 1..
* identifier ^short = "Identifiicativi associati alle singole istanze della richiesta (Numero ricetta medica)."

* requisition ^short = "Identificativo univoco della richiesta composita"
* requisition.type ^short = "Descrizione della tipologia di identificativo"
* requisition.type.coding ^slicing.discriminator.type = #value
* requisition.type.coding ^slicing.discriminator.path = "system"
* requisition.type.coding ^slicing.rules = #open
* requisition.type.coding ^short = "Codice che identifica la tipologia di identificativo"
* requisition.type.coding contains tipoRicetta 0..1
* requisition.type.coding[tipoRicetta] ^short = "Codice che identifica la tipologia di identificativo, nel caso di prescrizioni"
* requisition.type.coding[tipoRicetta] ^definition = "Codice che identifica la tipologia di identificativo, nel caso di una prescrizione per soggetti stranieri o naviganti"
* requisition.type.coding[tipoRicetta].system = "https://terminology.agenas.gov.it/CodeSystem/tipoRicetta" (exactly)
* requisition.type.coding[tipoRicetta].system ^short = "Identifica il sistema terminologico"
* requisition.type.coding[tipoRicetta].system ^definition = "Identificazione del sistema terminologico che definisce il significato del codice."
* requisition.type.coding[tipoRicetta].code 1..
* requisition.type.coding[tipoRicetta].code from vs-tipo-ricetta (required)
* requisition.type.coding[tipoRicetta].code ^short = "Codice valido per il sistema terminologico di riferimento"
* requisition.type.coding[tipoRicetta].code ^definition = "Un codice valido per il sistema terminologico di riferimento, i cui valori sono disponibili consultando il ValueSet dedicato."
* requisition.system obeys requisition-system
* requisition.system ^short = "Lo spazio dei nomi per il valore dell'identificatore"
* requisition.value ^short = "Il valore che è unico"

* status ^definition = "Stato della richiesta."

* category ^slicing.discriminator.type = #value
* category ^slicing.discriminator.path = "coding.system"
* category ^slicing.rules = #open
* category ^short = "Classificazione del servizio"
* category contains brancaPrestazione 0..*
* category[brancaPrestazione].coding ..1
* category[brancaPrestazione].coding from specialita-mediche (preferred)
* category[brancaPrestazione].coding ^short = "Codice definito da un sistema terminologico"
* category[brancaPrestazione].coding ^definition = "Un riferimento a un codice definito da un sistema terminologico"
* category[brancaPrestazione].coding.system = "https://terminology.agenas.gov.it/CodeSystem/brancaPrestazione" (exactly)
* category[brancaPrestazione].coding.system ^short = "Identifica il sistema di terminologia"
* category[brancaPrestazione].coding.system ^definition = "Identificazione del sistema terminologico che definisce il significato del codice."
* category[brancaPrestazione].coding.code from specialita-mediche (preferred)
* category[brancaPrestazione].coding.code ^short = "Codice valido per il sistema terminologico di riferimento"
* category[brancaPrestazione].coding.code ^definition = "Un codice valido per il sistema terminologico di riferimento, i cui valori sono definiti nel CodeSystem dedicato"

* priority ^short = "priorità della richiesta"

* code ^short = "Cosa viene richiesto/ordinato"
* code.coding ^short = "Codice definito da un sistema terminologico"

* orderDetail ^short = "Informazioni aggiuntive sulla richiesta"

* quantity[x] ^short = "Quantità prestazione"

* subject only Reference(PatientTelemonitoraggio)
* subject ^short = "Reference a Patient"

* encounter ^short = "reference ad Encounter"
* encounter.display ^definition = "descrizione della reference"

* occurrence[x] ^short = "Quando la richiesta deve essere erogata"

* authoredOn ^short = "Data di invio della richiesta."

* requester ^short = "Medico prescrittore."

* performer ^short = "Esecutori della richiesta"

* reasonCode ^short = "Codice diagnosi/Quesito diagnostico"
* reasonCode.coding ^short = "Codifica associata al quesito diagnostico"
* reasonReference only Reference(DiagnosticReportTelemonitoraggio)

* insurance ^short = "Copertura assicurativa associata"

* specimen ^short = "Reference usata solo se il campione cui punta la richiesta è già stato prelevato ed esiste."

* note ^short = "Uleriori note"
// * code.coding ^slicing.discriminator.type = #value
// * code.coding ^slicing.discriminator.path = "extension.value"
// * code.coding ^slicing.rules = #open
// * code.coding contains
//     codiceNomenclatoreTariffario 0..1 and
//     codiceCatalogoRegionalePrestazione 0..1
// * code.coding[codiceNomenclatoreTariffario] from $catalogoNazionalePrestazioni (preferred)
// * code.coding[codiceNomenclatoreTariffario].extension 1..
// * code.coding[codiceNomenclatoreTariffario].extension contains $extension_serviceRequest_codeCodingType named tipologiaCodificaServizio 1..1
// * code.coding[codiceNomenclatoreTariffario].extension[tipologiaCodificaServizio] ^isModifier = false
// * code.coding[codiceNomenclatoreTariffario].extension[tipologiaCodificaServizio].value[x] = "codiceNomenclatoreTariffario" (exactly)
// * code.coding[codiceNomenclatoreTariffario].system ^short = "Identifica il sistema di terminologia"
// * code.coding[codiceNomenclatoreTariffario].system ^definition = "Identificazione del sistema terminologico che definisce il significato del codice. https://terminology.agenas.gov.it/CodeSystem/catalogoNazionalePrestazioni"
// * code.coding[codiceNomenclatoreTariffario].code ^short = "Codice valido per il sistema terminologico di riferimento"
// * code.coding[codiceNomenclatoreTariffario].code ^definition = "Un codice valido per il sistema terminologico di riferimento, i cui valori sono definiti nel CodeSystem dedicato"
// * code.coding[codiceCatalogoRegionalePrestazione] from $catalogoRegionalePrestazioni (preferred)
// * code.coding[codiceCatalogoRegionalePrestazione].extension 1..
// * code.coding[codiceCatalogoRegionalePrestazione].extension contains $extension_serviceRequest_codeCodingType named tipologiaCodificaServizio 1..1
// * code.coding[codiceCatalogoRegionalePrestazione].extension[tipologiaCodificaServizio] ^isModifier = false
// * code.coding[codiceCatalogoRegionalePrestazione].extension[tipologiaCodificaServizio].value[x] = "codiceCatalogoRegionalePrestazione" (exactly)
// * code.coding[codiceCatalogoRegionalePrestazione].system ^short = "Identifica il sistema di terminologia"
// * code.coding[codiceCatalogoRegionalePrestazione].system ^definition = "Identificazione del sistema terminologico che definisce il significato del codice. https://terminology.agenas.gov.it/CodeSystem/catalogoRegionalePrestazioni"
// * code.coding[codiceCatalogoRegionalePrestazione].code ^short = "Codice valido per il sistema terminologico di riferimento"
// * code.coding[codiceCatalogoRegionalePrestazione].code ^definition = "Un codice valido per il sistema terminologico di riferimento, i cui valori sono definiti nel CodeSystem dedicato"


//                           -------------------------------------

// TODO: le estensioni OscuramentoDati e MedicoTitolare non sono ancora definite nel progetto; ripristinare una volta create.
// * extension contains OscuramentoDati named oscuramentoDati 0..1 and MedicoTitolare named medicoTitolare 0..1
// * extension[oscuramentoDati] ^short = "Campo che identifica la volontà del paziente nell'oscurare i propri dati."
// * extension[medicoTitolare] ^short = "Campo che identifica il medico titolare."

* requisition ^short = "IdRichiesta: codice Identificativo della richiesta"
* requisition ^definition = "Un identificativo condiviso comune a tutte le singole istanze della richiesta, generate contemporaneamente da un singolo autore: rappresenta l'identificativo composito o di gruppo.\n\nPer i casi di richieste di prescrizione rappresenterà l'NRE oppure il numero di ricetta cartacea."
* requisition.type ^short = "Descrizione della tipologia di identificativo"
* requisition.type ^definition = "Codice che specifica come l'identificativo può essere usato."
* requisition.type from vs-tipo-ricetta (required)

* status ^short = "Stato della richiesta."
* status ^comment = "Lo stato è in genere completamente sotto il controllo del richiedente, che determina se l'ordine è in bozza o attivo e, dopo che è stato attivato, in gara, annullato o sospeso. Gli stati relativi alle attività dell'esecutore si riflettono nell'evento corrispondente (si veda [Event Pattern](event.html) per una discussione generale) o utilizzando la risorsa [Task](task.html)."

* intent ^short = "Intento della richiesta."
* intent ^definition = "Indica l'intento della richiesta, ovvero se si tratta di una proposta, un piano, un ordine originale o un ordine riflesso.\n\nPer i casi d'uso gestiti dell'ambito di questa IG deve essere valorizzato fisso ad order."
* intent ^comment = "Questo elemento è etichettato come modificatore perché l'intento altera quando e come la risorsa è effettivamente applicabile."
* intent = #order (exactly)

//* priority 1.. TODO: capire se necessario renderlo obbligatorio
* priority ^short = "Classe di priorità della richiesta di telemonitoraggio"

* code ^short = "Codice della prestazione richiesta."
* code ^definition = "Elemento di tipo CodeableConcept che contiene il codice identificativo della prestazione richiesta."

* orderDetail ^short = "Informazioni aggiuntive sulla richiesta di telemonitoraggio."
* orderDetail ^definition = "Specifica le caratteristiche cliniche e organizzative della prestazione richiesta, comprese la specialità medica, il raggio di erogazione e le modalità previste di attivazione ed esecuzione della telemonitoraggio."

// Slicing basato sul sistema di codifica
* orderDetail ^slicing.discriminator.type = #value
* orderDetail ^slicing.discriminator.path = "coding.system"
* orderDetail ^slicing.rules = #open
* orderDetail ^slicing.ordered = false

* orderDetail contains
    specialita 0..1 and
    tipoRilevazione 0..1

// Specialità medica richiesta
* orderDetail[specialita] ^short = "Specialità medica richiesta."
* orderDetail[specialita].coding 1..1
* orderDetail[specialita].coding.system 1..1
* orderDetail[specialita].coding.system = "http://hl7.it/fhir/telemonitoraggio/CodeSystem/csspecialityPractitionerRole" (exactly)
* orderDetail[specialita] from ValueSet_specialita_PractitionerRole (required)

// Modalità di attivazione
* orderDetail[tipoRilevazione] ^short = "Modalità di attivazione del telemonitoraggio."
* orderDetail[tipoRilevazione] ^definition = "Indica se il telemonitoraggio è richiesta in modalità estemporanea o programmata."
* orderDetail[tipoRilevazione].coding 1..1
* orderDetail[tipoRilevazione].coding.system 1..1
* orderDetail[tipoRilevazione].coding.system = "http://hl7.it/fhir/telemonitoraggio/CodeSystem/csTipologiaAccessoTC" (exactly)
* orderDetail[tipoRilevazione] from tipologia-rilevazione (required)

* quantity[x] ^short = "Quantità prestazione."
* quantity[x] ^definition = "Contiene la molteplicità della prestazione."

* subject only Reference(PatientTelemonitoraggio)
* subject ^short = "Reference a Patient"
* subject ^definition = "Elemento di tipo Reference che contiene il riferimento alla risorsa Patient oggetto della richiesta."
* subject ^comment = "I riferimenti DEVONO essere un riferimento a una risorsa FHIR effettiva e DEVONO essere risolvibili (consentendo il controllo dell'accesso, la non disponibilità temporanea, ecc.) La risoluzione può avvenire tramite recupero dall'URL o, se applicabile per tipo di risorsa, trattando un riferimento assoluto come un URL canonico e cercandolo in un registro/repository locale."

* encounter ^short = "Riferimento all'evento di telemonitoraggio."
* encounter ^definition = "Elemento di tipo Reference che contiene il riferimento alla risorsa Encounter."
* encounter only Reference(EncounterTelemonitoraggio)

* occurrence[x] ^short = "Proposta di slot temporale per la presa in carico della telemonitoraggio."

* authoredOn 1..1
* authoredOn ^short = "Data compilazione della ricetta da parte del medico."

* requester 1..
* requester only Reference(PractitionerTelemonitoraggio or PractitionerRoleTelemonitoraggio)
* requester ^short = "Medico prescrittore (definito anche medico titolare della richiesta)"
* requester ^definition = "Elemento di tipo Reference che contiene il riferimento al medico prescrittore."

* performer 1..
* performer only Reference(PractitionerTelemonitoraggio or PractitionerRoleTelemonitoraggio)
* performer ^short = "Medico richiesto per la consulenza."
* performer ^definition = "Dati del medico richiesto per la consulenza se espressamente richiesto uno specifico specialista disponibile su piattaforme regionali di telemedicina"
* performer ^comment = "*La reference ad HealthcareService fornirà indicazioni sulla tipologia di servizio di telemedicina da erogare\n\n*La reference ad Organization fornirà indicazioni sull'asl che erogherà la richiesta\n\n*La reference al Practitioner e PractitioneRole fornirà indicazioni sul medico/operatore erogatore ed il rispettivo ruolo"

* reasonCode ^short = "Codice diagnosi/Quesito diagnostico."
* reasonCode ^definition = "Una spiegazione o giustificazione del motivo per cui viene richiesto il servizio, in forma codificata o testuale."
* reasonCode from diagnosi-icd9cm-vs

* note ^short = "Uleriori note e indicazioni della prescrizione"
* note ^definition = "Note o commenti relative alla richiesta."

// * insurance ^short = "Esenzioni associate alla richiesta di telemonitoraggio."
// * insurance only Reference(Coverage)

* code.coding ^slicing.discriminator.type = #value
* code.coding ^slicing.discriminator.path = "extension.value"
* code.coding ^slicing.rules = #open
* code.coding contains codiceCatalogoRegionalePrestazione 0..1 and codiceCatalogoNazionalePrestazione 0..1
* code.coding[codiceCatalogoRegionalePrestazione].system ^short = "Identifica il sistema di terminologia"
* code.coding[codiceCatalogoRegionalePrestazione].system ^definition = "Identificazione del sistema terminologico che definisce il significato del codice. https://terminology.agenas.gov.it/CodeSystem/catalogoRegionalePrestazioni"
* code.coding[codiceCatalogoRegionalePrestazione].code ^short = "Codice valido per il sistema terminologico di riferimento"
* code.coding[codiceCatalogoRegionalePrestazione].code ^definition = "Un codice valido per il sistema terminologico di riferimento, i cui valori sono definiti nel CodeSystem dedicato"
* code.coding[codiceCatalogoNazionalePrestazione].code from VsCatalogoNazionalePrestazioni (preferred)
* code.coding[codiceCatalogoNazionalePrestazione].system ^short = "Identifica il sistema di terminologia"
* code.coding[codiceCatalogoNazionalePrestazione].system ^definition = "Identificazione del sistema terminologico che definisce il significato del codice."
* code.coding[codiceCatalogoNazionalePrestazione].code ^short = "Codice valido per il sistema terminologico di riferimento"
* code.coding[codiceCatalogoNazionalePrestazione].code ^definition = "Un codice valido per il sistema terminologico di riferimento, i cui valori sono definiti nel CodeSystem dedicato"

Invariant: requisition-system
Description: "il system deve seguire questa struttura: \"http://www.[nome prodotto o fornitore].it/identifiers/requisition\""
* severity = #error
* expression = "startsWith('http://www') and endsWith('.it/identifiers/requisition')"