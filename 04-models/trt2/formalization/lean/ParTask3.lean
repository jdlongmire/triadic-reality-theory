/-
  WP-TRT2-PAR Task 3: static-actualist countermodel, finite core.
  Base theory: TRT minus AX-3 (the Action axiom). Two variants (brute and
  necessitarian), the bridge-removal independence core for BR-A0, and the
  semantic-witness pair for A0 interpretations.
  Lean 4.28.0 core only (no Mathlib, no imports), no declared axioms,
  no unfinished proofs. Companion note: par-task3-model.md.
  Human-Curated, AI-Enabled (HCAE).
-/

namespace PARTask3

/-! ## 1. Sorts and stage vocabulary (base theory, no A0)

  Det: determinate contents, total classical valuations over event ids,
  individuated by content, defined without reference to Obtains or A0
  (Task 2 candidate definition, clarified typing).
  Spec: specifications as finite record lists (content supplied by
  I-infinity). A specification denotes a content it is extended by;
  denotation is the extension relation recorded in the companion note
  as the clause 2 denotation account.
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

/-- Actualizable stage of AX-5: L3-admissible and physically admissible. -/
def Actualizable (s : Spec) : Prop := L3coh s ∧ Phys s

/-! ## 2. Brute static actualism: primitive Obtains, no efficacy

  The obtaining totality is given, not produced. `chiStar` is the single
  obtaining content of the finite core; the construction generalizes to
  any fixed nonempty subcollection of Det (see companion note).
-/

def chiStar : Det := fun _ => true

/-- Primitive Obtains. Not defined from A0, transition, or time;
    there is no A0 in this signature. -/
def Obtains (x : Det) : Prop := x = chiStar

/-- A determinate content that does not obtain. -/
def yContent : Det := fun n => decide (n ≠ 2)

/-- Non-vacuity: at least one independently interpreted instance obtains,
    and an actualizable specification denotes it. -/
theorem nonvacuity : Obtains chiStar ∧ Actualizable [(0, true)] ∧
    denotes [(0, true)] chiStar := by
  refine ⟨rfl, ⟨⟨chiStar, ?_⟩, ?_⟩, ?_⟩ <;> simp [denotes, Phys, chiStar]

/-- AX-1 in the model: no obtaining content violates Non-Contradiction
    or Excluded Middle at any event id. -/
theorem ax1 : ∀ x, Obtains x → ∀ n,
    (x n = true ∨ x n = false) ∧ ¬ (x n = true ∧ x n = false) := by
  intro x hx n
  subst hx
  simp [chiStar]

/-- AX-2, unboundedness: specifications embed the naturals, so the
    representable domain is unbounded. -/
theorem ax2_unbounded : Function.Injective (fun n : Nat => [(n, true)] : Nat → Spec) := by
  intro a b h
  simp only [List.cons.injEq, Prod.mk.injEq, and_true] at h
  exact h

/-- AX-2, representability entails neither admissibility nor actuality:
    the glut specification is representable but not L3-coherent, and an
    actualizable specification denotes a content that does not obtain. -/
theorem ax2_no_entailment :
    ¬ L3coh [(0, true), (0, false)] ∧
    Actualizable [(2, false)] ∧ denotes [(2, false)] yContent ∧
    ¬ Obtains yContent := by
  refine ⟨?_, ⟨⟨yContent, ?_⟩, ?_⟩, ?_, ?_⟩
  · rintro ⟨x, hx⟩
    have h1 : x 0 = true := hx (0, true) (by simp)
    have h2 : x 0 = false := hx (0, false) (by simp)
    rw [h1] at h2
    exact Bool.noConfusion h2
  · simp [denotes, yContent]
  · simp [Phys]
  · simp [denotes, yContent]
  · intro h
    have : yContent 2 = chiStar 2 := by rw [h]
    simp [yContent, chiStar] at this

/-- AX-5 distinctness: the four stages are strictly separated.
    Representable but not admissible: the glut specification.
    Admissible but not actualizable: `[(1, false)]`.
    Actualizable but not actual: `[(2, false)]` denoting `yContent`.
    Actual: `chiStar`. (The operator clause of AX-5 is assessed in the
    companion note; it is not a finite-core fact.) -/
theorem ax5_distinct :
    ¬ L3coh [(0, true), (0, false)] ∧
    (L3coh [(1, false)] ∧ ¬ Phys [(1, false)]) ∧
    (Actualizable [(2, false)] ∧ ¬ Obtains yContent) ∧
    Obtains chiStar := by
  refine ⟨ax2_no_entailment.1, ⟨⟨fun _ => false, ?_⟩, ?_⟩,
    ⟨ax2_no_entailment.2.1, ax2_no_entailment.2.2.2⟩, rfl⟩
  · simp [denotes]
  · simp [Phys]

/-- AX-4, Logic/Information fragment witness: on the same representable
    domain with the same denotation relation, the L3 filter can vary
    (classical coherence versus a glut-tolerant filter), so coherence
    is not determined by representability alone. The clauses of AX-4
    mentioning Action are unstatable in this signature; see the note. -/
theorem ax4_li_fragment :
    ∃ (F : Spec → Prop), (∀ s, F s) ∧ ¬ L3coh [(0, true), (0, false)] :=
  ⟨fun _ => True, fun _ => trivial, ax2_no_entailment.1⟩

