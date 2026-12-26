# WP-G2-2 | Reader evidence guide

JD accepted the [design](DESIGN.md) on 26 December 2026. This implementation is submitted for independent review. It leaves the captured candidate and the status registry intact.

A panel with the left contact low and right contact high starts on the left. Reading low advances the selector. Reading high then returns it to the left. A proposed third reading of high on the left is a legal raw transition and contradicts the first reading. Changing the initial left contact to high would change the first physical output. Those consequences depend on the imported stability, routing and readout assumptions.

## Reading the Lean file

[Reader.lean](Reader.lean) uses the captured syntax interface and its record projection. The event and record carriers are both pairs of bits. The two fields encode address and level, with a tagged syntax atom and a truth table on four atoms. The selector is part of the operational state. It changes on every step, while preparation stays fixed.

| Obligation | Witness or theorem | Scope |
|---|---|---|
| C1–C3 | keep, record, exhaust | Append retains earlier records, records the proposed event and introduces no other member. |
| N1, N5 | conflict, glut, conforms | The raw contradictory history is satisfied by an all-true valuation. No classical valuation satisfies it. |
| N2 | joint, conflict, conforms | The bare third report breaks consistency after two compatible reads. |
| N3 / NT-2 | reachable | Two concrete admitted transitions from the empty history. |
| N4 | badRead | A high left report alone is consistent but incompatible with the fixed low left contact. |
| L0 | conforms | The filter excludes the all-true valuation. |
| Physical effect | determines, progress, selectorMatters | For histories matching the wiring, a next reading exists. Every admitted routed reading agrees with the selected contact. Correct repeated readings can fail routing. |
| TO-1 and closure | consistent, retained | The captured conditional theorem applies. Closure concerns membership only. |

## Negative controls

**NT-3.** Within one preparation, the contact address fixes the context and the list position distinguishes sample occurrences. The collision theorem separates two high reports that coincide when projected to the bit alone. Different levels on different contacts can coexist. Different levels at the same contact cannot. This test covers the declared reader contexts only.

**NT-4.** The noConstant theorem excludes a constant response over a cycle for every mixed panel, including its reverse. The noStuck theorem covers every address and panel including equal levels. The historical constant-frame and constant-nonActual tests remain specified-only for the LRT import. This fragment has no frame measure, Gleason assumption or bridge axiom against which to instantiate those tests. No repair of EXT-001 is claimed.

[The audit](../../08-validation/g2/README.md) reruns the six original compiled rejections unchanged. Its Python cross-check enumerates all 16 record membership masks, four preparations, two selectors and two candidate levels. The 256 trials deliberately include unreachable histories. Counts describe a finite test space, never observed frequencies or probabilities. The Lean proofs instead quantify over lists of arbitrary finite length.

The construction shows what follows from the specified reader. It leaves the necessity of primitive Action, physical derivation of the instrument, quantum probabilities, contextual composition in other domains and the remaining theorem obligations open.

Human-Curated, AI-Enabled (HCAE)
