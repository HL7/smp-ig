### Compounded preparations

#### Overview

Compounded preparations are medications compounded for an individual patient in response to an identified need. Compounding involves combining or modifying drug ingredients to tailor a medication to that patient's needs. It can address gaps when commercially available products do not provide a suitable dose or dosage form. See [Falconer & Steadman (2017)](https://pmc.ncbi.nlm.nih.gov/articles/PMC5313249/) and the [FDA overview of human drug compounding](https://www.fda.gov/drugs/guidance-compliance-regulatory-information/human-drug-compounding).

Examples of clinical needs that may prompt compounding include:

- Difficulty swallowing solid medications when a suitable liquid is unavailable.
- An individualized dose or concentration that available products cannot provide.
- Administration through a feeding tube when an appropriate formulation is unavailable.

These examples of indications are described by [Falconer & Steadman (2017)](https://pmc.ncbi.nlm.nih.gov/articles/PMC5313249/).

For care transitions, SMP uses the same medication list to report compounded and standard medications for reconciliation. The receiving team needs to identify the compound and its concentration, understand the dose and directions, and review the existing order or monograph when available. The exchange is between care organizations. Pharmacy prescribing, preparation, dispensing, and ingredient-lot tracking are outside this workflow.

#### FHIR profiling design

Use the existing [SMP Medication List](StructureDefinition-smp-medication-list.html) and [SMP MedicationStatement](StructureDefinition-smp-medicationstatement.html) for each medication on the list. The statement for a standard prescription drug can use `medicationCodeableConcept`. The statement for a compound uses `medicationReference` to point to an SMP Compounded Medication and records the patient's current dose and schedule. When exchanging a collection, the [SMP Bundle Medication List](StructureDefinition-smp-bundle.html) carries the list as its first entry, followed by statements and supporting resources.

| Compound-specific profile | Parent | Role in the medication list exchange |
| --- | --- | --- |
| [SMP Compounded Medication](StructureDefinition-smp-compounded-medication.html) | [SMP Medication](StructureDefinition-smp-medication.html) | Describes the formulation, dosage form, and ingredients, with strength or concentration when available. Each ingredient is identified as active or inactive, and at least one is active. |
| [SMP Compounded MedicationRequest](StructureDefinition-smp-compounded-medication-request.html) | [US Core MedicationRequest]({{site.data.fhir.ver.hl7_fhir_us_core}}/StructureDefinition-us-core-medicationrequest.html) | Provides the existing order when available. It references the same formulation as the statement. The optional [preparation reason](StructureDefinition-compounded-preparation-reason.html) explains why the prescriber chose a compound. |

When the original order accompanies the list, the compound statement can reference it in `basedOn`. The dose and frequency on the statement describe current use, while the order records what the prescriber originally directed.

When a monograph is available, the compounded Medication can link to a FHIR R4 DocumentReference through the optional [formula source extension](StructureDefinition-compounded-formula-source.html). A sender can include that DocumentReference as a supporting entry in the SMP collection Bundle or provide a resolvable reference to a separately available document.

<pre class="mermaid">
flowchart TD
    List["SMP Medication List"] -->|"entry.item"| Standard["SMP MedicationStatement for a standard drug"]
    List -->|"entry.item"| Compound["SMP MedicationStatement for the compound"]
    Compound -->|"medicationReference"| Product["SMP Compounded Medication"]
    Compound -.->|"basedOn (optional)"| Order["SMP MedicationRequest&lt;br/&gt;Compounded medication order"]
    Order -->|"medicationReference"| Product
    Product -.->|"formulaSource (optional)"| Doc["DocumentReference for the monograph"]
</pre>

#### SNF-to-home-health example

<figure>
  <a href="snf-to-home-health-workflow.svg">
    <img src="snf-to-home-health-workflow.svg" alt="Jordan Example transfers from Avery Clinician's skilled nursing facility to Morgan Rivera at the home health agency. The facility sends one SMP list containing metoprolol, amlodipine, and compounded topiramate, along with the original topiramate order and monograph. Morgan reviews the list with Jordan and checks the topiramate concentration and dose volume." style="display: block; width: 100%; height: auto;" />
  </a>
</figure>

The [Jordan Example use case](usecases.html#transfer-with-a-compounded-medication) illustrates a transfer list with two standard prescription medications and one compound already in use. The [SMP collection Bundle](Bundle-compounded-preparation-example.html) packages the same SNF resources shown individually below. Relative references resolve within the collection using the shared FHIR base in the entries' `fullUrl` values. See [FHIR R4 bundle reference resolution]({{site.data.fhir.path}}bundle.html#references).

| Example | What the receiving nurse practitioner can review |
| --- | --- |
| [Transfer medication list](List-extcomp-transfer-list.html) | The three current medication statements and the sending SNF clinician role. |
| [Metoprolol statement](MedicationStatement-extcomp-metoprolol.html) and [amlodipine statement](MedicationStatement-extcomp-amlodipine.html) | The standard medication codes and doses recorded as current at transfer. |
| [Topiramate statement](MedicationStatement-extcomp-statement-1.html) and [compounded Medication](Medication-extcomp-compound-med-1.html) | The patient's current 5 mL dose by mouth twice daily and the formulation's 20 mg/mL concentration, which gives 100 mg of topiramate per dose. The local product code identifies the formulation, while RxNorm identifies topiramate as the active ingredient. |
| [Existing SNF order](MedicationRequest-extcomp-request-1.html) | Avery Clinician's order for seizure control and the reason a compounded oral suspension was selected. |
| [Monograph DocumentReference](DocumentReference-extcomp-formula-1.html) | An embedded generic example PDF illustrating the type of supporting material a sender can include. |

For a future iteration, consider an explicit DocumentReference slice in the existing SMP Bundle if implementers need a common Must Support expectation for accompanying monographs. The example uses the current open Bundle slicing.
