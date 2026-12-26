# WP-TRT2-PAR Task 4: joint necessity conditional on BR-A0

**Status:** Construction note for independent Advisor verification (thinx-003). Built 2026-12-26 in the Triadic Reality Theory (TRT) Program Prime channel. Bridge principle BR-A0 was adopted by JD on 2026-12-26 as a kept axiom in clarified form (adoption record 00-governance/bra0-adoption-record.md in jdlongmire/triadic-reality-theory at main 83a2ac6e); TRT2-C01 stands split into a conditional theorem plus the kept axiom. This note states and machine-checks the finite core of that conditional theorem, exhibits the non-vacuity model of the encoded amended premises, and discharges the predecessor-free realization exhibit. Nothing here closes gate G1, which is governed by work package WP-TRT-G1-REOPEN-20261226, and nothing here promotes a claim beyond the labels stated.
**Governing texts:** work package WP-TRT2-primitive-action-refinement (Task 4 and execution obligations), Task 2 candidate definition as clarified 2026-12-16 and verified 2026-12-17, Task 3 record (static-actualist countermodel, bridge-removal check, semantic witness) with Advisor verification PASS WITH FINDINGS 2026-12-26, BR-A0 adoption record 2026-12-26. Paths under 04-models/trt2/ in the consolidated repository unless stated.
**Machine-checked core:** ParTask4.lean beside this note, Lean 4.28.0 (pinned toolchain leanprover/lean4:v4.28.0), core only, no Mathlib, no imports, no declared axioms. Build log and axiom audit in 04-models/trt2/formalization/lean/ParTask4-build.log: exit 0, no sorryAx, 11 headline theorems, dependencies within {propext, Quot.sound}, three theorems depending on no axioms at all (joint_necessity_tier1, joint_necessity_tier2, no_efficacy_no_actuality).

## Task and pass criteria

Task 4 (work package text): develop joint necessity and pairwise insufficiency theorem targets, using independently interpreted predicates for Logic, Information, Action, and Obtains with explicit bridge principles; do not define Obtains as the conjunction or assume the theorem in the proof; test deletion of each primitive and conservative definitional reductions. Pass: conditional proofs, independence models, or clearly unresolved obligations, with premise ledger. No universal impossibility claim absent proof.

Recorded qualifications carried into this build: any bridge principle of the form Obtains to A0 is the necessity claim itself in premise form and is never counted as a derivation (Advisor finding 2); pairwise insufficiency alone does not establish the third primitive's necessity; the non-vacuity check requires a model satisfying all proposed premises in which at least one independently interpreted instance obtains, or joint realizability recorded as open; the predecessor-free realization exhibit is owed and may share the non-vacuity model (finding 4); Task 4 is stated against the candidate exactly as clarified, and adoption revised nothing in the candidate text, so no re-registration was required (finding 9).

## 1. Premise ledger

Every result below is conditional on the premises listed here, and on nothing else. Status label: definition of the test.

Adopted premises:

- AX-1 (L3 as constraint), AX-2 (Representability), AX-5 (Typed stages), unchanged.
- AX-3 refined: primitive actualizing efficacy A0 with the five candidate clauses (primitivity, input standing, predecessor-freedom with derivative step projection, partiality and determinacy, non-temporality), signature A0 : Spec(L3) -> Det, domain declared as the actualizable stage.
- BR-A0, kept axiom: for every determinate content x in Det, Obtains(x) if and only if x is in the range of A0, necessarily across admissible interpretations. Range membership is existential over actualizable specifications in the domain of A0, under the clause 2 denotation account recorded in the Task 3 note (denotation as the extension relation).
- AX-4 (Irreducibility) as written, with the recorded limit that its nondefinability clauses are unproved and need a specified language and a separate argument.

Explicit additional premise, not in the adopted text, surfaced by this build:

- Denotation-respect: whatever A0 yields from a specification is denoted by that specification, in the extension sense. The candidate definition does not state this. The joint-necessity theorem is therefore stated in two tiers in section 2, so that exactly what needs denotation-respect is visible. Recommendation recorded for the G1 recheck: register denotation-respect explicitly, either as a clause of the refined AX-3 or as a named companion premise, since the strong form of spec-coverage reads naturally with it. Advisor verification 2026-12-26 (PASS WITH FINDINGS, ai-bridge inbox/thinx-muse/2026-12-26-thinx-003-trt-par-task4-verdict.md) ruled denotation-respect independent of the adopted premises and sufficient, but not necessary, for strong coverage: strong coverage needs one faithful route to each obtaining content, while denotation-respect requires every route to be faithful. The Advisor recommends registering it in the G1 recheck as a named companion premise, DR-A0 (denotation-respect): for every specification s in the domain of A0 and every determinate content x, if A0(s) = x then s denotes x, necessarily across admissible interpretations. Status: candidate axiom, pending JD adoption. JD decision 2026-12-26 registered DR-A0 as a named companion premise in the Gate G1 recheck (WP-TRT-G1-REOPEN-20261226), not as a clause of refined AX-3; registration is not adoption. Until JD adopts it, tier 2 stays conditional on an unadopted premise. The adoption record itself names the tier 1 commitment, not the strong form (section 2).

