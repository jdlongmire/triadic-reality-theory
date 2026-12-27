# WP-TRT-CORE-0002 adversarial recovery test, first stage

Status: first execution stage, 2026-12-27. Definitions and criteria
are fixed in execution-plan.md and govern this note. Finite core:
Core0002.lean, Lean 4.28.0, core only, exit 0, five theorems,
axioms within {propext, Quot.sound}, no sorryAx (lean-build.log).
Attribution: Human-Curated, AI-Enabled (HCAE).

## The strongest elimination, three variants

The reductionist is given everything in definition 1 of the plan.
Three constructions, each at full strength:

**Variant D, dynamical laws complete.** State space plus a complete
law function law : State -> State. Transition is defined as the
graph of the law: trans a b iff b = law a. Obtaining is defined as
reachability under iteration from the initial state, or, in the
strongest form, as the range of the law over represented states.
Claim: nothing efficacious remains; transition and obtaining are
set-theoretic constructions over dyadic data.

**Variant B, block universe.** The totality of states with internal
order is given whole. Transition is the order relation restricted
to law-admissible pairs. Obtaining is membership in the block.
Claim: no becoming, no efficacy; the block simply is.

**Variant H, Humean supervenience.** The pattern of obtaining
events is basic; transition facts supervene on the pattern; laws
are summaries. Claim: no primitive efficacy, only pattern.

## Run against the countermodels and typed distinctions

**Against CPIT Lemma 1 (L + I, no A).** The minus-A model has
complete admissible differentiated specification and empty
transition. Variant D refuses it as incomplete: add the law. That
refusal is legitimate under the fixed definitions, and this test
grants it. The question moves to whether law plus state space
determines obtaining. Finite core theorem 2
(law_not_determine_obtains) exhibits the answer at finite strength:
with the law function fixed and complete, two law-respecting
obtaining predicates (every obtaining content is a law output)
differ on the same dyad. The law constrains obtaining; it does not
determine it. To close the gap the reductionist must add a premise
selecting which law outputs obtain, or define obtaining as all law
outputs. The first is loss form (a), smuggled obtaining, unless the
selecting premise is itself dyadic, which is what must be shown.
The second is theorem 4 below.

**Elimination by definition (theorem 4).** Defining Obtains as the
range of the law makes tier 1 coverage trivial and makes
represented-but-not-obtaining impossible by construction. Under
definition 3 of the plan this is not a derivation: the target
predicate has been redefined so the commitment cannot fail. The
loss is form (b), lost distinction, exhibited concretely: theorem 5
(distinction_preserved_with_primitive) shows the distinction is
statable and satisfiable with obtaining primitive (a represented,
admissible law output that does not obtain, obtaining nonempty and
law-respecting), so the collapse in variant D's strong form
destroys a real distinction, not a verbal one. Variant D therefore
faces a fork: obtaining primitive or selected by an extra premise
(loss (a) unless the premise is shown dyadic), or obtaining defined
as law range (loss (b)).

**Variant B, block universe.** Membership in the block is obtaining
under another name. The block either is the totality of obtaining
states, in which case obtaining is presupposed in the given (loss
(a): the block's being the actual block, rather than a represented
candidate block, is the obtaining fact), or the block is one
represented totality among candidates, in which case which block
obtains is undetermined by dyadic data, by the same exhibit as
theorem 2 with totalities in place of contents. The typed stage
distinction (representable, admissible, actualizable, actual)
collapses to two stages in variant B, admissible and actual, which
is loss (b) unless the collapse is shown to cost no commitment.
PAR Task 4 predecessor-freedom and the AX-5 operator question are
the commitments at stake; stage 2 audits them at full strength.

**Variant H, Humean supervenience.** Theorem 3
(humean_pattern_encodes_trans): transition is recoverable from a
pattern relation exactly when the pattern is that relation.
Supervenience on the pattern of obtaining events therefore encodes
obtaining rather than deriving it. If the pattern is instead a
pattern of represented regularities with no obtaining in it, theorem
1 (trans_not_determined) applies: the same dyadic datum admits
empty and nonempty transition expansions. Variant H either
presupposes obtaining (loss (a)) or underdetermines transition.

**Countermodel in the other direction, stated plainly.** If TRT's
commitments are weakened so that obtaining just is law-range
membership and the represented/obtaining distinction is dropped,
variant D succeeds completely and Action is eliminable. The test
does not hide this: elimination succeeds relative to the weakened
commitment set. The live question is whether the distinction is a
commitment TRT is entitled to, which is a hard-core question for JD
ruling at disposition, not something this test settles by
definition. Recording this is what keeps the test unrigged.

## The stipulated or derived transition question

The CPIT results note leaves open: does a stipulated or derived
transition relation count as Action, or as a redescription of it?
Answer from the fixed definitions: a transition relation defined as
the graph of a law function is a redescription of dyadic data and
does not count as Action; TRT gains nothing by relabelling it. What
counts as Action, on the definitions fixed here, is whatever
carries obtaining: the selection of which represented, admissible,
law-consistent contents obtain. If that selection is derived from
dyadic data with no loss exhibited, Action is eliminated and the
disposition must say so. If every derivation exhibits loss (a),
(b), or (c), the selection is the efficacy primitive under its
rigorous description, and irreducibility is claimed at exactly that
strength.

## Loss audit summary, first stage

- Variant D: loss (a) or loss (b), fork exhibited, theorems 2, 4, 5.
- Variant B: loss (a) or underdetermination, plus typed-stage
  collapse as candidate loss (b), audit owed at stage 2.
- Variant H: loss (a) by encoding, theorem 3, or underdetermination,
  theorem 1.
- No variant at first stage recovers obtaining from dyadic data
  with no exhibited loss. This is a first-stage result, not the
  disposition: stage 2 must audit each variant at full prose
  strength, including stochastic laws, law-as-constraint without a
  function, and initial-condition selection, and stage 3 must
  red-team the exhibits before any outcome is recorded.

## Limits

Finite exhibits show underdetermination and collapse in the encoded
structures; they do not prove metaphysical independence, matching
the CPIT note's own limit. BR-A0 is not used inside the test, since
it excludes the rival by axiom. No empirical claim. ONT-002 and
ONT-004 unchanged.

Human-Curated, AI-Enabled (HCAE)
