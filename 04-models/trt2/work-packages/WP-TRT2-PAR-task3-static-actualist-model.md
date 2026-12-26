# WP-TRT2-PAR Task 3: static-actualist countermodel

**Verification record (2026-12-26):** Advisor verification PASS WITH FINDINGS (ai-bridge inbox/thinx-muse/2026-12-26-thinx-003-trt-par-task3-verdict.md). Lean 4.28.0 build and all 11 axiom-audit lines reproduced independently, byte for byte. Findings applied in this record text: the arbitrary-Act0 generalization retracted (cardinality), "BR-A0 alone" qualified by the encoded premises, the AX-4 reduced nondefinability claim recorded as unproved, and the AX-5 operator-clause ruling recorded in section 3. Adoption of the A0 amendment and any TRT2-C01 registry change remain JD decisions.



**Status:** Construction note for independent Advisor verification (thinx-003). Built 2026-12-26 in the TRT Program Prime channel at JD's direction to follow the channel recommendations. Nothing here adopts the A0 foundational amendment, changes an axiom, or promotes a claim. Adoption remains JD's decision after this bridge-removal check, per the Task 2 registration.
**Governing texts:** work package WP-TRT2-primitive-action-refinement (Task 3 and execution obligation 9), Task 2 candidate definition as clarified 2026-12-16 and verified 2026-12-17, axioms AX-1 to AX-5 (foundations/axioms.md), typed ontology contract vocabulary (Schema, Cons, Adm, Step, Interp) from the Theorem Obligation 1 (TO-1) contract version 0.2. All paths under 04-models/trt2/ in the consolidated repository jdlongmire/triadic-reality-theory.
**Machine-checked core:** ParTask3.lean beside this note, Lean 4.28.0 (pinned toolchain leanprover/lean4:v4.28.0), core only, no Mathlib, no imports, no declared axioms. Build log and axiom audit in lean-build.log: exit 0, no sorryAx, every headline theorem within {propext, Quot.sound}.

## Task and pass criteria

Task 3 (work package text): reconstruct static actualist structuralism as a model with differentiated constrained structure and primitive Obtains, no transition and no A0; test both brute actualist and necessitarian variants. Pass: model or precise inconsistency proof, with assumptions recorded; failure to explain is not automatically inconsistency.

Execution obligation 9 (Advisor review finding 9) adds: the base theory must be named, since static actualism alone is trivially consistent and any inconsistency would be relative to Triadic Reality Theory (TRT) minus AX-3; the necessitarian variant needs a stated modal logic; the model should be machine-checked at a pinned revision; the package must say how AX-4 (Irreducibility) is reduced.

Recorded qualifications carried into this build: the semantic witness is theory-relative and the no-A0 model cannot itself be the witness, so the model is extended to carry two A0 interpretations (section 7); range membership is existential over actualizable specifications and depends on the clause 2 denotation account, which is recorded in section 2 before any range witness is relied on; joint necessity is expected to be conditional on bridge principle BR-A0, and this model is the bridge-removal check (section 6); non-vacuity must be exhibited (section 8).

## 1. Base theory and signature

Base theory: TRT minus AX-3, that is AX-1 (L3 as constraint), AX-2 (Representability), AX-4 (Irreducibility), AX-5 (Typed stages), over the typed vocabulary below. AX-3 (primitive transition relation A) is dropped, and with it any A0 efficacy: the signature contains no transition relation, no step operator, and no actualizing map. Status label: definition of the test, per obligation 9.

Sorts and predicates, aligned with the Task 2 candidate typing and the TO-1 contract:

