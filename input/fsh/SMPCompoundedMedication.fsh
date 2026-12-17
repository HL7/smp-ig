Profile: SMPCompoundedMedication
Parent: $smp-medication
Id: smp-compounded-medication
Title: "PACIO Compounded Preparation Medication"
Description: "Identifies a compounded formulation referenced by an SMP medication list entry, including its dosage form, ingredients, and an optional supporting monograph."

* . obeys smp-extemp-1
* extension contains SMPCompoundedFormulaSource named formulaSource 0..1 MS
* code ^short = "Medication code and/or text describing the compounded formulation"
* form 1..1 MS
* ingredient 1..* MS
* ingredient.item[x] MS
* ingredient.isActive 1..1 MS
* ingredient.strength MS
* ingredient.strength ^short = "Strength or concentration of this ingredient in the compounded formulation"

Invariant: smp-extemp-1
Description: "At least one ingredient SHALL be marked as active."
Severity: #error
Expression: "ingredient.where(isActive = true).exists()"
