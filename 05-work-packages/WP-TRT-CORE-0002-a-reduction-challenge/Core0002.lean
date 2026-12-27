/-
WP-TRT-CORE-0002 finite core: dyadic rival elimination test.
Companion note: adversarial-recovery-test.md in this directory.
Lean 4.28.0, core only, no imports.

Encoding. A dyadic structure carries Logic-plus-Information data only:
a state type, a representation map rep into contents, an admissibility
gate adm (the lawlike constraint), and optionally a law function
law : State -> State (the strongest reductionist addition: complete
dynamical law). Transition (trans) and obtaining (Obtains) are NOT
dyadic data; they are expansions whose determinacy by the dyadic data
is the question under test.

Theorems:
1. trans_not_determined: one dyadic datum admits expansions with
   empty and with nonempty transition. DyadStruct data alone do not
   determine transition.
2. law_not_determine_obtains: with a complete law function fixed,
   obtaining still varies across expansions that respect the law
   (obtaining contents are law outputs). Law plus state space do
   not determine what obtains.
3. humean_pattern_encodes_trans: a Humean pattern determines
   transition exactly when the pattern is the transition relation
   itself; supervenience on pattern is encoding, not derivation.
4. elimination_by_definition: defining Obtains as the range of the
   law makes the coverage biconditional trivial, and makes
   represented-but-not-obtaining impossible by construction. This is
   the subject-change exhibit: elimination succeeds only by
   redefining obtaining as law output.
5. distinction_preserved_with_primitive: with Obtains primitive, a
   represented law output need not obtain; the distinction the
   definition in (4) destroys is statable and satisfiable.
-/

structure DyadStruct where
  State : Type
  Content : Type
  rep : State -> Content
  adm : Content -> Prop
  law : State -> State

/-- The fixed dyadic datum used in the exhibits: two states, contents
    identified with states, everything admissible, law swaps states. -/
def dyad : DyadStruct where
  State := Bool
  Content := Bool
  rep := id
  adm := fun _ => True
  law := Bool.not

/-- 1. Transition is not determined by dyadic data: the same datum
    admits an expansion with no transition and one with transition. -/
theorem trans_not_determined :
    ∃ t1 t2 : dyad.State -> dyad.State -> Prop,
      (∀ a b, ¬ t1 a b) ∧ (∃ a b, t2 a b) := by
  refine ⟨fun _ _ => False, fun a b => b = dyad.law a, ?_, ?_⟩
  · intro a b h; exact h
  · exact ⟨false, true, rfl⟩

/-- Law-respecting obtaining: every obtaining content is a law output
    of some represented state. This is the strongest constraint the
    dyad can impose on obtaining without a further premise. -/
def LawRespecting (d : DyadStruct) (Obtains : d.Content -> Prop) : Prop :=
  ∀ x, Obtains x -> ∃ s, d.rep (d.law s) = x

/-- 2. A complete law does not determine obtaining: two law-respecting
    obtaining predicates on the same dyad differ. -/
theorem law_not_determine_obtains :
    ∃ o1 o2 : dyad.Content -> Prop,
      LawRespecting dyad o1 ∧ LawRespecting dyad o2 ∧
      (∃ x, o1 x ∧ ¬ o2 x) := by
  refine ⟨fun _ => True, fun x => x = true, ?_, ?_, ?_⟩
  · intro x _
    cases x with
    | false => exact ⟨true, rfl⟩
    | true => exact ⟨false, rfl⟩
  · intro x hx
    exact ⟨false, by simp [dyad, hx]⟩
  · exact ⟨false, trivial, by simp⟩

/-- 3. Humean pattern: transition is recoverable from a pattern
    relation exactly when the pattern already is that relation. -/
theorem humean_pattern_encodes_trans
    (trans pattern : dyad.State -> dyad.State -> Prop) :
    (∀ a b, trans a b ↔ pattern a b) ↔ trans = pattern := by
  constructor
  · intro h
    funext a b
    exact propext (h a b)
  · intro h a b
    rw [h]

/-- 4. Elimination by definition: if Obtains is defined as law range,
    coverage holds trivially and no represented law output can fail
    to obtain. The represented/obtaining distinction is destroyed
    by the definition, not derived away. -/
theorem elimination_by_definition :
    (∀ x, (∃ s, dyad.rep (dyad.law s) = x) ↔
          (∃ s, dyad.rep (dyad.law s) = x)) ∧
    ¬ ∃ x, (∃ s, dyad.rep (dyad.law s) = x) ∧
           ¬ (∃ s, dyad.rep (dyad.law s) = x) := by
  constructor
  · intro x; exact Iff.rfl
  · rintro ⟨x, h1, h2⟩; exact h2 h1

/-- 5. With obtaining primitive, the distinction is satisfiable: a
    law output is represented and admissible yet does not obtain,
    while obtaining is nonempty and law-respecting. -/
theorem distinction_preserved_with_primitive :
    ∃ Obtains : dyad.Content -> Prop,
      LawRespecting dyad Obtains ∧
      (∃ x, Obtains x) ∧
      ∃ x, (∃ s, dyad.rep (dyad.law s) = x) ∧ dyad.adm x ∧ ¬ Obtains x := by
  refine ⟨fun x => x = true, ?_, ?_, ?_⟩
  · intro x hx
    exact ⟨false, by simp [dyad, hx]⟩
  · exact ⟨true, rfl⟩
  · exact ⟨false, ⟨true, rfl⟩, trivial, by simp⟩

#print axioms trans_not_determined
#print axioms law_not_determine_obtains
#print axioms humean_pattern_encodes_trans
#print axioms elimination_by_definition
#print axioms distinction_preserved_with_primitive