- Det, determinate contents: total classical valuations over event identifiers, Nat to Bool in the finite core. Membership in Det makes no reference to Obtains and no reference to A0, as the clarified candidate definition requires.
- Spec, specifications: finite record lists, records being (event identifier, outcome bit) pairs, the Rec sort of the TO-1 contract. Content is supplied by I-infinity (unbounded informational representability); a specification is finite content, not an entity.
- denotes(s, x): content x extends every record in specification s. See section 2.
- L3coh(s): some determinate content extends s. This is the Cons condition of the TO-1 contract restated for specifications: L3 (ontological logical constraint: Identity, Non-Contradiction, Excluded Middle) admits s exactly when a classical content realizes it.
- Phys(s): physical admissibility, a stand-in predicate in the finite core (event 1 cannot be specified false). The debt to Theorem Obligation 6 (TO-6) is named, not discharged; nothing in the results depends on the stand-in's content, only on Phys being a proper restriction beyond coherence.
- Actualizable(s): L3coh(s) and Phys(s), the actualizable stage of AX-5 and the declared domain sort of the candidate A0 signature.
- Obtains(x): primitive predicate on Det. Act is the subcollection of Det on which Obtains holds.

## 2. Clause 2 denotation account (recorded before any range witness)

Advisor finding 4 owes an account of what an A0 input denotes and whether that reading commits TRT to nonactual entities. Recorded account, status label: construction, offered for verification, clause 2 remaining the clause most likely to be revised:

A specification denotes a determinate content x when x extends the specification, that is, when x agrees with every record the specification carries. Denotation is a many-to-many extension relation between finite content and total content. A specification is a finite syntactic object, a list of records; it is not a nonactual thing awaiting selection, and denoting is not pointing at an entity. Determinate contents in Det are content-types individuated by their total assignment, in the same way the TO-1 contract's Model sort carries candidate valuations without ontological commitment to each valuation as an entity.

Commitment assessment, stated plainly: the model treats Det extensionally, as a sort of total assignments. If Det is read as a domain of independently instantiated nonactual possibilities, the construction would assume what the work package forbids assuming. Read as content-types, as the contract's Model sort is read, it does not. The construction is neutral between those readings and the results below use only the extension relation, never the existence of a denoted content as an entity. Whether TRT's official reading of Det carries the stronger commitment is a Task 2 and Task 5 question; this build flags it rather than settling it.

With the account recorded, range witnesses may be relied on inside the model: range membership for an A0 interpretation is existential over actualizable specifications, per the Task 2 ledger carry-forward.

## 3. Brute variant: construction

Construction. Fix a nonempty subcollection Act0 of Det. Obtains(x) holds exactly when x is in Act0, as a primitive fact: the obtaining totality is given, not produced, selected, or transitioned into. There is no modal structure and no efficacy. The finite core takes Act0 = {chiStar}, chiStar the everywhere-true content; every result below is stated for the finite core. The generalization to arbitrary Act0 is retracted in its original form on Advisor verification (2026-12-26): Spec is countable, so a partial function out of Spec has at most countable range, while an obtaining totality can be uncountable (all Boolean sequences, each denoted by the empty actualizable specification); individual spec-coverage therefore does not guarantee an A0 expansion realizing an arbitrary Act0. The singleton witnesses stand. A generalization survives only for at most countable Act0 with a chosen covering specification per member, or under a strengthened coverage premise stated as such.

Axiom status in the brute variant:

