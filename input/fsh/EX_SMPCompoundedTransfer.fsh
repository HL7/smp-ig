Instance: compounded-preparation-example
InstanceOf: SMPBundle
Usage: #example
Title: "SNF-to-home-health medication list with a compounded medication"
Description: "Jordan Example's transfer medication list and the resources needed to review it at home health intake."
* entry[0].fullUrl = "https://snf.example.org/fhir/List/extcomp-transfer-list"
* entry[=].resource = extcomp-transfer-list
* entry[+].fullUrl = "https://snf.example.org/fhir/MedicationStatement/extcomp-metoprolol"
* entry[=].resource = extcomp-metoprolol
* entry[+].fullUrl = "https://snf.example.org/fhir/MedicationStatement/extcomp-amlodipine"
* entry[=].resource = extcomp-amlodipine
* entry[+].fullUrl = "https://snf.example.org/fhir/MedicationStatement/extcomp-statement-1"
* entry[=].resource = extcomp-statement-1
* entry[+].fullUrl = "https://snf.example.org/fhir/Medication/extcomp-compound-med-1"
* entry[=].resource = extcomp-compound-med-1
* entry[+].fullUrl = "https://snf.example.org/fhir/MedicationRequest/extcomp-request-1"
* entry[=].resource = extcomp-request-1
* entry[+].fullUrl = "https://snf.example.org/fhir/DocumentReference/extcomp-formula-1"
* entry[=].resource = extcomp-formula-1
* entry[+].fullUrl = "https://snf.example.org/fhir/Patient/extcomp-patient-1"
* entry[=].resource = extcomp-patient-1
* entry[+].fullUrl = "https://snf.example.org/fhir/PractitionerRole/extcomp-snf-role"
* entry[=].resource = extcomp-snf-role
* entry[+].fullUrl = "https://snf.example.org/fhir/Practitioner/extcomp-requester-1"
* entry[=].resource = extcomp-requester-1
* entry[+].fullUrl = "https://snf.example.org/fhir/Organization/extcomp-snf"
* entry[=].resource = extcomp-snf

Instance: extcomp-transfer-list
InstanceOf: SMPMedicationList
Usage: #example
Title: "Jordan Example's transfer medication list"
Description: "Snapshot of the medications the SNF confirmed as current before transfer to home health."
* status = #current
* mode = #snapshot
* title = "SNF-to-home-health transfer medication list"
* code = $loinc#104209-2
* subject = Reference(extcomp-patient-1)
* source = Reference(extcomp-snf-role)
* date = "2026-09-02T10:00:00-04:00"
* entry[0].item = Reference(extcomp-metoprolol)
* entry[+].item = Reference(extcomp-amlodipine)
* entry[+].item = Reference(extcomp-statement-1)

RuleSet: TransferMedicationStatement
* status = #active
* subject = Reference(extcomp-patient-1)
* informationSource = Reference(extcomp-snf-role)
* dateAsserted = "2026-09-02T10:00:00-04:00"

RuleSet: TransferOralDose(dosage, frequency, amount, unit)
* {dosage}.timing.repeat.frequency = {frequency}
* {dosage}.timing.repeat.period = 1
* {dosage}.timing.repeat.periodUnit = #d
* {dosage}.route = $snomed#26643006 "Oral route (qualifier value)"
* {dosage}.doseAndRate[0].doseQuantity = {amount} UOM#{unit}

Instance: extcomp-metoprolol
InstanceOf: SMPMedicationStatement
Usage: #example
Title: "Current metoprolol use at transfer"
Description: "A standard coded prescription drug on the SNF transfer list."
* insert TransferMedicationStatement
* medicationCodeableConcept = $rxnorm#866924 "metoprolol tartrate 25 MG Oral Tablet"
* reasonCode = $snomed#38341003 "Hypertensive disorder, systemic arterial (disorder)"
* dosage[0].text = "Take 25 mg by mouth twice daily."
* insert TransferOralDose(dosage[0], 2, 25, mg)

Instance: extcomp-amlodipine
InstanceOf: SMPMedicationStatement
Usage: #example
Title: "Current amlodipine use at transfer"
Description: "The second standard prescription drug on the SNF transfer list."
* insert TransferMedicationStatement
* medicationCodeableConcept = $rxnorm#197361 "Amlodipine 5 MG Oral Tablet"
* reasonCode = $snomed#38341003 "Hypertensive disorder, systemic arterial (disorder)"
* dosage[0].text = "Take 5 mg by mouth daily."
* insert TransferOralDose(dosage[0], 1, 5, mg)

Instance: extcomp-statement-1
InstanceOf: SMPMedicationStatement
Usage: #example
Title: "Current compounded topiramate use at transfer"
Description: "Current use of the compounded suspension, with links to the formulation and existing SNF order."
* insert TransferMedicationStatement
* medicationReference = Reference(extcomp-compound-med-1)
* basedOn = Reference(extcomp-request-1)
* effectivePeriod.start = "2026-09-01"
* reasonCode = $snomed#91175000
* reasonCode.text = "Seizure control"
* dosage[0].text = "Take 5 mL (100 mg topiramate) by mouth twice daily."
* insert TransferOralDose(dosage[0], 2, 5, mL)

