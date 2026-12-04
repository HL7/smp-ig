// Standalone published examples for the compounded profiles and their extensions.
// Uses aliases and parent profiles from the SMP FSH tank.
// Synthetic scenario: see compounded-preparations.md.

Instance: extcomp-patient-1
InstanceOf: $us-core-patient
Usage: #example
Title: "Compounded Preparation - Patient (patient-1)"
Description: "Synthetic Patient example supporting the compounded preparation care-transition scenario."
* identifier[0].system = "http://example.org/mrn"
* identifier[0].value = "EX-10001"
* name[0].use = #official
* name[0].family = "Example"
* name[0].given[0] = "Jordan"
* gender = #unknown
* birthDate = "1942-05-14"

Instance: extcomp-requester-1
InstanceOf: $us-core-practitioner
Usage: #example
Title: "Compounded Preparation - Practitioner - requester-1"
Description: "Synthetic Practitioner example supporting the compounded preparation care-transition scenario."
* identifier[0].system = "http://example.org/provider-id"
* identifier[0].value = "P-100"
* name[0].family = "Clinician"
* name[0].given[0] = "Avery"

Instance: extcomp-pharmacy-1
InstanceOf: $us-core-organization
Usage: #example
Title: "Compounded Preparation - Organization - pharmacy-1"
Description: "Synthetic Organization example supporting the compounded preparation care-transition scenario."
* active = true
* identifier[0].system = "http://example.org/org-id"
* identifier[0].value = "PHARM-01"
* name = "Example Compounding Pharmacy"

Instance: extcomp-formula-1
InstanceOf: DocumentReference
Usage: #example
Title: "Compounded Preparation - DocumentReference (formula-1)"
Description: "Synthetic DocumentReference example supporting the compounded preparation care-transition scenario."
* status = #current
* type.text = "Example compounding monograph"
* custodian = Reference(extcomp-pharmacy-1)
* insert ExampleCompoundingMonograph

Instance: extcomp-ingredient-api
InstanceOf: SMPCompoundedIngredient
Usage: #example
Title: "Compounded Preparation - Substance (ingredient-api)"
Description: "Synthetic Substance example supporting the compounded preparation care-transition scenario."
* identifier[0].system = "http://example.org/ingredient-catalog"
* identifier[0].value = "ING-TOPIRAMATE"
* code.coding[0].system = $rxnorm
* code.coding[0].code = #38404
* code.coding[0].display = "topiramate"
* code.text = "Topiramate powder"
* description = "Active ingredient source material; this instance identifies the source container used for traceability."
* instance[0].identifier.system = "http://example.org/source-lot"
* instance[0].identifier.value = "API-TOPIRAMATE-2026-042"
* instance[0].expiry = "2027-03-31T23:59:59-04:00"
* instance[0].quantity.value = 5
* instance[0].quantity.unit = "g"
* instance[0].quantity.system = UOM
* instance[0].quantity.code = #g

Instance: extcomp-ingredient-vehicle
InstanceOf: SMPCompoundedIngredient
Usage: #example
Title: "Compounded Preparation - Substance (ingredient-vehicle)"
Description: "Synthetic Substance example supporting the compounded preparation care-transition scenario."
* identifier[0].system = "http://example.org/ingredient-catalog"
* identifier[0].value = "ING-VEHICLE-01"
* code.text = "Ora-Sweet and Ora-Plus vehicle (1:1)"
* description = "Inactive oral suspension vehicle used in this fictional preparation."
* instance[0].identifier.system = "http://example.org/source-lot"
* instance[0].identifier.value = "VEH-2026-118"
* instance[0].expiry = "2027-01-31T23:59:59-05:00"
* instance[0].quantity.value = 500
* instance[0].quantity.unit = "mL"
* instance[0].quantity.system = UOM
* instance[0].quantity.code = #mL

