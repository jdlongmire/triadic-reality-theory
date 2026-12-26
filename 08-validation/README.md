# Acceptance record

Run `python3 08-validation/check.py` from the root after regenerating the original traceability reports. Add `--lean` to run the candidate build, proof checker and dependency report. Missing tools must fail that option. The two modes have different scopes.

| Gate | Standing at integration | Requirement before cutover |
|---|---|---|
| G1 | PASS (2026-12-25, independent Advisor review). | Independently review the F1-F5 disposition, confirm EXT-001 handling and preserve unresolved contexts. Done. |
| G2 | PASS (2026-12-26, independent Advisor review of PR #50 at pin 21fd637b). | Establish conformity of the finite TRT-M0 instance with explicit syntax and encoding. Audit all dependency, axiom, nonvacuity and semantic obligations. Done: finite reader, conformance witnesses, theorem inventory audit. |
| G3 | PASS (2026-12-25 at merged pin b7e2a25; rerun 2026-12-26 at evidence pin 21fd637b). | Reproduce the compiled negative suite independently and classify the failures. Done; no unclassified failure. |
| G4 | PASS (2026-12-26, independent Advisor review of PR #50 at pin 21fd637b). | Review the semantic mapping of each claim to evidence, including inherited negative results. Done, including the TRT2-C04 joint-index clarification. |
| G5 | PASS (2026-12-26). | Named independent reviewer from a different role (thinx-003, Advisor), owner disposition of licensing and open decisions (approved as a set by JD), and JD's approval of ADR-TRT-CON-001. Done. |

Use the [standing review requirements](../04-models/trt2/validation/pr-005-advisor-disposition.md). TO-2 through TO-6 may remain explicitly open. No passing migration check closes any scientific obligation. A reviewer should record name, role, source and target revisions, commands, exceptions and decision for each gate.

Human-Curated, AI-Enabled (HCAE)

## Convergence record (2026-12-26)

All five gates PASS. ADR-TRT-CON-001 approved by JD on 2026-12-26. PR #50 merged at the dispositioned pin 21fd637b, merge commit 386d4e63, tagged baseline/convergence-2026-12-26. The version 2 repository is superseded by this repository as the single research home; its tree is preserved under 04-models/trt2 with the manifest at 90-archive/manifest.json. Theorem obligations TO-2 through TO-6 and EXT-001 (open, imported proof status) remain open by design.
