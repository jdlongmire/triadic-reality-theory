# WP-TRT-CORE-0002 adversarial recovery test, first stage

Status: first execution stage, 2026-12-27, revised 2026-12-27 under
Advisor RETURN FOR REVISION R1 to R8 (ai-bridge
inbox/thinx-muse/2026-12-27-thinx-003-trt-core-0002-stage1-verdict.md,
with Lean cross-check beside it). Definitions and criteria are
fixed in execution-plan.md, including definition 0 (Action and its
three targets T, E, O) and the parity rule, and govern this note.
Finite core: Core0002.lean, Lean 4.28.0, core only, exit 0, five
theorems, axioms within {propext, Quot.sound}, no sorryAx
(Core0002-build.log). Attribution: Human-Curated, AI-Enabled
(HCAE).

Stage 1 result, stated up front: stage 1 has not established a loss
for any variant. The constructions below are first constructions,
not yet the strongest forms the literature offers; stochastic laws
and law-as-constraint forms are owed at stage 2.

## The elimination constructions, three variants

Each rival is allowed dyadic data plus one stated actuality posit,
counted as a cost and not as a disqualification (plan definitions
1 and 2). Sources are named in plan definition 5.

**Variant D, dynamical laws complete.** State space plus a complete
law function law : State -> State, plus one initial state as posit.
Transition is defined as the graph of the law: trans a b iff
b = law a. Obtaining is defined as reachability under iteration
from the initial state (the orbit form), or as the range of the
law over represented states (the range form). Both forms are
tested below.

**Variant B, block universe.** The totality of states with internal
order is given whole; the actual block is the posit. Transition is
the order relation restricted to law-admissible pairs. Obtaining
is membership in the block. Actuality may be indexical, so no
block needs selecting (Lewis, "Anselm and Actuality", Nous 4, 175,
1970); the hard core is neutral on temporal becoming, so absence
of becoming is not a loss by itself.

**Variant H, Humean supervenience.** A mosaic of occurrences is
the posit (Loewer, "Two accounts of laws and time", Philosophical
Studies 160, 115, 2012). Transition is defined from the mosaic,
for example as immediate succession in its ordering; laws are
best-system summaries. Supervenience requires only that transition
be a function of the mosaic, not that the mosaic be the transition
relation.

## Run against the countermodels and typed distinctions

**Target T under variant D: recovered, relative to the
Co-Primitive Irreducibility Theorem (CPIT) criterion.** The CPIT
minus-A model has complete admissible differentiated specification
and empty transition. Variant D refuses it as incomplete: add the
law. That refusal is legitimate under the fixed definitions, and
this test grants it. Defining trans as the graph of a law on that
model makes every state meet CPIT's DetAct criterion for
determinate actuality (Advisor cross-check,
X.variantD_meets_CPIT). Stated plainly: on the repository's one
formal criterion for the Action role, variant D recovers T under
a complete deterministic law. The first version of this note did
not say so; that omission engaged package failure condition 3 and
is corrected here.

**Target O under variant D: settled by the posit, at stated cost.**
Theorem 2 (law_not_determine_obtains) shows the law alone does not
settle obtaining: two nonempty, law-respecting, law-closed
obtaining predicates differ on the same dyad. That is exactly what
the initial-state posit is for. Theorem 4
(orbit_obtaining_keeps_distinction) runs the reachability form:
obtaining defined as the orbit of the posit is nonempty,
law-respecting, law-closed, has a genuine change of state, and
keeps a represented, admissible law output that does not obtain.
The represented/obtaining distinction is met by a defined
predicate, with no primitive Obtains. The range form can also keep
the distinction: theorem 3 (range_definition_keeps_distinction)
exhibits this for a constant law. It holds generally when
representation is injective and some state with admissible content
lies outside the law's range; collapse in the first version came
from choosing a bijective law. The fork claimed in
the first version (smuggled obtaining or lost distinction) is
withdrawn: it has a formal counterexample in the orbit form.