Encoding premises of the finite core, inherited from Task 3: Det as total classical valuations, Spec as finite record lists, Phys as a stand-in for physical admissibility with the Theorem Obligation 6 (TO-6) debt named, Obtains primitive with singleton extension in the model. Results are stated for the encoded premises; that qualifier applies to Action; joint necessity is conditional on BR-A0 and the adopted typing.

## 2. The conditional joint-necessity theorem

Statement, tier 1 (BR-A0 plus adopted domain typing only). Status label: conditional derivation, machine-checked as joint_necessity_tier1, depending on no axioms.

For any A0 interpretation A satisfying BR-A0 and defined only on actualizable specifications: (i) every obtaining content x is yielded by some actualizable specification s with A(s) = x; (ii) everything A yields, from any specification, obtains.

Statement, tier 2 (tier 1 plus denotation-respect). Status label: conditional derivation, machine-checked as joint_necessity_tier2, depending on no axioms.

Every obtaining content x is denoted by some actualizable specification s with A(s) = x. This is spec-coverage in its strong form. It is an additional commitment beyond the adoption record, which names the tier 1 commitment (every obtaining content is yielded from some actualizable specification) as the price of the axiom; the strong form is not adopted, and tier 2 stays conditional on the unadopted denotation-respect premise (candidate DR-A0, section 1). Joint necessity as established here is conditional on BR-A0 and the adopted typing.

Deletion tests, stated positively and exactly. Only the Action test deletes its primitive. The Logic and Information theorems keep the primitive in place and restate what the types already impose; they are not deletion tests, as Advisor verification 2026-12-26 established. Action necessity rests on BR-A0; Logic and Information necessity is carried by the typing premises (Det, Spec, and the actualizable domain).

- Action deletion. If efficacy yields nothing, nothing obtains (no_efficacy_no_actuality, no axioms). This is the necessity claim itself in contrapositive form, conditional on BR-A0 by construction. It is not a derivation of BR-A0 from Logic and Information, and Task 3 established that no such derivation exists relative to the base theory as encoded: the same base structure admits expansions on both sides of BR-A0 with Obtains nonempty (bra0_not_derivable, restating the Task 3 independence core).
- Logic, necessity carried by the typing. Every obtaining content is a total classical valuation, Identity, Non-Contradiction, and Excluded Middle holding at every event identifier, and an L3-incoherent specification yields nothing that obtains (logic_necessity). Neither half deletes Logic: the valuation half is true of every content in Det whether or not it obtains, and the incoherent-specification half follows from domain typing alone, not from denotation-respect (Advisor cross-check X.valuation_trivial and X.logic_from_typing, ai-bridge inbox/thinx-muse/2026-12-26-thinx-003-trt-par-task4-crosscheck.lean). When coherence is actually removed from both contents and inputs, the BR-A0 biconditional survives and a contradictory content obtains (Advisor cross-check Y.logic_deleted). Tier 1 forces the covering specification to stand at the L3-coherent stage by the domain typing; tier 2 adds that the content obtained is the content the specification denotes. What does not follow: that L3-coherence is definable or undefinable from representability (section 4), or that the admissibility assessment (TO-6) has any particular content.
- Information, necessity carried by the typing. Representability is unbounded and entails neither admissibility nor actuality; and under BR-A0 every obtaining content has a finite specification yielding it, so actuality without informational content is excluded by the adopted set (information_necessity). The coverage part is one direction of BR-A0, and the specification appears because it is A0 input type; nothing is deleted. When the specification is actually replaced by a contentless token, the same content still obtains and the BR-A0 biconditional survives (Advisor cross-check Y.info_deleted). What does not follow: that representability alone forces anything to obtain. It does not; the empty-efficacy expansion is the standing witness.

Pairwise insufficiency, addressed directly: Logic and Information without Action do not derive actuality inside TRT's own rules, and nothing here claims otherwise. Task 3 showed Logic, Information, and primitive Obtains jointly consistent without Action. Insufficiency of each pair is explanatory (no account of why this totality obtains, or of why efficacy routes as it does), not logical. No necessity conclusion in this note is drawn from pairwise insufficiency; every necessity statement above is conditional on BR-A0 and the adopted typing, per Advisor finding 2.

