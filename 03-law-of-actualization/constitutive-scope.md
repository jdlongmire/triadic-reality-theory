# Law of Actualization | Which conclusions follow?

**Scope record · 27 December 2026.** Companion to the [functional baseline](../01-foundations/functional-baseline.md). These five questions organize the foundational discussion. The [LoA-1 through LoA-10 investigations](README.md) keep their existing numbering and open research status.

## Constitutive restrictions and their premises

| Restriction | Premise and warranted inference | Test of the inference |
|---|---|---|
| Logical admissibility | For a state s, Actual(s) implies s ∈ D. The adopted gate gives s ∈ D ⇒ Adm(L₃, s). See [ACT-001](../traceability/claims/ACT-001.yaml). | A coherent description without a realization witness tests the converse. An actual state failing the gate challenges the premise. |
| Informational determinacy | Specifying what obtains requires a distinction in content. | Ask which alternative is excluded. This gives no numerical entropy, lower bound on storage or detectable physical record. |
| Composition | The charter requires every actualized proposition to be jointly consistent with every other across the whole of X. Whether two propositions contradict is assessed for the same proposition, context, time and respect. | p and ¬p can each have a separate witness and lack a joint witness. Separate admissibility cannot establish joint admissibility. See [OPN-001](../traceability/claims/OPN-001.yaml). |
| Succession | Where events are ordered, a history must satisfy its specified compatibility conditions at each extension. | p at one event and ¬p at another can describe change. A rule preserving old entries and admitting new ones needs its own justification and a nonempty example. |
| Historical irrevocability | With a fixed history, event reference and truth conditions, affirming and denying the same occurrence is inconsistent. | A changed record need not change the fact recorded. Non-contradiction alone supplies no cross-history identification rule or mechanism for retaining data. |

### Reset, novelty and invariance

Let T(0) = T(1) = 0. Both initial states have the same image. No function of that final bit alone can recover both inputs. A history containing the initial bit can distinguish the runs. The [retained-record test](README.md) adds a reader, whose address and response determine whether it detects that distinction. A complete account of history can thus distinguish runs even when their instantaneous state suffices for predicting the next step.

For a set H of event tokens, H ⊊ H ∪ {e} follows exactly when e ∉ H. Event novelty requires an independent criterion of event identity. The identity map on a bit cannot by itself distinguish a new event from no event. Cumulative inclusion imposes no invertibility requirement on T.

Holding a governing relation fixed preserves its assignments to identical arguments. Whether equivalent preparations continue to face the same relation is a separate operational question. Define equivalence before comparing outcomes. A change in the rule fits the minimum unless an independent premise excludes it.

### Order requires explicit premises

In [ACT-002](../traceability/claims/ACT-002.yaml), f ≺ e means f ∈ Cond(e). The [adopted rulings 4, 5 and 11](../0-program-methods/sessions/2026-11-16-reconciliation-rulings.md) distinguish event typing, conditioning and obtaining. Exclusion of Prior Actuality (EPA) says e ∉ Cond(e). Transitivity of Conditioning (TC) propagates prerequisites.

Given f ≺ e, put H(e) = Cond(e) ∪ {e}. TC carries every prerequisite of f into Cond(e), and f itself belongs there. Thus H(f) ⊆ H(e). If e belonged to H(f), either e = f or e ≺ f. The first violates EPA directly. The second yields e ≺ e by TC. Hence H(f) ⊊ H(e). A finite directed cycle would imply strict self-inclusion.

The argument depends on both axioms. Without TC, three direct requirements a ≺ b, b ≺ c, c ≺ a are locally asymmetric and irreflexive. Without EPA, a transitive relation may contain self-dependence. Structural relations inside a jointly described configuration need a separate warrant before counting as generative dependencies. The configuration path X → Y → X can revisit a value without repeating an event.

### Boundary with physical recovery

- [PHY-001](../traceability/claims/PHY-001.yaml) treats local finiteness as a posit. On a locally finite interval with comparable endpoints, maximum chain length counts steps. Two paths of two and three steps have the same endpoints and maximum length three for the interval. Assigning that maximum to both paths erases the difference. A physical duration rule needs independent calibration and path information.
- For nonzero cycle counts across common boundaries, (N_A/N_B)(N_B/N_C) = N_A/N_C by cancellation. Repeatability across intervals needs evidence beyond the identity.
- The [QCC Task 2 record](../04-models/trt2/work-packages/WP-TRT2-QCC-task2-summary.md) uses a PR box to refute the entailment of information causality from its declared operational premise set S_op. Information causality itself is not refuted and remains a deferred candidate principle. Whether the full axiom set together with S_op entails it is undetermined until the Task 4 embedding audit. No quantum bound, information-causality axiom or exclusivity principle follows from this scope record.

A claim of additional physical discrimination must identify an independently specified model, the precise restriction it violates and the premises that justify exclusion. The [physical recovery track](../traceability/claims/OPN-003.yaml) remains separate.

Human-Curated, AI-Enabled (HCAE)
