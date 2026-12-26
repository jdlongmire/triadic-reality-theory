# PAR Task 4 summary

Primitive Action Refinement (PAR) Task 4 for Triadic Reality Theory (TRT), built 2026-12-26 against bridge principle BR-A0 as adopted by JD the same day. Full note: 04-models/trt2/work-packages/WP-TRT2-PAR-task4-joint-necessity.md. Machine-checked core: ParTask4.lean, Lean 4.28.0, exit 0, 11 headline theorems, axioms within {propext, Quot.sound}, no sorryAx.

## Result

The conditional half of the TRT2-C01 split is now stated and machine-checked in finite form. Given BR-A0 and the adopted domain typing, every obtaining content is yielded by an actualizable specification and everything so yielded obtains (tier 1, no axioms). With denotation-respect added, the covering specification also denotes the content obtained (tier 2, no axioms), which is spec-coverage in its strong form; that strong form is an additional commitment beyond the adoption record, which names the tier 1 commitment, and tier 2 stays conditional on the unadopted premise. Joint necessity is conditional on BR-A0 and the adopted typing. The Action deletion test is proved in finite form; the Logic and Information theorems are not deletion tests, and their necessity is carried by the typing premises (Det, Spec, actualizable domain), per Advisor verification 2026-12-26. Pairwise insufficiency remains explanatory, not logical, and no necessity conclusion is drawn from it.

## Non-vacuity and predecessor-freedom

The Task 3 base structure expanded by efficacy interpretation A01 satisfies the encoded amended premises with chiStar obtaining under an independent interpretation, so joint realizability of the encoded premises is exhibited and the conditional theorem is not vacuous over the model. The same application is the predecessor-free realization exhibit: no transition relation, step operator, time order, or antecedent actual state figures in it. Scope limits: the Lean BRA0 is the plain biconditional in one interpretation, so BR-A0 modal strength (necessary across admissible interpretations) is not encoded; AX-4 is not shown in the model; the AX-5 operator is shown only at the actualizable-to-actual boundary, earlier boundaries having predicates only. The step-projection claim remains owed under Task 5.

## One new premise surfaced

Denotation-respect (whatever A0 yields from a specification is denoted by that specification) is not stated in the adopted candidate text, and the strong form of spec-coverage needs it. Tier 1 results stand without it. Advisor verification 2026-12-26 ruled it independent of the adopted premises and sufficient, not necessary, for strong coverage, and recommends registering it in the gate G1 recheck as a named companion premise, DR-A0, status candidate axiom pending JD adoption.

## Limits, plainly

BR-A0 is not derivable from the other primitives (Task 3 independence core restated); TRT2-C01 is not proved. AX-4 nondefinability as written is unproved and needs a specified language; the witness pair shows efficacy is not determined by the extension of Obtains, and by Padoa method would show A0 not definable in the encoded theory from the shared vocabulary once the A02 half (domain typing and denotation-respect for A02) is added. Repository continuous integration (CI) does not compile ParTask4.lean or ParTask3.lean; green checks are not evidence for either, and both join the build at G1. BR-A0 bounds the obtaining totality to at most countable in every admissible interpretation, since specifications are countable; that constraint on intended interpretations is recorded, not hidden. Gate G1 does not reclose on this build; the amended set remains adopted-but-recheck-pending under WP-TRT-G1-REOPEN-20261226.

## Next gates

Independent verification by thinx-003 returned PASS WITH FINDINGS 2026-12-26; findings 1 to 4 corrected in the record, diff check owed, merge waits on JD. Open obligations carried forward: AX-4 language and argument, DR-A0 adoption decision, step-projection proof and A0 name collision (Task 5), AX-5 existential reading, Det commitment reading, Theorem Obligation 6 (TO-6) admissibility content.

Human-Curated, AI-Enabled (HCAE)
