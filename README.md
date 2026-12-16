# smp-ig
#The PSS for SMP is moving through approvals (PSS-2264) and for final TSC approval will require a repository location for the artefacts in the FHIR implementation guide being created

## Local builds

Use [FHIR IG Publisher 3.0.9 or newer](https://github.com/HL7/fhir-ig-publisher/releases) with the current HL7 FHIR template. With the Publisher JAR in `input-cache`, run this from the repository root:

```sh
java -jar input-cache/publisher.jar -ig ig.ini
```

The [HL7 Publisher helper scripts](https://github.com/HL7/ig-publisher-scripts) can also be kept as ignored local files. If QA reports pages for removed resources, move the generated `output`, `temp`, and `fsh-generated` directories aside before rebuilding.