/-! ## 3. A0 expansions and the bridge-removal independence core

  A0 interpretations are partial maps from actualizable specifications
  to determinate contents, added to the same base structure. Range
  membership is existential over specifications, per the Task 2 ledger.
-/

abbrev A0Interp := Spec → Option Det

def InRange (A : A0Interp) (x : Det) : Prop := ∃ s, A s = some x

/-- BR-A0 as registered: for every determinate content x, Obtains(x)
    if and only if x is in the range of A0. -/
def BRA0 (A : A0Interp) : Prop := ∀ x, Obtains x ↔ InRange A x

/-- Two actualizable specifications denoting the obtaining content. -/
def s1 : Spec := [(0, true)]
def s2 : Spec := [(0, true), (2, true)]

theorem s1_actualizable : Actualizable s1 ∧ denotes s1 chiStar := by
  refine ⟨⟨⟨chiStar, ?_⟩, ?_⟩, ?_⟩ <;> simp [s1, denotes, Phys, chiStar]

theorem s2_actualizable : Actualizable s2 ∧ denotes s2 chiStar := by
  refine ⟨⟨⟨chiStar, ?_⟩, ?_⟩, ?_⟩ <;> simp [s2, denotes, Phys, chiStar]

/-- Semantic witness, first interpretation: defined on `s1` only. -/
def A01 : A0Interp := fun s => if s = s1 then some chiStar else none

/-- Semantic witness, second interpretation: defined on `s2` only.
    Same Obtains, same range, different domain and graph. -/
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

/-- The witness pair genuinely differs on efficacy while agreeing on
    what obtains and, under BR-A0, on the range. -/
theorem witness_pair : A01 ≠ A02 ∧ BRA0 A01 ∧ BRA0 A02 ∧
    (∀ x, InRange A01 x ↔ InRange A02 x) := by
  refine ⟨?_, bra0_A01, bra0_A02, fun x => ⟨fun h => (bra0_A02 x).mp ((bra0_A01 x).mpr h),
    fun h => (bra0_A01 x).mp ((bra0_A02 x).mpr h)⟩⟩
  intro h
  have : A01 s1 = A02 s1 := by rw [h]
  simp [A01, A02, s1, s2] at this

/-- The empty-efficacy expansion: no specification yields anything.
    Obtains is unchanged and nonempty; BR-A0 fails. This is the
    bridge-removal core: the base structure admits expansions on both
    sides of BR-A0, so BR-A0 is not derivable from the base facts. -/
def A0empty : A0Interp := fun _ => none

theorem bra0_fails_empty : ¬ BRA0 A0empty ∧ Obtains chiStar := by
  refine ⟨?_, rfl⟩
  intro h
  obtain ⟨s, hs⟩ := (h chiStar).mp rfl
  simp [A0empty] at hs

/-- Without BR-A0, range can also exceed Act: this interpretation
    yields a non-obtaining content, so the right-to-left direction
    of BR-A0 carries content under the clarified typing. -/
def A0wide : A0Interp :=
  fun s => if s = [(2, false)] then some yContent
           else if s = s1 then some chiStar else none

theorem bra0_fails_wide : ¬ BRA0 A0wide ∧ InRange A0wide yContent ∧
    ¬ Obtains yContent := by
  refine ⟨?_, ⟨[(2, false)], by simp [A0wide]⟩, ax2_no_entailment.2.2.2⟩
  intro h
  exact ax2_no_entailment.2.2.2 ((h yContent).mpr ⟨[(2, false)], by simp [A0wide]⟩)

/-! ## 4. Necessitarian variant: S5 frame, constant Obtains

  Modal logic: S5, universal accessibility over the world sort.
  Necessity is grounded in the constancy of the obtaining totality
  across worlds, with no efficacy anywhere in the structure.
-/

abbrev World := Bool

def ObtainsW (_w : World) (x : Det) : Prop := Obtains x

/-- Necessity under universal accessibility. -/
def Box (φ : World → Prop) : Prop := ∀ w, φ w

theorem necessitarian : Box (fun w => ObtainsW w chiStar) ∧
    Box (fun w => ¬ ObtainsW w yContent) ∧
    (∀ w w' x, ObtainsW w x ↔ ObtainsW w' x) := by
  refine ⟨fun _ => rfl, fun _ => ax2_no_entailment.2.2.2, fun _ _ _ => Iff.rfl⟩

/-- S5 principles for this frame: T, 4, and 5 hold for every
    proposition over worlds, by universality of accessibility. -/
theorem s5_principles (φ : World → Prop) :
    (Box φ → ∀ w, φ w) ∧
    (Box φ → Box (fun _ => Box φ)) ∧
    ((∃ w, φ w) → Box (fun _ => ∃ w, φ w)) := by
  exact ⟨fun h w => h w, fun h _ => h, fun h _ => h⟩

end PARTask3

/-! ## 5. Axiom audit -/

#print axioms PARTask3.nonvacuity
#print axioms PARTask3.ax1
#print axioms PARTask3.ax2_unbounded
#print axioms PARTask3.ax2_no_entailment
#print axioms PARTask3.ax5_distinct
#print axioms PARTask3.ax4_li_fragment
#print axioms PARTask3.witness_pair
#print axioms PARTask3.bra0_fails_empty
#print axioms PARTask3.bra0_fails_wide
#print axioms PARTask3.necessitarian
#print axioms PARTask3.s5_principles
