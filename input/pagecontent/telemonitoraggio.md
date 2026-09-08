## Legenda di lettura

Il **Model Map** in esame mette in evidenza i contenuti logici di partenza per la definizione dei profili FHIR e mostra chiaramente come le risorse siano interconnesse per la costruzione del documento in formato FHIR.

Nel diagramma si distinguono:

---

### Frecce rosse con indicazione sulla cardinalità

Le frecce rosse rappresentano le risorse che devono essere **obbligatoriamente presenti nel Bundle**, in due casi:

- Risorse mandatorie secondo lo standard FHIR, in relazione al `type` del Bundle (ad esempio `MessageHeader`, `Composition`).
- Risorse obbligatorie perché rappresentano i **contenuti informativi principali** legati allo specifico evento documentato (es. osservazioni cliniche, piani di cura, richieste di servizio, ecc.).

---

### Frecce rosse con dicitura `+entry`

Indicano le risorse che, pur non essendo centrali, devono comunque essere incluse nel Bundle perché sono **referenziate** da altre risorse principali.

Queste entry sono necessarie per garantire la **corretta interpretazione e risoluzione delle reference** da parte dell'applicazione destinataria.

---

### Frecce nere con indicazione dell'attributo di reference

Le frecce nere rappresentano le **relazioni tra risorse** e indicano l'attributo FHIR da utilizzare per esprimere la reference (es. `subject`, `author`, `performer`, `reasonReference`, ecc.).

Queste connessioni descrivono come le risorse all’interno del Bundle si riferiscono tra loro, contribuendo alla **coerenza e navigabilità del documento** FHIR.

---

<ul class="nav nav-tabs" role="tablist">
    <li role="presentation" class="active"><a href="#tab-piano-tm" aria-controls="tab-piano-tm" role="tab" data-toggle="tab">Piano di Telemonitoraggio</a></li>
    <li role="presentation"><a href="#tab-relazione-tm" aria-controls="tab-relazione-tm" role="tab" data-toggle="tab">Relazione Finale</a></li>
    <li role="presentation"><a href="#tab-report-tm" aria-controls="tab-report-tm" role="tab" data-toggle="tab">Report Rilevazione</a></li>
    <li role="presentation"><a href="#tab-tesserino-tm" aria-controls="tab-tesserino-tm" role="tab" data-toggle="tab">Tesserino Dispositivi</a></li>
</ul>

<div class="tab-content" style="margin-top:1rem;">
    <div role="tabpanel" class="tab-pane active" id="tab-piano-tm">
        <img src="Piano_Di_Telemonitoraggio_Diagram_v2.png" width="800"/>
    </div>
    <div role="tabpanel" class="tab-pane" id="tab-relazione-tm">
        <img src="Relazione_finale_TM_v2.png" width="800"/>
    </div>
    <div role="tabpanel" class="tab-pane" id="tab-report-tm">
        <img src="ReportRilevazione_TM_v2.png" width="800"/>
    </div>
    <div role="tabpanel" class="tab-pane" id="tab-tesserino-tm">
        <img src="Tesserino_Dispositivi_UML_v2.png" width="800"/>
    </div>
</div>

<br clear="all"/>