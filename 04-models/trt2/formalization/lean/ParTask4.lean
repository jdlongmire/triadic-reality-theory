/-
  WP-TRT2-PAR Task 4: joint necessity conditional on BR-A0, non-vacuity
  model of the encoded amended premises, predecessor-free exhibit.
  AX-4 is not shown in the model. Joint necessity is conditional on
  BR-A0 and the adopted typing.
  BR-A0 adopted as a kept axiom by JD, 2026-12-26 (adoption record
  00-governance/bra0-adoption-record.md). TRT2-C01 stands split into a
  conditional theorem plus the kept axiom; this file machine-checks the
  finite core of the conditional theorem and of the non-vacuity model.
  Lean 4.28.0 core only (no Mathlib, no imports), no declared axioms,
  no unfinished proofs. Companion note:
  04-models/trt2/work-packages/WP-TRT2-PAR-task4-joint-necessity.md.
  Build log and axiom audit:
  04-models/trt2/formalization/lean/ParTask4-build.log (three theorems
  depend on no axioms: joint_necessity_tier1, joint_necessity_tier2,
  no_efficacy_no_actuality).
  Human-Curated, AI-Enabled (HCAE).
-/

namespace PARTask4

/-! ## 1. Sorts and stage vocabulary

  Restated from the Task 3 finite core so this file is self-contained.
  Det: determinate contents, total classical valuations over event ids,
  individuated by content, defined without reference to Obtains or A0
  (Task 2 candidate definition, clarified typing).
  Spec: specifications as finite record lists (content supplied by
  I-infinity). Denotation is the extension relation recorded in the
  Task 3 note as the clause 2 denotation account.
-/

abbrev Det := Nat → Bool
abbrev Rec := Nat × Bool
abbrev Spec := List Rec

/-- Denotation: content `x` extends every record in specification `s`. -/
def denotes (s : Spec) (x : Det) : Prop := ∀ r ∈ s, x r.1 = r.2

/-- L3-coherence of a specification: some determinate content extends it.
    This is the Cons condition of the TO-1 contract, restated. -/
def L3coh (s : Spec) : Prop := ∃ x, denotes s x

/-- Stand-in physical admissibility constraint (the TO-6 debt is named,
    not discharged, by this predicate): event 1 cannot be specified false. -/
def Phys (s : Spec) : Prop := ∀ r ∈ s, r.1 = 1 → r.2 = true

/-- Actualizable stage of AX-5: L3-admissible and physically admissible.
    This is the declared domain sort of the adopted A0 signature. -/
def Actualizable (s : Spec) : Prop := L3coh s ∧ Phys s

/-! ## 2. The non-vacuity model: base structure plus adopted efficacy

  Same base structure as the Task 3 brute variant (primitive Obtains,
  singleton obtaining totality), now expanded by an A0 interpretation
  satisfying BR-A0. The obtaining content `chiStar` is interpreted
  independently of Obtains and of A0.
-/

def chiStar : Det := fun _ => true

/-- Primitive Obtains. Independent predicate; not defined from A0. -/
def Obtains (x : Det) : Prop := x = chiStar

/-- A determinate content that does not obtain. -/
def yContent : Det := fun n => decide (n ≠ 2)

/-- A0 interpretations: partial maps from specifications to contents. -/
abbrev A0Interp := Spec → Option Det

/-- Range membership, existential over specifications (Task 2 ledger
    carry-forward). The adopted typing further requires the witnessing
    specification to be actualizable; that requirement is carried as
    the explicit hypothesis `DomActualizable` below rather than folded
    into the definition, so the premise ledger stays visible. -/
def InRange (A : A0Interp) (x : Det) : Prop := ∃ s, A s = some x

/-- BR-A0 as adopted: for every determinate content x, Obtains(x)
    if and only if x is in the range of A0, necessarily across
    admissible interpretations. Kept axiom, JD decision 2026-12-26.
    Encoding limit: this is the plain biconditional in one
    interpretation; the modal strength is not encoded. -/
def BRA0 (A : A0Interp) : Prop := ∀ x, Obtains x ↔ InRange A x

/-- Domain typing from the adopted signature (clause 4): A0 is defined
    only on actualizable specifications. -/
def DomActualizable (A : A0Interp) : Prop :=
  ∀ s x, A s = some x → Actualizable s

