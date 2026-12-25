# Formal projects and integrity limits

| Project | Scope and evidence |
|---|---|
| [Original core](../formalization/README.md) | Existing primitive and irreducibility checks retain their original scope. |
| [Candidate contract](../04-models/trt2/formalization/lean/README.md) | Pinned Lean 4.28.0. The [PR 5 disposition](../04-models/trt2/validation/pr-005-advisor-disposition.md) records a conditional result on a particular revision. Its audit requirements remain binding. |
| [Imported LRT](../formalization/lrt/) | Isolated from evidence for the new synthesis. See the [integrity record](../04-models/trt2/governance/integrity-findings.md). |

**Proposed EXT-001 correction for Research Principal review.** Source 0177dc4a0acaebfb5e3c3b4d187205c14b476c05 labels the import established. The audit carried at 6b6fd0c7fd33c059cb22a0e5864b56185d849e70 reports counterexamples to gleason_theorem and bridge_principle, vacuous conclusions and an incomplete build at the audited revision. Reclassify the evidential question as open while retaining imported proof status. This proposal does not alter an axiom or erase the original record.

A repair must replace the invalid assumptions with justified statements, check that the conclusions have substantive content, rebuild all affected steps and audit downstream uses. Record the exact toolchain and dependencies. A successful isolated build of the candidate contract cannot validate this chain.

Keep the three projects separate. For the candidate require a clean build, the proof checker, the dependency graph, all-theorem axiom inventory, statement pins, declaration review and the [independent review plan](../04-models/trt2/validation/vv-plan.md). Classify any missing evidence as outstanding.

Human-Curated, AI-Enabled (HCAE)
