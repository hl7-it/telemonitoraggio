### Contesto e scenario di riferimento Nazionale

La Telemedicina sta assumendo un ruolo sempre più centrale nell’evoluzione del sistema sanitario, rappresentando un’opportunità per migliorare l’accesso alle cure, ridurre i tempi di attesa e garantire una maggiore continuità assistenziale, in particolare per i pazienti con patologie croniche o residenti in aree geograficamente svantaggiate.

L’integrazione della Telemedicina nel Sistema Sanitario Nazionale (SSN) prevede la creazione di infrastrutture digitali interoperabili, capaci di gestire in modo efficiente la raccolta, l’elaborazione e la trasmissione dei dati clinici tra i diversi attori coinvolti: pazienti, medici di medicina generale, specialisti, ospedali, farmacie e servizi di emergenza.

### Il dominio del Telemonitoraggio
Il Telemonitoraggio è un servizio di Telemedicina che utilizza dispositivi per la misurazione dei parametri vitali e biometrici e infrastrutture digitali per la trasmissione e la gestione dei dati clinici del paziente.

Il Telemonitoraggio è destinato a patologie già diagnosticate e a rischio di evoluzione rapida. 
Richiede la trasmissione e la gestione dei dati in tempo reale, e dispositivi digitali in grado di funzionare anche offline per garantire la sicurezza del paziente in ogni circostanza. 

Il vantaggio operativo del Telemonitoraggio, oltre a diminuire la necessità di spostamento del paziente, consiste nel poter eseguire verifiche della situazione clinica ed erogare conseguenti risposte terapeutiche e assistenziali a distanza, in modo oggettivo e con accuratezza e maggiore tempestività.

Per via della complessità tecnologica del Telemonitoraggio, dovuta alla necessità 
di fare interagire correttamente diversi dispositivi digitali, le linee guida introducono specifiche tecnico-funzionali differenziando arbitrariamente il Telemonitoraggio su due livelli:
• Livello 1: consente l’integrazione di più dispositivi medici tramite un’interfaccia unica, utile per 
monitorare pazienti cronici con multi-morbidità.
Questo livello di Telemonitoraggio può essere inteso come monitoraggio remoto, periodico o continuativo 
per brevi periodi, dei parametri clinici o vitali del paziente. Non prevede necessariamente l’impostazione 
di soglie di allarme automatico né una risposta in tempo reale: i dati vengono valutati periodicamente da 
professionisti sanitari secondo protocolli stabiliti. Questa modalità è adatta a pazienti perlopiù stabili, a 
bassa complessità o in follow-up, per i quali è sufficiente un monitoraggio osservazionale con interventi 
solo in caso di variazioni rilevanti. Richiede bassa complessità organizzativa e un fabbisogno assistenziale 
programmabile e compatibile con le attività sanitarie territoriali.

• Livello 2: pensato per pazienti ad alta complessità, spesso con dispositivi impiantabili, gestiti da 
personale specialistico mediante tecnologie avanzate.
Questo livello di Telemonitoraggio può essere inteso come monitoraggio continuo o ad alta frequenza dei 
parametri clinici, con soglie preimpostate e sistemi di allerta automatica. I dati vengono integrati in un 
sistema di gestione strutturato: ogni anomalia genera un allarme che richiede un intervento tempestivo e 
tracciabile, secondo protocolli regionali o aziendali. È indicato per pazienti ad alta complessità, fragili o 
instabili, che necessitano di sorveglianza attiva e risposta clinica rapida. Tipicamente rientrano in questa 
categoria anche i pazienti con dispositivi medici impiantabili (es. pacemaker, defibrillatori, microinfusori 
di insulina; altri similari), che generano dati in tempo reale e richiedono una gestione immediata in caso di 
anomalie. Tale modalità implica un livello di attenzione elevato da parte dei sanitari e può comportare un 
carico assistenziale significativo, data l’imprevedibilità degli eventi.

### Integrazione con i sistemi Regionali e Nazionali
L'integrazione con i sistemi sanitari regionali e nazionali è fondamentale per garantire un flusso di informazioni omogeneo e sicuro tra la Piattaforma di Telemedicina e le infrastrutture sanitarie esistenti.

Di seguito è riportato uno schema esemplificativo che illustra il flusso dei dati tra i diversi sistemi, evidenziando come le informazioni vengano trasferite e integrate all'interno della Piattaforma Nazionale di Telemedicina.

![](Flusso_Dati_PNT_IRT_v6.png)

I referti prodotti vengono prima validati dal Gateway, che assicura l'integrità e la conformità dei dati. Successivamente, i dati validati vengono archiviati e indicizzati nei registri nazionali e regionali. Il Gateway invia quindi le informazioni all'EDS, che a sua volta notifica la Piattaforma Nazionale di Telemedicina, garantendo una gestione centralizzata e conforme del flusso informativo.

### Scelte di design

La soluzione adottata da questa guida bilancia l'esigenza di rappresentare la documentazione del telemonitoraggio come documento clinico completo con la necessità di rendere disponibili in modo strutturato e interoperabile i dati clinici e amministrativi che la compongono.

A tal fine, è stato scelto di prevedere due differenti modalità di rappresentazione e scambio delle informazioni associate al telemonitoraggio:

- Bundle di tipo document, finalizzato alla condivisione e alla conservazione della documentazione di telemonitoraggio come documento clinico unitario.
- Bundle di tipo transaction, finalizzato alla fruizione, all'elaborazione e al riutilizzo delle singole risorse FHIR che descrivono la prestazione e il relativo contenuto clinico.

Il bundle di tipo document consente di rappresentare la documentazione di telemonitoraggio come un insieme coerente di informazioni cliniche organizzate secondo il paradigma documentale di FHIR, favorendone la visualizzazione, la conservazione e la condivisione tra i diversi attori del processo assistenziale. Il bundle di tipo transaction, invece, consente di accedere alle singole informazioni in forma strutturata, permettendo ai sistemi informativi di ricercare, elaborare e riutilizzare i dati clinici e amministrativi associati al telemonitoraggio senza la necessità di interpretare l'intero documento. Questa scelta progettuale consente di soddisfare contemporaneamente due esigenze complementari:

- garantire la disponibilità della documentazione di telemonitoraggio come documento clinico formalmente condivisibile e conservabile;
- favorire l'interoperabilità applicativa e la valorizzazione del patrimonio informativo attraverso la fruizione granulare delle risorse FHIR che compongono la documentazione.

L'adozione di entrambe le rappresentazioni permette quindi di supportare sia gli scenari orientati al documento sia gli scenari orientati ai dati, favorendo la continuità assistenziale, l'integrazione tra sistemi e il riutilizzo delle informazioni cliniche nel contesto dei servizi di telemonitoraggio.

### Dipendenze
{% include dependency-table.xhtml %}

### Details
#### Cross-Version Analysis
{% include cross-version-analysis.xhtml %}

### Intellectual Property Statements
{% include ip-statements.xhtml %}