- AX-1 (L3 as constraint): satisfied. Every obtaining content is a total classical valuation, so Identity, Non-Contradiction, and Excluded Middle hold at every event identifier for everything actual. Machine-checked as ax1. Status: construction fact.
- AX-2 (Representability): satisfied. Specifications embed the naturals, so the representable domain is unbounded (ax2_unbounded); representability entails neither admissibility (the glut specification [(0,true),(0,false)] is representable and not L3-coherent) nor actuality (an actualizable specification denotes a content that does not obtain) (ax2_no_entailment). Status: construction fact.
- AX-4 (Irreducibility): reduced, not satisfied as stated. Full account in section 5.
- AX-5 (Typed stages): distinctness satisfied; operator clause strained under one of two readings. The four stages are strictly separated with witnesses at each boundary: representable but not admissible (glut specification), admissible but not actualizable ([(1,false)]), actualizable but not actual ([(2,false)] denoting a non-obtaining content), actual (chiStar) (ax5_distinct). The operator clause says maps between stages are explicit operators, never silent coercions. The representable-to-admissible and admissible-to-actualizable steps are explicit predicates (L3coh, Phys). The actualizable-to-actual step has no operator in this model: Obtains is primitive. Two readings: (a) the clause governs maps the theory posits, and static actualism posits no map into actuality, so the clause is satisfied vacuously at that boundary; (b) the clause requires an explicit operator for every stage transition, in which case static actualism fails AX-5, and supplying the operator reintroduces a primitive actualizing map, which is A0 in shape if not in name. This build does not choose between the readings. Advisor ruling on verification (2026-12-26): the clause requires an explicit operator whenever a map between stages is asserted or used, and contains no existence requirement for a map at every adjacent boundary; both variants therefore respect the clause as written. A stronger existential reading would exclude both map-free constructions at the last boundary, and even an explicit map would need a separate connection to Obtains to entail BR-A0's exact range equality. Whether to strengthen the foundations text to the existential reading remains a Task 5 question for JD. Status: conditional derivation, conditional on the clause as written.

What the brute variant shows: differentiated, L3-constrained, physically restricted structure with primitive Obtains and no transition and no efficacy is consistent with AX-1, AX-2, AX-5 distinctness, and the reduced AX-4 of section 5. What it does not show: any explanation of why Act0 obtains rather than another totality. That explanatory gap is the adversarial record's standing point, and per the pass criterion, failure to explain is not inconsistency. Status: construction plus recorded limit.

## 4. Necessitarian variant: construction

Modal logic: S5, universal accessibility over a world sort. Construction: worlds W (two worlds in the finite core), Obtains constant across worlds: ObtainsW(w, x) holds exactly when Obtains(x) holds in the brute variant. Necessity Box(phi) is truth at every world. Then the obtaining content obtains necessarily, non-obtaining contents necessarily do not obtain, and the S5 principles T, 4, and 5 hold for every proposition over worlds by universality of accessibility (necessitarian, s5_principles). Axiom status at each world is identical to section 3. Necessity is grounded in the constancy of the totality, with no efficacy anywhere in the structure. Status: construction fact.

Recorded observation, status label: assessment for verification. With Obtains constant across worlds, the modal structure does no discriminating work: the necessitarian variant is the brute variant with modal labelling, unless worlds are allowed to vary in their content structure while agreeing on Obtains. A stronger necessitarianism, in which the totality is the unique L3-coherent physically admissible totality and necessity is grounded in that uniqueness, is not constructed here and would need the admissibility assessment (TO-6) to do real work. As constructed, the variant answers the package's question (a necessitarian static actualism without A0 exists) while showing that bare S5 constancy buys no explanatory gain over brute givenness.

## 5. AX-4 reduction account

AX-4 as stated: no co-primitive is definable from the other two. In a signature with no Action primitive, the clauses mentioning Action (Action not definable from Logic and Information; Logic not definable from Information and Action; Information not definable from Logic and Action) are unstatable, not false and not vacuously true in any informative sense: the reduced theory simply has no term for the third co-primitive. The reduction adopted here, status label: recorded interpretation for verification:

- AX-4 reduces to its Logic/Information fragment: L3-coherence is not definable from representability, and representable content is not definable from the L3 filter. The first half is witnessed in the finite core: on the same representable domain with the same denotation relation, the coherence filter can vary (classical coherence versus a glut-tolerant filter), so coherence verdicts are not determined by representability alone (ax4_li_fragment). The second half is structural: the filter is a predicate on specifications and determines no content. Limit recorded on Advisor verification (2026-12-26): the Lean theorem exhibits an everywhere-true predicate alongside a rejected specification and does not prove the reduced nondefinability claim; with denotes fixed, L3coh is explicitly definable by existence of an extending content. A definability claim about representability alone needs a specified language and a separate argument, and is recorded here as unproved.
- The Action clauses are dropped with the signature. Consequence, stated plainly: this model cannot be cited as satisfying AX-4 as written, and any Task 4 irreducibility result must be stated against the full signature. Equally, the model does not violate AX-4: nothing in it defines a co-primitive from others, because the would-be definiendum is absent. Whether absence-without-violation is the right verdict on AX-4 is part of what the adoption decision weighs.

