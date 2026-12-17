Profile: SMPCompoundedMedicationRequest
Parent: $us-core-medicationrequest
Id: smp-compounded-medication-request
Title: "PACIO Compounded Preparation MedicationRequest"
Description: "An existing order for a compounded formulation that can accompany a medication statement as context for reconciliation."

* extension contains SMPCompoundedPreparationReason named preparationReason 0..1 MS
* medication[x] only Reference(SMPCompoundedMedication)
* medication[x] ^short = "Reference to the compounded formulation on the original order"