Instance: extcomp-compound-med-1
InstanceOf: SMPCompoundedMedication
Usage: #example
Title: "Compounded topiramate 20 mg/mL oral suspension"
Description: "The final formulation referenced by the topiramate statement and original SNF order."
* code = http://example.org/compound-catalog#TOPIRAMATE-20-SUSP "Topiramate 20 mg/mL oral suspension"
* code.text = "Compounded topiramate 20 mg/mL oral suspension"
* status = #active
* form.text = "Oral suspension"
* ingredient[0].itemCodeableConcept = $rxnorm#38404 "topiramate"
* ingredient[=].isActive = true
* ingredient[=].strength.numerator = 20 UOM#mg
* ingredient[=].strength.denominator = 1 UOM#mL
* ingredient[+].itemCodeableConcept.text = "Ora-Sweet and Ora-Plus vehicle (1:1)"
* ingredient[=].isActive = false
* extension[formulaSource].valueReference = Reference(extcomp-formula-1)

Instance: extcomp-request-1
InstanceOf: SMPCompoundedMedicationRequest
Usage: #example
Title: "Existing SNF order for compounded topiramate"
Description: "The original order accompanying the medication statement as reconciliation context."
* extension[preparationReason].valueCodeableConcept.text = "Difficulty swallowing solid topiramate and need for the established oral suspension"
* status = #active
* intent = #order
* medicationReference = Reference(extcomp-compound-med-1)
* subject = Reference(extcomp-patient-1)
* authoredOn = "2026-08-31"
* requester = Reference(extcomp-requester-1)
* reasonCode = $snomed#91175000
* reasonCode.text = "Seizure control"
* dosageInstruction[0].text = "Take 5 mL (100 mg topiramate) by mouth twice daily."
* insert TransferOralDose(dosageInstruction[0], 2, 5, mL)

Instance: extcomp-formula-1
InstanceOf: DocumentReference
Usage: #example
Title: "Illustrative compounding monograph"
Description: "A generic example monograph illustrating the documentation that can accompany a formulation."
* status = #current
* type.text = "Example compounding monograph"
* custodian = Reference(extcomp-snf)
* insert ExampleCompoundingMonograph

Instance: extcomp-patient-1
InstanceOf: $us-core-patient
Usage: #example
Title: "Jordan Example"
Description: "The fictional patient transferring from a skilled nursing facility to home health."
* meta.profile[0] = Canonical($us-core-patient|8.0.1)
* identifier.system = "http://example.org/mrn"
* identifier.value = "EX-10001"
* name.use = #official
* name.family = "Example"
* name.given = "Jordan"
* gender = #unknown
* birthDate = "1942-05-14"

Instance: extcomp-requester-1
InstanceOf: $us-core-practitioner
Usage: #example
Title: "Avery Clinician"
Description: "The SNF clinician who ordered Jordan's compounded topiramate."
* meta.profile[0] = Canonical($us-core-practitioner|8.0.1)
* identifier.system = "http://example.org/provider-id"
* identifier.value = "P-100"
* name.family = "Clinician"
* name.given = "Avery"

Instance: extcomp-snf-role
InstanceOf: $us-core-practitionerrole
Usage: #example
Title: "Avery Clinician at the sending SNF"
Description: "Avery's SNF role, identifying the source of the transfer list and medication statements."
* meta.profile[0] = Canonical($us-core-practitionerrole|8.0.1)
* active = true
* practitioner = Reference(extcomp-requester-1)
* organization = Reference(extcomp-snf)
* telecom.system = #email
* telecom.value = "care-team@snf.example.org"

Instance: extcomp-snf
InstanceOf: $us-core-organization
Usage: #example
Title: "Example Skilled Nursing Facility"
Description: "The organization that sends the medication list."
* meta.profile[0] = Canonical($us-core-organization|8.0.1)
* active = true
* name = "Example Skilled Nursing Facility"

Instance: extcomp-hha-np
InstanceOf: $us-core-practitioner
Usage: #example
Title: "Morgan Rivera"
Description: "The nurse practitioner who takes over Jordan's medication management at home health intake."
* meta.profile[0] = Canonical($us-core-practitioner|8.0.1)
* identifier.system = "http://example.org/provider-id"
* identifier.value = "P-200"
* name.family = "Rivera"
* name.given = "Morgan"

Instance: extcomp-hha-role
InstanceOf: $us-core-practitionerrole
Usage: #example
Title: "Morgan Rivera, nurse practitioner at the receiving HHA"
Description: "Morgan's role at the home health agency receiving the medication list."
* meta.profile[0] = Canonical($us-core-practitionerrole|8.0.1)
* active = true
* practitioner = Reference(extcomp-hha-np)
* organization = Reference(extcomp-hha)
* code = $snomed#224571005 "Nurse practitioner (occupation)"
* telecom.system = #email
* telecom.value = "care-team@hha.example.org"

Instance: extcomp-hha
InstanceOf: $us-core-organization
Usage: #example
Title: "Example Home Health Agency"
Description: "The organization that receives the medication list for home health intake."
* meta.profile[0] = Canonical($us-core-organization|8.0.1)
* active = true
* name = "Example Home Health Agency"
