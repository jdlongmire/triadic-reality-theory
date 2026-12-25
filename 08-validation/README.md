# Acceptance record

Run `python3 08-validation/check.py` from the root after regenerating the original traceability reports. Add `--lean` to run the candidate build, proof checker and dependency report. Missing tools must fail that option. The two modes have different scopes.

| Gate | Standing at integration | Requirement before cutover |
|---|---|---|
| G1 | Conditional. [Prior review](../04-models/trt2/validation/g1-integrity-audit.md) predates the refined contract. | Independently review the [F1–F5 disposition](../02-theory/README.md), confirm EXT-001 handling and preserve unresolved contexts. |
| G2 | Conditional contract evidence only. | Establish conformity of the finite TRT-M0 instance with explicit syntax and encoding. Audit all dependency, axiom, nonvacuity and semantic obligations. A toy witness is insufficient. |
| G3 | Finite examples reproduced. | Reproduce the compiled negative suite independently and classify the failures. |
| G4 | Source identities, draft dispositions and registry routes recorded. | Review the semantic mapping of each claim to evidence, including inherited negative results. |
| G5 | Pending. | Named independent reviewer from a different role, owner disposition of licensing and open decisions, and JD's approval of the replacement ADR. |

Use the [standing review requirements](../04-models/trt2/validation/pr-005-advisor-disposition.md). TO-2 through TO-6 may remain explicitly open. No passing migration check closes any scientific obligation. A reviewer should record name, role, source and target revisions, commands, exceptions and decision for each gate.

Human-Curated, AI-Enabled (HCAE)
