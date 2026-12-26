# WP-G2-3 | Auditing the contract and the finite reader

The input is the Lean 4.28.0 contract captured at [the v2 baseline](../../04-models/trt2/formalization/lean/README.md). The project contains the schema, syntax bridge, seed and negative tests. The driver stages a fresh temporary copy without build outputs, adds [Reader.lean](../../04-models/TRT-M0/Reader.lean) beside the project modules and compiles it with the pinned toolchain. Only TRT2.Syntax may be imported directly by the reader. Its prepared-state and transition functions must remain independent of the schema, theorem proofs and each other. The original capture is never edited.

## Reproduce

In a clean checkout with Git, Python 3.11 or newer and elan, run the following from the repository root.

```sh
set -e
git rev-parse HEAD
test ! -d 04-models/trt2/formalization/lean/.lake/build
python3 08-validation/check.py --lean
python3 08-validation/g2/audit.py
```

The [integration workflow](../../.github/workflows/trt-consolidation.yml) records the tested checkout and PR head. For PRs the former can be a synthetic merge commit. The reader.json receipt counts truth-table trials and exclusions. The uploaded artifact includes the exit log, direct imports, resolved project declarations, axiom reports and dependency graph. A partial log from a failed run cannot support acceptance.

## Evidence interpretation

Lean resolves the source headers with `--deps`. The driver accepts the pinned Init entry and the explicit local module set. A real header containing nested comments, a line comment and comment markers in a string is compiled. A second import of Lean in the foreign-import probe must be rejected. The inspector itself imports Lean to read the environment. The audited library has a narrower boundary.

[Inventory.lean](Inventory.lean) enumerates declarations by defining module including generated names. It records references from types and bodies and rejects external dependencies outside Init. For every theorem it collects the kernel axiom dependencies. [The driver](audit.py) requires a one-to-one correspondence between theorems and reports, restricts axioms to propext and Quot.sound, and checks the transitive dependencies of admission. It tests missing, repeated and conflicting rows, an extra axiom and a forbidden path to consistency. These are mutations of audit evidence. They do not modify the preserved project.

The historical [Audit.lean](../../04-models/trt2/formalization/lean/Audit.lean) checks definitions and nine named statements used here (to1, adm_step_iff, closure, syn_to1, toy_conforms, toySyn_conforms, vGlut_not_L3, syn_both_excluded and required_rejections). Inventory.lean checks step_lemma and the other 28 named statements, plus the 17 named reader statements. Only the full compiled inventory supplies the authoritative axiom table. Generated auxiliary theorems are reported separately without individual statement pins.

A clean graph excludes particular dependencies. It cannot determine whether a physical assumption is justified. Independent semantic review remains necessary.

Human-Curated, AI-Enabled (HCAE)