Instance: extcomp-compound-med-1
InstanceOf: SMPCompoundedMedication
Usage: #example
Title: "Compounded Preparation - Medication (compound-med-1)"
Description: "Synthetic Medication example supporting the compounded preparation care-transition scenario."
* extension[formulaSource].valueReference = Reference(extcomp-formula-1)
* extension[preparationInstructions].valueString = "Refer to the pharmacy-controlled formula and batch record for preparation details. The formulaSource attachment illustrates the monograph format."
* extension[storageInstructions].valueString = "Keep in the original labeled container and follow the dispensing pharmacy label for temperature, handling, and discard instructions. Contact the pharmacy if those instructions are missing."
* identifier[0].system = "http://example.org/compound-lot"
* identifier[0].value = "CMP-2026-0901"
* code.coding[0] = http://example.org/compound-catalog#TOPIRAMATE-20-SUSP "Topiramate 20 mg/mL oral suspension"
* code.text = "Compounded topiramate 20 mg/mL oral suspension"
* status = #active
* form.text = "Oral suspension"
* ingredient[0].itemReference = Reference(extcomp-ingredient-api)
* ingredient[0].itemReference.display = "topiramate"
* ingredient[0].isActive = true
* ingredient[0].strength.numerator.value = 20
* ingredient[0].strength.numerator.unit = "mg"
* ingredient[0].strength.numerator.system = UOM
* ingredient[0].strength.numerator.code = #mg
* ingredient[0].strength.denominator.value = 1
* ingredient[0].strength.denominator.unit = "mL"
* ingredient[0].strength.denominator.system = UOM
* ingredient[0].strength.denominator.code = #mL
* ingredient[1].itemReference = Reference(extcomp-ingredient-vehicle)
* ingredient[1].itemReference.display = "Ora-Sweet and Ora-Plus vehicle (1:1)"
* ingredient[1].isActive = false
* batch.lotNumber = "CMP-2026-0901"
* batch.expirationDate = "2026-10-01T23:59:59-04:00"

Instance: extcomp-request-1
InstanceOf: SMPCompoundedMedicationRequest
Usage: #example
Title: "Compounded Preparation - MedicationRequest (request-1)"
Description: "Synthetic MedicationRequest example supporting the compounded preparation care-transition scenario."
* extension[preparationReason].valueCodeableConcept.text = "Unable to swallow solid oral dosage forms and needs to continue the established 20 mg/mL suspension"
* status = #active
* intent = #order
* medicationReference = Reference(extcomp-compound-med-1)
* subject = Reference(extcomp-patient-1)
* authoredOn = "2026-08-31"
* requester = Reference(extcomp-requester-1)
* reasonCode[0].text = "Seizure control"
* dosageInstruction[0].text = "Take 5 mL by mouth twice daily."
* dosageInstruction[0].timing.repeat.frequency = 2
* dosageInstruction[0].timing.repeat.period = 1
* dosageInstruction[0].timing.repeat.periodUnit = #d
* dosageInstruction[0].route.text = "Oral route"
* dosageInstruction[0].doseAndRate[0].doseQuantity.value = 5
* dosageInstruction[0].doseAndRate[0].doseQuantity.unit = "mL"
* dosageInstruction[0].doseAndRate[0].doseQuantity.system = UOM
* dosageInstruction[0].doseAndRate[0].doseQuantity.code = #mL
* dispenseRequest.quantity.value = 120
* dispenseRequest.quantity.unit = "mL"
* dispenseRequest.quantity.system = UOM
* dispenseRequest.quantity.code = #mL
* dispenseRequest.expectedSupplyDuration.value = 12
* dispenseRequest.expectedSupplyDuration.unit = "days"
* dispenseRequest.expectedSupplyDuration.system = UOM
* dispenseRequest.expectedSupplyDuration.code = #d
* dispenseRequest.performer = Reference(extcomp-pharmacy-1)