/-- Denotation-respect: whatever A0 yields from a specification is
    denoted by that specification. This is NOT stated in the adopted
    candidate text; it is recorded here as an explicit additional
    premise, and the joint-necessity theorem is stated in two tiers
    so that what needs it is exact. -/
def DenotesRespect (A : A0Interp) : Prop :=
  ∀ s x, A s = some x → denotes s x

/-- Two actualizable specifications denoting the obtaining content. -/
def s1 : Spec := [(0, true)]
def s2 : Spec := [(0, true), (2, true)]

theorem s1_actualizable : Actualizable s1 ∧ denotes s1 chiStar := by
  refine ⟨⟨⟨chiStar, ?_⟩, ?_⟩, ?_⟩ <;> simp [s1, denotes, Phys, chiStar]

theorem s2_actualizable : Actualizable s2 ∧ denotes s2 chiStar := by
  refine ⟨⟨⟨chiStar, ?_⟩, ?_⟩, ?_⟩ <;> simp [s2, denotes, Phys, chiStar]

/-- The model's efficacy: defined on `s1` only, yielding `chiStar`.
    No antecedent actual state figures in the application; see the
    predecessor-free exhibit in section 5. -/
def A01 : A0Interp := fun s => if s = s1 then some chiStar else none

/-- Second interpretation for the semantic witness: defined on `s2`
    only. Same Obtains, same range, different domain and graph. -/
def A02 : A0Interp := fun s => if s = s2 then some chiStar else none

theorem bra0_A01 : BRA0 A01 := by
  intro x
  constructor
  · intro hx
    refine ⟨s1, ?_⟩; simp only [A01, ↓reduceIte, Option.some.injEq]; exact hx.symm
  · rintro ⟨s, hs⟩
    by_cases h : s = s1
    · simp [A01, h] at hs
      exact hs.symm
    · simp [A01, h] at hs

theorem bra0_A02 : BRA0 A02 := by
  intro x
  constructor
  · intro hx
    refine ⟨s2, ?_⟩; simp only [A02, ↓reduceIte, Option.some.injEq]; exact hx.symm
  · rintro ⟨s, hs⟩
    by_cases h : s = s2
    · simp [A02, h] at hs
      exact hs.symm
    · simp [A02, h] at hs

theorem dom_actualizable_A01 : DomActualizable A01 := by
  intro s x hs
  by_cases h : s = s1
  · subst h; exact s1_actualizable.1
  · simp [A01, h] at hs

theorem denotes_respect_A01 : DenotesRespect A01 := by
  intro s x hs
  by_cases h : s = s1
  · subst h
    simp only [A01, ↓reduceIte, Option.some.injEq] at hs
    subst hs; exact s1_actualizable.2
  · simp [A01, h] at hs

/-! ## 3. The conditional joint-necessity theorem

  Tier 1 uses BR-A0 and the domain typing only. Tier 2 adds
  denotation-respect, an unadopted premise (candidate DR-A0). Only
  the Action test deletes its primitive; the Logic and Information
  theorems keep the primitive in place and restate what the types
  impose, so their necessity is carried by the typing premises
  (Det, Spec, actualizable domain), per Advisor verification
  2026-12-26. Nothing here derives BR-A0; Task 3 established that
  it is not derivable from the base theory as encoded.
-/

/-- Tier 1: given BR-A0 and the adopted domain typing, every obtaining
    content is yielded by an actualizable specification, and everything
    so yielded obtains. -/
theorem joint_necessity_tier1 (A : A0Interp) (hB : BRA0 A)
    (hD : DomActualizable A) :
    (∀ x, Obtains x → ∃ s, Actualizable s ∧ A s = some x) ∧
    (∀ s x, A s = some x → Obtains x) := by
  constructor
  · intro x hx
    obtain ⟨s, hs⟩ := (hB x).mp hx
    exact ⟨s, hD s x hs, hs⟩
  · intro s x hs
    exact (hB x).mpr ⟨s, hs⟩

/-- Tier 2: with denotation-respect added, the covering specification
    also denotes the obtaining content. Spec-coverage in this strong
    form is an additional commitment beyond the adoption record,
    which names the tier 1 commitment; tier 2 stays conditional on
    the unadopted denotation-respect premise. -/
theorem joint_necessity_tier2 (A : A0Interp) (hB : BRA0 A)
    (hD : DomActualizable A) (hR : DenotesRespect A) :
    ∀ x, Obtains x → ∃ s, Actualizable s ∧ denotes s x ∧ A s = some x := by
  intro x hx
  obtain ⟨s, hs⟩ := (hB x).mp hx
  exact ⟨s, hD s x hs, hR s x hs, hs⟩