Conservative definitional reductions, tested: Obtains is not defined as a conjunction of the primitives or as range membership; it stays an independent predicate, and BR-A0 is the stated bridge. A0 is not definable from the extension of Obtains in the model, witnessed by two interpretations agreeing on Obtains and range and differing in domain and graph (witness_pair, section 4). Whether A0 is definable from Logic and Information jointly, in a specified language, is the AX-4 question and remains open (section 4).

## 3. Non-vacuity model of the encoded amended premises

Construction. The Task 3 base structure (Det, Spec, denotation, L3coh, Phys stand-in, primitive Obtains with singleton extension {chiStar}, chiStar the everywhere-true content interpreted independently of Obtains and A0) expanded by the efficacy interpretation A01, defined only on specification s1 = [(0,true)] and yielding chiStar. Status label: construction, machine-checked.

Axiom status in the model:

- AX-1: satisfied; every obtaining content is a total classical valuation (logic_necessity, second conjunct).
- AX-2: satisfied; representability unbounded, entailing neither admissibility nor actuality (information_necessity).
- AX-3 refined with BR-A0: satisfied by A01 (bra0_A01), with domain typing (dom_actualizable_A01) and denotation-respect (denotes_respect_A01) verified separately so the ledger stays visible.
- AX-4: not shown in the model and not proved as written; see section 4 for exactly what the finite core carries.
- AX-5: stage distinctness satisfied, and the actualizable-to-actual step is now carried by the explicit operator A01 (ax5_distinct_amended). The operator is shown only at that last boundary; the two earlier boundaries have predicates only, so a reading that demands an operator at every boundary is not shown to hold in this model. Whether to adopt the stronger existential reading in foundations text remains a Task 5 question.

Non-vacuity: chiStar obtains under an independent interpretation, an actualizable specification denotes it, and A01 yields it (nonvacuity). The conditional theorem of section 2 is therefore not vacuous over this model, and joint realizability of the encoded amended premises is exhibited, not left open. Status label: construction fact.

Scope limits, stated plainly: BR-A0 was adopted as necessary across admissible interpretations, but the Lean BRA0 is the plain biconditional in one interpretation; the modal strength is not encoded, and no result here speaks to it. This is joint realizability of the encoded finite core. Consistency of the full amended axiom set against the typed ontology contract and the negative tests is the G1 recheck, a separate work package; Task 4 does not close G1, and the amended set remains adopted-but-recheck-pending until that work package dispositions.

## 4. AX-4 in the full signature: what is and is not shown

With Action restored to the signature, the AX-4 clauses are statable again: no co-primitive definable from the other two. This build does not prove them. Status label: open obligation, carried to the G1 recheck.

What the finite core carries: the semantic witness pair A01, A02 agreeing on Obtains and, under BR-A0, on range, differing in domain and graph (witness_pair). Efficacy is therefore not determined by the extension of Obtains; A0's surplus content under BR-A0 is exactly specification-to-content routing. That is a witness against one reduction (Action to Obtains-extension). Advisor verification 2026-12-26 recorded that the pair proves more for the encoded theory: by Padoa method, A01 and A02 share the whole base (Det, Spec, denotation, coherence, Phys) and Obtains, both satisfy every encoded premise including domain typing and denotation-respect, and they differ, so A0 is not definable in that theory from the shared vocabulary (Advisor cross-check Y.padoa). This build proves domain typing and denotation-respect for A01 only, so the A02 half must be added before that result is claimed here. Within the single model A01 is definable from records and denotation (Advisor cross-check Y.A01_definable), so the G1 recheck must say which sense AX-4 intends; the Logic and Information clauses of AX-4 stay open.

What remains owed, per the Task 3 verification limit: a specified language for definability claims and a separate argument. With denotation fixed, L3coh is explicitly definable by existence of an extending content, so any Logic-irreducibility claim must be stated relative to a language that does not already contain the denotation relation, or it fails trivially. The G1 recheck work package owns this.

## 5. Predecessor-free realization exhibit

Obligation (finding 4): exhibit one predecessor-free A0 realization; it may share the non-vacuity model. Discharged by the section 3 model. Status label: construction, machine-checked as predecessor_free.

The exhibit: s1 is actualizable and denotes chiStar; A01(s1) = chiStar; chiStar obtains; A01 is defined nowhere else. The signature of the construction contains no transition relation, no step operator, and no time order, and the derivation of Obtains(chiStar) passes through no antecedent actual state: the application takes specification content standing at the actualizable stage and yields a determinate content, full stop. That is predecessor-freedom in the clause 3 sense, exhibited rather than merely stated.