## 6. Bridge-removal check

BR-A0 as registered: for every determinate content x in Det, Obtains(x) if and only if x is in the range of A0, asserted as necessary across admissible interpretations, range membership existential over actualizable specifications.

With BR-A0 in force: joint necessity of Action for actuality holds, by premise. The left-to-right direction is the necessity claim itself in premise form, as the ledger records. No derivation is claimed.

With BR-A0 removed: the claim does not survive. The brute and necessitarian constructions satisfy the base theory (AX-1, AX-2, reduced AX-4, AX-5 distinctness, AX-5 operator clause on reading (a)) with Obtains nonempty and no A0 in the signature. The machine-checked independence core: one and the same base structure admits an A0 expansion satisfying BR-A0 and an expansion (empty efficacy) violating it while Obtains stays nonempty (witness_pair, bra0_fails_empty). A third expansion shows the right-to-left direction also carries content under the clarified typing: range can strictly exceed Act (bra0_fails_wide). Therefore BR-A0 is not derivable from the base theory as encoded, and "no A0, no actuality" rests on BR-A0 alone within the encoded premises, or equivalently on adopting AX-3 in its refined A0 form. The qualifier matters (Advisor verification, 2026-12-26): AX-4 enters in reduced form, and the AX-5 operator clause enters under the ruling recorded in section 3. Status: conditional derivation (independence relative to the base theory as encoded, for the singleton construction).

Two premises BR-A0 itself carries, surfaced by the construction:

- Spec-coverage: BR-A0's left-to-right direction requires every obtaining content to be yielded from some actualizable specification. If an obtaining content had no actualizable specification denoting it, no A0 with the declared domain could satisfy BR-A0. The finite core satisfies coverage for chiStar (specifications s1 and s2, both actualizable, both denoting chiStar). Whether coverage holds in the intended interpretation is an additional commitment adoption would take on.
- Denotation dependence: range membership is existential over specifications, so BR-A0 inherits the clause 2 denotation account of section 2.

Pairwise insufficiency, addressed directly: Logic and Information without Action do not derive actuality inside TRT's own rules, and nothing here claims otherwise. What the model shows is that Logic, Information, and primitive Obtains are jointly consistent without Action. Insufficiency of the pair is explanatory (no account of why this totality obtains), not logical (no inconsistency in its absence). Pairwise insufficiency alone does not establish the third primitive's necessity, per Advisor finding 2; this build confirms that warning from the model side.

Pre-declared registry outcome, triggered: necessity rests on BR-A0 alone within the encoded premises, so if the adoption decision proceeds on this evidence, the honest registry shape is the TRT2-C01 split into a conditional theorem (joint necessity conditional on BR-A0) plus a kept axiom (BR-A0, or AX-3 refined), not "C01 proved." The split and the adoption remain JD's decision.

## 7. Semantic witness

Obligation: two admissible interpretations agreeing on what obtains and differing on efficacy, theory-relative per the corrected qualification. Discharged by extending the model, since the no-A0 model cannot itself be the witness.

Construction: A01 defined only on specification s1 = [(0,true)], yielding chiStar; A02 defined only on s2 = [(0,true),(2,true)], yielding chiStar. Both specifications are actualizable and denote chiStar (s1_actualizable, s2_actualizable). The interpretations agree on Obtains (same base structure), both satisfy BR-A0, hence agree on range, and differ in domain and graph: A01 is not A02 (witness_pair). With BR-A0 removed, interpretations may also differ in range, witnessed by the empty and wide expansions of section 6. Status: construction, machine-checked.