/-- Action deletion test, contrapositive form: if efficacy yields
    nothing, nothing obtains. This is the necessity claim itself,
    conditional on BR-A0 by construction; it is not a derivation of
    BR-A0 from the other primitives. -/
theorem no_efficacy_no_actuality (A : A0Interp) (hB : BRA0 A)
    (hEmpty : ∀ x, ¬ InRange A x) : ∀ x, ¬ Obtains x :=
  fun x hx => hEmpty x ((hB x).mp hx)

/-- Logic necessity, finite form, not a deletion test: an
    L3-incoherent specification denotes no content, so under
    denotation-respect it can yield nothing that obtains (domain
    typing alone also gives this); and every obtaining content is a
    total classical valuation (Identity, Non-Contradiction, Excluded
    Middle at every event id), as is every content in Det. Necessity
    is carried by the typing premises. -/
theorem logic_necessity (A : A0Interp) (hR : DenotesRespect A) :
    (∀ x, A [(0, true), (0, false)] ≠ some x) ∧
    (∀ x, Obtains x → ∀ n,
      (x n = true ∨ x n = false) ∧ ¬ (x n = true ∧ x n = false)) := by
  constructor
  · intro x hx
    have hd := hR _ x hx
    have h1 : x 0 = true := hd (0, true) (by simp)
    have h2 : x 0 = false := hd (0, false) (by simp)
    rw [h1] at h2
    exact Bool.noConfusion h2
  · intro x hx n
    subst hx
    simp [chiStar]

/-- Information necessity, finite form, not a deletion test:
    representability is unbounded (specifications embed the naturals)
    yet entails neither admissibility nor actuality; and under BR-A0
    every obtaining content has a finite specification yielding it,
    so actuality without informational content is excluded by the
    axiom set as adopted, not by representability alone. The coverage
    conjunct is one direction of BR-A0; necessity is carried by the
    typing premises. -/
theorem information_necessity (A : A0Interp) (hB : BRA0 A) :
    Function.Injective (fun n : Nat => [(n, true)] : Nat → Spec) ∧
    ¬ L3coh [(0, true), (0, false)] ∧
    (∀ x, Obtains x → ∃ s : Spec, A s = some x) := by
  refine ⟨?_, ?_, fun x hx => (hB x).mp hx⟩
  · intro a b h
    simp only [List.cons.injEq, Prod.mk.injEq, and_true] at h
    exact h
  · rintro ⟨x, hx⟩
    have h1 : x 0 = true := hx (0, true) (by simp)
    have h2 : x 0 = false := hx (0, false) (by simp)
    rw [h1] at h2
    exact Bool.noConfusion h2

/-! ## 4. Non-vacuity of the encoded amended premises

  The model of section 2 satisfies the encoded amended premises
  (AX-4 not shown) with an
  independently interpreted instance obtaining, so the conditional
  theorem is not vacuous over this model and joint realizability of
  the encoded premises is exhibited. AX-4 as written (no co-primitive
  definable from the other two) is not proved here; the witness pair
  and the Logic/Information fragment below are what the finite core
  carries, and the definability claim needs a specified language and
  a separate argument (gate G1 recheck work package).
-/

theorem nonvacuity : Obtains chiStar ∧ BRA0 A01 ∧
    DomActualizable A01 ∧ DenotesRespect A01 ∧
    Actualizable s1 ∧ denotes s1 chiStar ∧ A01 s1 = some chiStar := by
  exact ⟨rfl, bra0_A01, dom_actualizable_A01, denotes_respect_A01,
    s1_actualizable.1, s1_actualizable.2, by simp [A01]⟩

/-- AX-5 distinctness in the amended model: the four stages remain
    strictly separated, and the actualizable-to-actual step is now
    carried by the explicit operator A01. The operator is shown only
    at that last boundary; earlier boundaries have predicates only,
    so a reading demanding an operator at every boundary is not
    shown to hold. -/