Instance: extcomp-dispense-1
InstanceOf: SMPCompoundedMedicationDispense
Usage: #example
Title: "Compounded Preparation - MedicationDispense (dispense-1)"
Description: "Synthetic MedicationDispense example supporting the compounded preparation care-transition scenario."
* status = #completed
* medicationReference = Reference(extcomp-compound-med-1)
* subject = Reference(extcomp-patient-1)
* performer[0].function.text = "Compounding and dispensing pharmacy"
* performer[0].actor = Reference(extcomp-pharmacy-1)
* location = Reference(extcomp-location)
* performer[1].function.text = "Pharmacist reviewing the prepared product and counseling the patient"
* performer[1].actor = Reference(extcomp-pharmacist)
* authorizingPrescription[0] = Reference(extcomp-request-1)
* quantity.value = 120
* quantity.unit = "mL"
* quantity.system = UOM
* quantity.code = #mL
* whenPrepared = "2026-09-01T09:15:00-04:00"
* whenHandedOver = "2026-09-01T14:30:00-04:00"
* dosageInstruction[0].text = "Take 5 mL by mouth twice daily."
* dosageInstruction[0].timing.repeat.frequency = 2
* dosageInstruction[0].timing.repeat.period = 1
* dosageInstruction[0].timing.repeat.periodUnit = #d
* dosageInstruction[0].route.text = "Oral route"
* dosageInstruction[0].doseAndRate[0].doseQuantity.value = 5
* dosageInstruction[0].doseAndRate[0].doseQuantity.unit = "mL"
* dosageInstruction[0].doseAndRate[0].doseQuantity.system = UOM
* dosageInstruction[0].doseAndRate[0].doseQuantity.code = #mL

Instance: extcomp-statement-1
InstanceOf: SMPCompoundedMedicationStatement
Usage: #example
Title: "Compounded Preparation - MedicationStatement (statement-1)"
Description: "Synthetic MedicationStatement example supporting the compounded preparation care-transition scenario."
* basedOn[0] = Reference(extcomp-request-1)
* partOf[0] = Reference(extcomp-dispense-1)
* status = #active
* medicationReference = Reference(extcomp-compound-med-1)
* subject = Reference(extcomp-patient-1)
* effectivePeriod.start = "2026-09-01"
* dateAsserted = "2026-09-02T10:00:00-04:00"
* note[0].text = "At care-transition reconciliation, Avery Clinician confirmed the pharmacy label, concentration, dose volume, batch, and discard date with Jordan and the pharmacy. No change to the order was made."
* informationSource = Reference(extcomp-requester-1)
* reasonCode[0].text = "Seizure control"
* dosage[0].text = "Take 5 mL by mouth twice daily."
* dosage[0].timing.repeat.frequency = 2
* dosage[0].timing.repeat.period = 1
* dosage[0].timing.repeat.periodUnit = #d
* dosage[0].route.text = "Oral route"
* dosage[0].doseAndRate[0].doseQuantity.value = 5
* dosage[0].doseAndRate[0].doseQuantity.unit = "mL"
* dosage[0].doseAndRate[0].doseQuantity.system = UOM
* dosage[0].doseAndRate[0].doseQuantity.code = #mL

Instance: extcomp-pharmacist
InstanceOf: $us-core-practitioner
Usage: #example
Title: "Compounded Preparation - Practitioner (pharmacist)"
Description: "Synthetic Practitioner example supporting the compounded preparation care-transition scenario."
* identifier[0].system = "http://example.org/provider-id"
* identifier[0].value = "PH-200"
* name[0].family = "Pharmacist"
* name[0].given[0] = "Morgan"

Instance: extcomp-location
InstanceOf: Location
Usage: #example
Title: "Compounded Preparation - Location (location)"
Description: "Synthetic Location example supporting the compounded preparation care-transition scenario."
* status = #active
* name = "Example Compounding Pharmacy - preparation and dispensing site"
* managingOrganization = Reference(extcomp-pharmacy-1)
