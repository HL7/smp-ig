Extension: SMPCompoundedFormulaSource
Id: compounded-formula-source
Title: "Compounded Formula Source"
Description: "Reference to a monograph or other supporting document that describes the compounded formulation."
Context: Medication
* extension 0..0
* value[x] 1..1
* value[x] only Reference(DocumentReference)

Extension: SMPCompoundedPreparationReason
Id: compounded-preparation-reason
Title: "Compounded Preparation Reason"
Description: "The reason the existing order specifies a compounded formulation, such as difficulty swallowing a solid dosage form."
Context: MedicationRequest
* extension 0..0
* value[x] 1..1
* value[x] only CodeableConcept
