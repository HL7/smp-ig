### Compounded preparations

#### Overview

Compounded preparations are medications compounded for an individual patient in response to an identified need. Compounding involves combining or modifying drug ingredients to tailor a medication to that patient's needs. It can address gaps when commercially available products do not provide a suitable dose or dosage form. See [Falconer & Steadman (2017)](https://pmc.ncbi.nlm.nih.gov/articles/PMC5313249/) and the [FDA overview of human drug compounding](https://www.fda.gov/drugs/guidance-compliance-regulatory-information/human-drug-compounding).

Examples of clinical needs that may prompt compounding include:

- Difficulty swallowing solid medications when a suitable liquid is unavailable.
- An individualized dose or concentration that available products cannot provide.
- Administration through a feeding tube when an appropriate formulation is unavailable.

These examples of indications are described by [Falconer & Steadman (2017)](https://pmc.ncbi.nlm.nih.gov/articles/PMC5313249/).

For care transitions, the medication record needs to communicate the prepared formulation, its ingredients and concentration, and the associated order, dispensing event, and reported use. The profiles and examples on this page show how to exchange that information in FHIR.

#### FHIR profiling design

The FHIR R4 design separates the prepared product and its ingredients from the order, dispensing event, and reported medication use. The order, dispense, and statement refer to the same compounded Medication so that receiving systems can retain the formulation details throughout the care transition.

##### Summary of FHIR profiles

| Profile | Parent | Purpose and key information |
| --- | --- | --- |
| [SMPCompoundedIngredient](StructureDefinition-smp-compounded-ingredient.html) | `Substance` | Describes an ingredient's identity and optional source container/lot, expiry, and source quantity for traceability. |
| [SMPCompoundedMedication](StructureDefinition-smp-compounded-medication.html) | [SMP Medication](StructureDefinition-smp-medication.html) | Describes the prepared product, identifier, code, status, form, ingredients, active flags, concentration, batch, and all three product extensions. |
| [SMPCompoundedMedicationRequest](StructureDefinition-smp-compounded-medication-request.html) | [US Core MedicationRequest](https://hl7.org/fhir/us/core/STU8.0.1/StructureDefinition-us-core-medicationrequest.html) | Records preparation reason, product reference, patient, author, date, structured dose, requested quantity, expected supply duration, and intended pharmacy. |
| [SMPCompoundedMedicationDispense](StructureDefinition-smp-compounded-medication-dispense.html) | [US Core MedicationDispense](https://hl7.org/fhir/us/core/STU8.0.1/StructureDefinition-us-core-medicationdispense.html) | Records product, patient, performers and roles, location, authorizing order, supplied quantity, preparation/handover times, and structured directions. |
| [SMPCompoundedMedicationStatement](StructureDefinition-smp-compounded-medication-statement.html) | [SMP MedicationStatement](StructureDefinition-smp-medicationstatement.html) | Records current use, order and dispense links, product, patient, effective period, assertion time, information source, and structured dose. |

The product requires a code, status, form, and at least one ingredient. Every ingredient requires an identity and an explicit active/inactive flag; invariant `smp-extemp-1` requires at least one active ingredient. Ingredient identity can be a CodeableConcept or a reference to a compounded Substance or SMP Medication. Substance references allow source materials to be described separately from the prepared product.

The order, dispense, and statement constrain `medication[x]` to a reference to the compounded Medication. Ingredient source quantities describe source containers, while `Medication.ingredient.strength` describes the ingredient's strength or concentration in the prepared product. `MedicationDispense.quantity` records the final amount supplied.

##### Preparation-specific extensions

| Extension | Context and value | Purpose |
| --- | --- | --- |
| [SMPCompoundedFormulaSource](StructureDefinition-compounded-formula-source.html) | Medication; Reference(DocumentReference) | `formulaSource` references a DocumentReference describing the controlled formula or monograph. |
| [SMPCompoundedPreparationInstructions](StructureDefinition-compounded-preparation-instructions.html) | Medication; string | `preparationInstructions` gives supplementary notes and directs users to the controlled formula. |
| [SMPCompoundedStorageInstructions](StructureDefinition-compounded-storage-instructions.html) | Medication; string | `storageInstructions` directs the receiving team to the labeled handling instructions. |
| [SMPCompoundedPreparationReason](StructureDefinition-compounded-preparation-reason.html) | MedicationRequest; CodeableConcept | `preparationReason` records the clinical reason for compounding. |

Each extension slice is optional, at most once, and Must Support. When present, its value is required exactly once; nested extensions are prohibited.

##### Resource relationships

```mermaid
%%{init: {"themeVariables": {"fontSize": "18px"}, "flowchart": {"nodeSpacing": 24, "rankSpacing": 48}}}%%
flowchart TB
    Statement["SMPCompoundedMedicationStatement<br/>(reconciled use)"] -->|basedOn| Order["SMPCompoundedMedicationRequest<br/>(order)"]
    Statement -->|partOf| Dispense["SMPCompoundedMedicationDispense<br/>(supply)"]
    Dispense -->|authorizingPrescription| Order
    Statement -->|medicationReference| Product["SMPCompoundedMedication<br/>(prepared product)"]
    Order -->|medicationReference| Product
    Dispense -->|medicationReference| Product
    Product -->|ingredient| Ingredients["SMPCompoundedIngredient<br/>(active ingredient and vehicle)"]
    Product -->|formulaSource| Formula["DocumentReference<br/>(base64-encoded example monograph PDF)"]
```

#### Examples

The following fictional scenario provides the clinical context for the comprehensive standalone examples:

<p align="center">
    <img src="./compounded-preparations-scenario.svg" alt="Jordan Example's compounded topiramate for seizure control, from prescription through care transition" style="width: 100%; float: none; align: middle;"/>
</p>

Jordan Example, an older adult moving between care settings, takes compounded topiramate oral suspension for seizure control and cannot swallow solid oral dosage forms. Avery Clinician renews the prescription at the established 20 mg/mL concentration so Jordan can continue using the same dose volume during the transition. The order records the indication, the reason for compounding, and the intended pharmacy.

On August 31, 2026, Avery orders 5 mL by mouth twice daily in this fictional case. Each 5 mL dose contains 100 mg of topiramate. The requested 120 mL represents a 12-day supply. The prescription details are illustrative exchange data.

On September 1, Example Compounding Pharmacy prepares the suspension using its controlled formula. The record identifies topiramate powder and the inactive Ora-Sweet and Ora-Plus vehicle, with source container identifiers, available quantities, and expiration dates. Morgan Pharmacist reviews the product and counsels Jordan. The dispensing record identifies the pharmacy, pharmacist, dispensing site, preparation and handover times, and 120 mL supplied.

The prepared product has lot `CMP-2026-0901` and an illustrative recorded discard date of October 1. Its preparation note points to the pharmacy-controlled formula and batch record. The storage note points to the dispensing label.

On September 2, Avery reconciles the medication during the care transition, confirming the pharmacy label, concentration, dose volume, batch, and discard date with Jordan and the pharmacy. The resulting medication statement links to the same product, order, and dispensing event. The receiving team can see what was ordered, what was supplied, and what was reported as current use without inferring that dispensing proves administration.

The compounded examples represent one patient's preparation, prescription, dispensing event, and reported medication use. They demonstrate five compounded profiles and four extensions in two forms.

##### Clinical data in the FHIR examples

The diagram shows where the standalone examples record the indication, why compounding is needed, and how the order, supply, and reconciled use share the same patient and prepared medication.

[![FHIR resources and example values for Jordan's compounded topiramate, from prescription to care transition](compounded-topiramate-fhir.svg)](compounded-topiramate-fhir.svg)

##### Example summary

- **Comprehensive standalone examples.** `input/fsh/EX_SMPExtemporaneous-comprehensive.fsh` defines 12 linked resources, each with `Usage: #example`. The [prepared Medication](Medication-extcomp-compound-med-1.html), [order](MedicationRequest-extcomp-request-1.html), [dispense](MedicationDispense-extcomp-dispense-1.html), and [reconciled medication statement](MedicationStatement-extcomp-statement-1.html) provide entry points into the scenario.
- **Collection Bundle.** `input/fsh/EX_SMPExtemporaneousPrep.fsh` defines the [Compounded Preparation Example](Bundle-compounded-preparation-example.html), containing ten resources declared with `Usage: #inline`. Matching lowercase UUID URNs connect the Bundle entries.

The Bundle includes the patient, requester, pharmacy, formula reference, two ingredient Substances, Medication, MedicationRequest, MedicationDispense, and MedicationStatement. The comprehensive examples add a pharmacist, location, and reconciliation note. Both orders and the comprehensive dispense and statement include structured dosage details. The Bundle dispense and statement record the directions as text. In both example sets, `Medication.extension[formulaSource]` resolves to a DocumentReference with a generic example monograph PDF embedded as base64 in `content.attachment.data`. The PDF illustrates the types of information a controlled monograph contains.

The prepared Medication uses different coding in the two examples:

| Example | Medication coding | Meaning |
| --- | --- | --- |
| Comprehensive standalone | `http://example.org/compound-catalog#TOPIRAMATE-20-SUSP` | Illustrative local code for the topiramate 20 mg/mL oral suspension. |
| Collection Bundle | `http://www.nlm.nih.gov/research/umls/rxnorm#38404` (`topiramate`) | Ingredient-level RxNorm concept. Read with the separate strength and dosage form. |

Both examples retain the formulation description in `Medication.code.text`, the dosage form in `Medication.form.text`, and the concentration in `Medication.ingredient.strength`. Both active-ingredient Substance resources use RxNorm `38404`.

The ingredient source quantities (5 g and 500 mL) describe source containers, not amounts consumed in preparation. The 120 mL dispense quantity describes the final product supplied.

The order and medication statement record seizure control in `reasonCode`. The order's `preparationReason` extension records Jordan's inability to swallow solid oral dosage forms and need to continue the established 20 mg/mL suspension.

In the comprehensive examples, patient, prescriber, pharmacy, pharmacist, and location resources provide the remaining context. `Reference(...)` links the standalone resources using resource type and ID. In the Bundle, references instead resolve against `entry.fullUrl` UUID URNs; pharmacist and location resources are omitted.

The comprehensive standalone examples populate every element explicitly marked Must Support in the five compounded profiles. The simpler Bundle does not populate all of these optional elements, such as dispensing location and active-ingredient description. Must Support is distinct from minimum cardinality: optional elements do not become mandatory in every instance merely because the comprehensive examples populate them. Inherited profile requirements still apply.

##### Example instances and profiles

The following tables connect the published standalone instances and the inline Bundle resources to the five compounded profiles, then identify the standalone instances demonstrating each extension.

| Profile | Published standalone example instance |
| --- | --- |
| [SMPCompoundedIngredient](StructureDefinition-smp-compounded-ingredient.html) | [extcomp-ingredient-api](Substance-extcomp-ingredient-api.html), [extcomp-ingredient-vehicle](Substance-extcomp-ingredient-vehicle.html) |
| [SMPCompoundedMedication](StructureDefinition-smp-compounded-medication.html) | [extcomp-compound-med-1](Medication-extcomp-compound-med-1.html) |
| [SMPCompoundedMedicationRequest](StructureDefinition-smp-compounded-medication-request.html) | [extcomp-request-1](MedicationRequest-extcomp-request-1.html) |
| [SMPCompoundedMedicationDispense](StructureDefinition-smp-compounded-medication-dispense.html) | [extcomp-dispense-1](MedicationDispense-extcomp-dispense-1.html) |
| [SMPCompoundedMedicationStatement](StructureDefinition-smp-compounded-medication-statement.html) | [extcomp-statement-1](MedicationStatement-extcomp-statement-1.html) |

The inline resources below are contained in the [Compounded Preparation Example Bundle](Bundle-compounded-preparation-example.html). The identifiers shown are resource IDs within that Bundle; references resolve through the entries' UUID `fullUrl` values.

| Profile | Resource ID within the Collection Bundle |
| --- | --- |
| [SMPCompoundedIngredient](StructureDefinition-smp-compounded-ingredient.html) | `ingredient-api`, `ingredient-vehicle` |
| [SMPCompoundedMedication](StructureDefinition-smp-compounded-medication.html) | `compound-med-1` |
| [SMPCompoundedMedicationRequest](StructureDefinition-smp-compounded-medication-request.html) | `request-1` |
| [SMPCompoundedMedicationDispense](StructureDefinition-smp-compounded-medication-dispense.html) | `dispense-1` |
| [SMPCompoundedMedicationStatement](StructureDefinition-smp-compounded-medication-statement.html) | `statement-1` |

##### Extension examples

| Extension | Published standalone example instance and element |
| --- | --- |
| [SMPCompoundedFormulaSource](StructureDefinition-compounded-formula-source.html) | [extcomp-compound-med-1](Medication-extcomp-compound-med-1.html), `extension[formulaSource]`, referencing [extcomp-formula-1](DocumentReference-extcomp-formula-1.html) |
| [SMPCompoundedPreparationInstructions](StructureDefinition-compounded-preparation-instructions.html) | [extcomp-compound-med-1](Medication-extcomp-compound-med-1.html), `extension[preparationInstructions]` |
| [SMPCompoundedStorageInstructions](StructureDefinition-compounded-storage-instructions.html) | [extcomp-compound-med-1](Medication-extcomp-compound-med-1.html), `extension[storageInstructions]` |
| [SMPCompoundedPreparationReason](StructureDefinition-compounded-preparation-reason.html) | [extcomp-request-1](MedicationRequest-extcomp-request-1.html), `extension[preparationReason]` |
