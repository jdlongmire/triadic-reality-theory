# PAR Task 3 summary: bridge-removal outcome and the adoption decision

Primitive Action Refinement (PAR) Task 3 is built: static-actualist countermodel, brute and necessitarian (S5, universal accessibility) variants, against the named base theory Triadic Reality Theory (TRT) minus AX-3. Full construction in par-task3-model.md; finite core machine-checked in ParTask3.lean (Lean 4.28.0, exit 0, no sorryAx, axioms within propext and Quot.sound; log in lean-build.log).

## Bridge-removal outcome, plainly

With bridge principle BR-A0 in force, joint necessity of Action for actuality holds by premise. With BR-A0 removed, it does not survive: both static-actualist variants satisfy AX-1, AX-2, the reduced AX-4, and AX-5 stage distinctness with Obtains nonempty and no A0 anywhere in the signature, and one base structure admits A0 expansions on both sides of BR-A0. Necessity therefore rests on BR-A0 alone, equivalently on adopting AX-3 in its refined A0 form. The pre-declared registry outcome is triggered: TRT2-C01 splits into a conditional theorem (joint necessity conditional on BR-A0) plus a kept axiom, not "C01 proved."

Two qualifications the construction surfaced:

- AX-5's operator clause is the one place static actualism strains. On the reading that the clause governs only maps the theory posits, the model satisfies AX-5; on the reading that every stage transition needs an explicit operator, static actualism fails AX-5 and supplying the operator reintroduces an A0-shaped primitive. The build does not choose the reading.
- BR-A0 carries a spec-coverage premise: every obtaining content must be yielded from some actualizable specification. Adoption takes that commitment on as well.

The semantic witness is discharged by extension: two A0 interpretations agreeing on Obtains and, under BR-A0, on range, differing in domain and graph. A0 is therefore not a relabelled Obtains, but its surplus content under BR-A0 is exactly the specification-to-content routing; which contents obtain is fixed by Obtains alone.

What static actualism does not do is explain why this totality obtains. That explanatory gap stands exactly as the adversarial record left it; the model shows consistency without Action, not explanatory sufficiency without Action.

## Options for the adoption decision, stated neutrally

1. Adopt the A0 amendment with BR-A0 as a kept axiom. Registry: TRT2-C01 splits as pre-declared; AX-3 is amended to the refined efficacy form, reopening gate G1 per the work package; Task 4 proceeds against the registered candidate, all necessity results conditional on BR-A0. Cost: necessity is axiomatic, not derived, and spec-coverage is assumed.
2. Adopt the A0 definition without BR-A0. A0 enters as primitive efficacy with the semantic-witness distinction, but "no A0, no actuality" is not asserted; joint necessity remains an open theorem obligation and static actualism remains a live countermodel to it. Cost: the sharpened thesis ("no action, no anything") is not carried by the theory.
3. Defer adoption pending the AX-5 operator-clause reading and the Det commitment reading (Task 5 foundations reconciliation). The candidate stays registered; Task 4 waits or proceeds conditionally. Cost: the necessity question stays open through another work package.
4. Decline the amendment and retain AX-3 as primitive transition. The PAR package closes as a negative result: static actualism is consistent with the reduced base, and the refinement's necessity claim is recorded as resting on an unadopted bridge. Cost: the predecessor-freedom and non-temporality motivations for refinement go unaddressed in the axioms.

No recommendation is made here; the construction's purpose is to make whichever decision JD takes an informed one. Advisor verification by thinx-003 is the next gate before any of these options is executed.

Human-Curated, AI-Enabled (HCAE)
