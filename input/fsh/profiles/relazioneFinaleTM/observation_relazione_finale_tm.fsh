Profile: ObservationRelazioneFinaleTm
Parent: ObservationTelemonitoraggio
Id: ObservationRelazioneFinaleTm
Description: "Profilo di Observation utilizzato per rappresentare i dati e i risultati clinici inclusi nella Relazione Finale di Telemonitoraggio."
* ^version = "1.0.0"
* ^status = #draft
* ^experimental = true
* effectiveDateTime ^short = "Data e ora dell'osservazione"
* code ^short = "Tipo di indagine/analisi"
* value[x] ^short = "Risultato della misurazione"
* referenceRange ^short = "Intervallo di riferimento"
* specimen ^short = "Campione utilizzato per l'osservazione"
* specimen only Reference(SpecimenRelazioneFinaleTm)
* partOf ^short = "Immagine allegata o inserita all'interno del referto"
* partOf only Reference(ImagingStudy)
* note ^short = "Commento da parte del medico"
* category ^short = "Specialità dell'esame"
* interpretation ^short = "Codice interpretativo, se noto e rilevante"
* note ^short = "Valori passati della stessa misurazione"
* hasMember only Reference(ObservationRelazioneFinaleTm)
* derivedFrom only Reference(Media)