**What remains open for variant D, argued on its merits.** Does
the initial-state posit carry efficacy (target E), and does
primitive Action do better? The best available objection is that
a law graph also covers states that never obtain, so it does not
itself distinguish represented from obtaining transitions. The
reply to meet is that restricting the graph to the orbit does
distinguish them. Under the parity rule, a selection gap counts
against the rival only if primitive Action supplies the selection:
Primitive Action Refinement (PAR) Task 4, section 7, records that
the amended theory gives no explanation of why any particular
totality obtains, and the hard core's own definability note uses
an initial condition. Stage 2 must either exhibit an efficacy
loss that survives parity or record that none was found.

**Variant B, block universe.** With the actual block as the stated
posit, membership in the block is the obtaining definition, and
indexical actuality answers "which block obtains" without a
selector. The first version's typed-stage collapse claim is
withdrawn: PAR Task 3 (ax5_distinct) keeps all four stages
separate in a static model with no Action, and no argument has
been given why a block differs from that model in this respect.
Whether the block posit carries efficacy, and whether typed
stages survive at full strength, are stage 2 audit questions; no
loss is exhibited at this stage. The first version's
underdetermination claim by analogy with theorem 2 was prose, not
formalized, and is withdrawn as an exhibit.

**Variant H, Humean supervenience.** The first version's theorem 3
proved only extensionality (two relations agreeing everywhere are
equal), which is not a test of supervenience, and its fallback to
theorem 1 failed because the encoded dyad has no pattern field.
Both claims are withdrawn, and the theorem is removed from the
Lean file. Stated correctly: transition defined from the mosaic
(for example immediate succession computed from an ordering) can
be a different relation from the mosaic ordering itself
(X.recovery_without_identity in the Advisor cross-check, a
three-element example), so recovery without identity is
available in form. Whether the mosaic posit
carries efficacy, and whether best-system laws recover everything
target T and target E require, are stage 2 questions. No loss is
exhibited at this stage.

**Theorem 1, scope.** trans_not_determined shows only that
unconstrained trans is a free expansion of the dyadic datum. It
does not bear on a rival that defines trans, and no variant above
is charged with it.

Recorded plainly. Given a complete deterministic law and one
initial state as a posit, variant D defines both a transition
relation and an obtaining predicate. In the finite model these
keep the represented/obtaining distinction, so success does not
require dropping it. What is open is whether the posit carries
efficacy, and whether primitive Action explains anything the posit
does not. If neither is shown, elimination succeeds and the
disposition must say so.

## The stipulated or derived transition question

The CPIT results note leaves open: does a stipulated or derived
transition relation count as Action, or as a redescription of it?
Answered separately for T and E, per definition 0. For T: a
transition relation defined as the graph of a law function
recovers the transition target relative to CPIT's DetAct
criterion; whether it counts as Action depends on which of the
three targets Action is, which is JD's hard-core question at
disposition, not settled here by relabelling in either direction.
For E: nothing in the constructions so far either exhibits
efficacy in the posit or shows efficacy can be dropped without
loss; that is the stage 2 question, under the parity rule. For O:
obtaining selection is settled by each rival's stated posit at
stated cost, and a gap at O is not by itself a gap at T or E.

## Loss audit summary, first stage

- Variant D: T recovered relative to CPIT's criterion; O settled
  by the initial-state posit; E open. No loss exhibited.
- Variant B: T defined as the block's order restricted to
  law-admissible pairs, not yet checked against a criterion; O
  settled by the block posit; E open. No loss exhibited.
- Variant H: T defined from the mosaic, not yet checked against
  a criterion; O settled by the mosaic posit; E open. No loss
  exhibited.
- Stage 1 has not established a loss for any variant. This is a
  first-stage result, not the disposition: stage 2 must audit
  each variant in its strongest literature form, including
  stochastic laws, law-as-constraint without a function, and
  initial-condition selection under parity, and stage 3 must
  red-team the result before any outcome is recorded.

## Limits

Finite exhibits show determinacy, underdetermination, and
distinction-keeping in the encoded structures; they do not prove
metaphysical independence or reducibility, matching the CPIT
note's own limit. Repository checks do not compile Core0002.lean;
green checks are not evidence for it, the same limit recorded for
ParTask3.lean and ParTask4.lean. BR-A0 is not used inside the
test, since it excludes the rival by axiom; definition 0 keeps
Obtains distinct from Action so its content does not enter
unnamed. No empirical claim. ONT-002 and ONT-004 unchanged
(proof_status verified, epistemic_status argued).

Human-Curated, AI-Enabled (HCAE)
