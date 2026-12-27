# Joint claim index

The [functional baseline](../01-foundations/functional-baseline.md) maps the 27 December examination to ONT-001–004, LOG-001–002 and ACT-001. The [LoA analysis](../03-law-of-actualization/constitutive-scope.md) traces ACT-002, PHY-001, OPN-001 and OPN-003. Both records preserve existing proof classifications.

[Original numbered claims](../traceability/generated/coverage-report.md) retain their dependency graph. The following [candidate records](../04-models/trt2/governance/claim-status-registry.md) retain their own identifiers because they carry different evidential burdens. Similar wording does not merge their proof statuses.

| Source ID | Scope | Source classification | Evidence route |
|---|---|---|---|
| TRT2-C01 | Three co-primitives (L3, I-infinity, A) are jointly necessary and irreducible for determinate actuality | axiom (hard core, argued in v1) | [Hard core](../1-hypothesis/hard-core.md) |
| TRT2-C02 | Canonical candidate equation: chi is A0 applied to I-infinity conditioned on L3 | definition | [foundations/canonical-synthesis-v1.0-candidate.md](../04-models/trt2/foundations/canonical-synthesis-v1.0-candidate.md) |
| TRT2-C03 | Syntactic Sigma-infinity is distinct from semantic Omega_L3 | definition | [formalization/syntax-semantics.md](../04-models/trt2/formalization/syntax-semantics.md) |
| TRT2-C04 | Quantum physical states relate to semantic models by an interpretation map, not an untyped literal subset relation | definition | [formalization/syntax-semantics.md](../04-models/trt2/formalization/syntax-semantics.md), [foundations/typed-ontology-contract-v0.1.md](../04-models/trt2/foundations/typed-ontology-contract-v0.1.md) (controlling contract; see note below) |
| TRT2-C05 | Sequential actualization is a partial, history-preserving operator with independent admissibility rules | unresolved obligation | [theorem-obligations/TO-1.md](../04-models/trt2/theorem-obligations/TO-1.md), [models/TRT-M0/](../04-models/trt2/models/TRT-M0/) |
| TRT2-C06 | Born probabilities and outcome selection follow from the triad | unresolved obligation | [theorem-obligations/TO-2.md](../04-models/trt2/theorem-obligations/TO-2.md) |
| TRT2-C07 | No-signaling, Lorentz covariance, and microcausality hold, as separate requirements | unresolved obligation | [theorem-obligations/TO-3.md](../04-models/trt2/theorem-obligations/TO-3.md) |
| TRT2-C08 | Epistemic-to-ontic minimality | unresolved obligation | [theorem-obligations/TO-4.md](../04-models/trt2/theorem-obligations/TO-4.md) |
| TRT2-C09 | Logos grounding of the triad | interpretation | [foundations/logos-grounding.md](../04-models/trt2/foundations/logos-grounding.md) |
| TRT2-C10 | Physical admissibility and dynamical closure | unresolved obligation | [theorem-obligations/TO-6.md](../04-models/trt2/theorem-obligations/TO-6.md), [formalization/physical-admissibility.md](../04-models/trt2/formalization/physical-admissibility.md) |
| TRT2-C11 | Partial trace does not generally erase all local coherence | definition (established physics correction) | [formalization/physical-admissibility.md](../04-models/trt2/formalization/physical-admissibility.md) |
| TRT2-C12 | Decoherence does not by itself solve outcome selection | definition (established physics correction) | [formalization/physical-admissibility.md](../04-models/trt2/formalization/physical-admissibility.md) |
| TRT2-C13 | Operational quantum instruments and POVM updates are distinct from ontological actualization | definition | [formalization/sequential-actualization.md](../04-models/trt2/formalization/sequential-actualization.md) |

Note on C04: "map" in the captured scope wording is qualified by the controlling contract. `Interp : Q -> Model -> Prop` is a partial relation, not a function: neither totality, injectivity nor surjectivity is assumed, so a state may have several interpreting models or none. The captured source registry wording is preserved unchanged.

[TO-1](../04-models/trt2/theorem-obligations/TO-1.md) concerns C05. The conditional contract has a reviewed proof record. A physical instance remains unresolved. TO-2, TO-3, TO-4, TO-5 and TO-6 correspond respectively to C06, C07, C08, the bridge behind C09, and C10. C11–13 constrain interpretation. No candidate record is counted among the original verified claims.

Human-Curated, AI-Enabled (HCAE)