Assessment, for verification: the witness shows A0 is not a relabelled Obtains in the graph sense, since efficacy carries information (which specifications are efficacious) that Obtains does not. It also shows the limit of that distinction under BR-A0: everything about which contents obtain is fixed by Obtains, and A0's surplus content is entirely in the specification-to-content routing. Whether routing surplus is enough to count as primitive efficacy rather than bookkeeping is a judgment the adoption decision carries; the construction makes the surplus exact so the judgment is informed.

## 8. Non-vacuity

Exhibited: chiStar obtains under an independent interpretation (a fixed total content, specified without reference to Obtains or A0), and an actualizable specification denotes it (nonvacuity). Joint realizability of the base premises with nonempty Obtains is therefore shown, not left open. The same model can serve as the predecessor-free realization owed under finding 4 in the weak sense that actuality here has no antecedent state at all; whether that satisfies the obligation's intent, which concerned A0 application without a predecessor, is recorded as open, since this model has no A0 application to exhibit.

## 9. Machine-checking: scope and limits

ParTask3.lean encodes the finite core: sorts, denotation, stage predicates, brute Obtains, AX-1, AX-2 (unboundedness and non-entailment), AX-5 distinctness, the AX-4 Logic/Information fragment witness, the semantic witness pair, the bridge-removal independence core (expansions on both sides of BR-A0 over one base structure), the wide-range expansion, and the necessitarian S5 frame with its principles. Axiom audit: no sorryAx; dependencies within {propext, Quot.sound}; s5_principles depends on no axioms.

What the prose carries beyond the finite core, labelled as such:

- Generalization from the singleton Act0: retracted for arbitrary Act0 on Advisor verification (2026-12-26) for the cardinality reason in section 3. What remains prose, not machine-checked, is the at-most-countable case with chosen covering specifications.
- The AX-5 operator-clause readings and the AX-4 reduction verdict. These are interpretation questions about foundations text; no finite encoding settles them.
- Explanatory insufficiency of static actualism. This is the adversarial record's philosophical claim, preserved, not formalized; the model shows consistency, and consistency is all Task 3's pass criterion requires.
- The stronger necessitarianism of section 4 (uniqueness-grounded necessity) is not constructed; it resists finite encoding until the admissibility assessment (TO-6) has content.

## 10. Pass criteria disposition

- Model or precise inconsistency proof, assumptions recorded: model constructed, both variants; assumptions recorded in sections 1 to 5. Met.
- Base theory named (obligation 9): TRT minus AX-3, section 1. Met.
- Modal logic stated (obligation 9): S5, universal accessibility, section 4. Met.
- Machine-checked at a pinned revision (obligation 9): Lean 4.28.0 pinned toolchain, ParTask3.lean, audit in lean-build.log. Met for the finite core; prose scope in section 9.
- AX-4 reduction stated (obligation 9): section 5. Met as a recorded interpretation.
- Bridge-removal check (finding 2, Task 2 ledger): section 6. Result: necessity rests on BR-A0 alone within the encoded premises; TRT2-C01 split outcome triggered for JD's decision.
- Semantic witness (finding 3 as corrected): section 7, by model extension. Met.
- Denotation account before range witnesses (finding 4, ledger carry-forward): section 2. Met as a recorded account with commitment assessment.
- Non-vacuity (Astra pass): section 8. Met.
- Failure to explain not treated as inconsistency: sections 3 and 6. Met.

Open items this build does not close: AX-5 operator-clause reading (Task 5 foundations text); Det commitment reading (Task 2 clause 2, Task 5); spec-coverage of Act in the intended interpretation; stronger necessitarianism pending TO-6; predecessor-free A0 realization in the strong sense (Task 4 non-vacuity model); step-projection claim (Task 5).

Human-Curated, AI-Enabled (HCAE)