theorem ax5_distinct_amended :
    ¬ L3coh [(0, true), (0, false)] ∧
    (L3coh [(1, false)] ∧ ¬ Phys [(1, false)]) ∧
    (Actualizable [(2, false)] ∧ ¬ Obtains yContent) ∧
    Obtains chiStar ∧ A01 s1 = some chiStar := by
  refine ⟨(information_necessity A01 bra0_A01).2.1,
    ⟨⟨fun _ => false, ?_⟩, ?_⟩, ⟨?_, ?_⟩, rfl, by simp [A01]⟩
  · simp [denotes]
  · simp [Phys]
  · exact ⟨⟨yContent, by simp [denotes, yContent]⟩, by simp [Phys]⟩
  · intro h
    have : yContent 2 = chiStar 2 := by rw [h]
    simp [yContent, chiStar] at this

/-- Semantic witness in the amended signature: two admissible
    interpretations agree on Obtains and, under BR-A0, on range, and
    differ in domain and graph. Efficacy is therefore not determined
    by the extension of Obtains; A0's surplus content under BR-A0 is
    exactly specification-to-content routing. By Padoa method the
    pair would show A0 not definable in the encoded theory from the
    shared vocabulary once domain typing and denotation-respect are
    also proved for A02 (Advisor finding 5, 2026-12-26); as it stands
    this is a witness, not a proof of the AX-4 nondefinability
    clauses. -/
theorem witness_pair : A01 ≠ A02 ∧ BRA0 A01 ∧ BRA0 A02 ∧
    (∀ x, InRange A01 x ↔ InRange A02 x) := by
  refine ⟨?_, bra0_A01, bra0_A02, fun x => ⟨fun h => (bra0_A02 x).mp ((bra0_A01 x).mpr h),
    fun h => (bra0_A01 x).mp ((bra0_A02 x).mpr h)⟩⟩
  intro h
  have : A01 s1 = A02 s1 := by rw [h]
  simp [A01, A02, s1, s2] at this

/-- Spec-coverage in the model, strong form: every obtaining content
    is denoted by an actualizable specification yielding it. The
    cardinality limit on coverage in intended interpretations
    (countable Spec, at most countable range) is recorded in the
    companion note; it is not a finite-core fact. -/
theorem spec_coverage_model :
    ∀ x, Obtains x → ∃ s, Actualizable s ∧ denotes s x ∧ A01 s = some x :=
  joint_necessity_tier2 A01 bra0_A01 dom_actualizable_A01 denotes_respect_A01

/-! ## 5. Predecessor-free realization exhibit

  Clause 3 of the adopted candidate: A0 applied to a specification
  requires no antecedent actual state. The exhibit is the application
  A01 s1 = some chiStar in a signature containing no transition
  relation, no step operator, and no time order: the obtaining
  content is yielded from specification content standing at the
  actualizable stage, and nothing in the derivation of Obtains
  chiStar passes through a prior actual state. The derivative
  step-projection claim (that the TRT-M0 and TO-1 step operator is
  A0's projection where an antecedent state exists) remains owed
  under Task 5 and is not shown here.
-/

theorem predecessor_free : Actualizable s1 ∧ denotes s1 chiStar ∧
    A01 s1 = some chiStar ∧ Obtains chiStar ∧
    (∀ s, s ≠ s1 → A01 s = none) := by
  refine ⟨s1_actualizable.1, s1_actualizable.2, by simp [A01], rfl, ?_⟩
  intro s hs
  simp [A01, hs]

/-! ## 6. What does not follow, finite forms

  BR-A0 is not derivable from the base facts: the same base structure
  admits the empty-efficacy expansion violating BR-A0 with Obtains
  nonempty (Task 3 independence core, restated). Uniqueness of
  efficacy does not follow either (witness_pair). Pairwise
  insufficiency remains explanatory, not logical.
-/

def A0empty : A0Interp := fun _ => none

theorem bra0_not_derivable : ¬ BRA0 A0empty ∧ Obtains chiStar ∧
    BRA0 A01 := by
  refine ⟨?_, rfl, bra0_A01⟩
  intro h
  obtain ⟨s, hs⟩ := (h chiStar).mp rfl
  simp [A0empty] at hs

end PARTask4

/-! ## 7. Axiom audit -/

#print axioms PARTask4.joint_necessity_tier1
#print axioms PARTask4.joint_necessity_tier2
#print axioms PARTask4.no_efficacy_no_actuality
#print axioms PARTask4.logic_necessity
#print axioms PARTask4.information_necessity
#print axioms PARTask4.nonvacuity
#print axioms PARTask4.ax5_distinct_amended
#print axioms PARTask4.witness_pair
#print axioms PARTask4.spec_coverage_model
#print axioms PARTask4.predecessor_free
#print axioms PARTask4.bra0_not_derivable