What the exhibit does not show, recorded exactly: where an antecedent actual state exists and actualization proceeds relative to it, clause 3 asserts the induced state-to-successor map is the derivative step-by-step projection of A0, and that this projection is what TRT-M0 and the Theorem Obligation 1 (TO-1) contract formalize as the step operator. Showing that projection claim is owed under Task 5, together with the name-collision reconciliation (A0 already denotes the step operator in TRT-M0 and the TO-1 contract). Nothing in this exhibit discharges either.

## 6. Spec-coverage and the cardinality limit

Coverage in the model: every obtaining content is denoted by an actualizable specification yielding it (spec_coverage_model, tier 2 instantiated). The model meets the tier 1 adoption commitment, and the unadopted strong form as well, trivially, since its obtaining totality is a singleton with one yielding specification in each model.

The constraint on intended interpretations, carried from Task 3 verification: Spec is countable, so any A0 has at most countable range, and BR-A0 therefore bounds Act to at most countable in every admissible interpretation. An intended interpretation with an uncountable obtaining totality cannot satisfy BR-A0 with this signature; either the totality is at most countable, or the specification sort must be enlarged, or BR-A0 must be weakened. Adoption took this on with eyes open; it is recorded here as a standing constraint, not discovered later as a surprise. The at-most-countable generalization of the Task 3 witnesses, with a chosen covering specification per obtaining content, remains prose, not machine-checked. Status label: recorded constraint plus prose extension.

## 7. What does not follow

- BR-A0 does not follow from the other primitives (Task 3 independence core; bra0_not_derivable). Joint necessity is conditional, and TRT2-C01 is not proved.
- Uniqueness of efficacy does not follow: witness_pair gives two routings with identical Obtains and range.
- No explanation of why chiStar, or any particular totality, obtains. The model exhibits consistency and coverage, not selection.
- AX-4 as written does not follow and is not proved (section 4).
- Gate G1 does not reclose on this build (section 3 scope limit).
- The step-projection claim and the A0 name collision are not settled (section 5).
- Denotation-respect is not part of the adopted text until registered (section 1); tier 1 results stand without it, tier 2 results need it. It is independent of the adopted premises and sufficient, not necessary, for strong coverage; candidate DR-A0 awaits JD adoption.
- Generality limit (Advisor finding 6): Obtains is fixed in Lean as equals chiStar, so both tiers are proved for that one totality. The argument is general and was checked by the Advisor for an arbitrary Obtains predicate (cross-check X.tier_param); the general form is to be used at G1.
- Continuous integration (CI) limit (Advisor finding 7): the repository checks do not compile ParTask4.lean, which sits outside the TRT2 library they build; the same holds for ParTask3.lean. Green checks are not evidence for either file. Both are to be added to the build at G1.
- No empirical claim of any kind. The Phys stand-in carries the TO-6 debt unchanged.

## 8. Pass criteria disposition

- Joint necessity and pairwise insufficiency targets with independently interpreted predicates and explicit bridges: section 2, two-tier conditional theorem with premise ledger in section 1. Met as conditional proof.
- Obtains not defined as the conjunction, theorem not assumed in the proof: Obtains primitive throughout; BR-A0 carried as premise and labelled as such. Met.
- Deletion of each primitive tested: section 2, machine-checked in finite form. Met for Action; for Logic and Information, necessity is carried by the typing premises.
- Conservative definitional reductions tested: Obtains-reduction refused by construction; Action-to-Obtains-extension reduction witnessed against; full AX-4 definability recorded open with language requirement. Met as far as the finite core carries; remainder is a clearly unresolved obligation.
- Conditional proofs, independence models, or unresolved obligations with premise ledger: conditional proof (section 2), independence model cited and restated (bra0_not_derivable), obligations in sections 4, 5, 7. Met.
- No universal impossibility claim absent proof: none made. Met.
- Bridge discipline (finding 2): BR-A0 pre-registered, adopted as kept axiom, never counted as derivation. Met.
- Non-vacuity check: section 3, exhibited. Met.
- Predecessor-free realization (finding 4): section 5. Met in the clause 3 sense; step projection owed to Task 5.
- Machine-checking at pinned revision: Lean 4.28.0, ParTask4.lean, audit in 04-models/trt2/formalization/lean/ParTask4-build.log. Met for the finite core; prose scope in sections 4, 6, 7.

Open items this build does not close: AX-4 nondefinability with specified language (G1 recheck); denotation-respect registration as candidate DR-A0 (JD decision; Advisor recommends named companion premise); A02 half of the Padoa witness (section 4); general Obtains form and CI build inclusion for ParTask4.lean and ParTask3.lean (G1); step-projection proof and A0 name collision (Task 5); AX-5 existential reading in foundations text (Task 5); Det commitment reading (Task 5); spec-coverage and cardinality constraint in the intended interpretation; TO-6 admissibility content.

Human-Curated, AI-Enabled (HCAE)
