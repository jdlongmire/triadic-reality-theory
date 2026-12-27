/-
WP-TRT-CORE-0002 finite core: dyadic rival elimination test.
Companion note: adversarial-recovery-test.md in this directory.
Lean 4.28.0, core only, no imports. Build log: Core0002-build.log.

Revised 2026-12-27 under Advisor RETURN FOR REVISION R6
(ai-bridge inbox/thinx-muse/2026-12-27-thinx-003-trt-core-0002-stage1-verdict.md).
Repaired exhibits follow the Advisor cross-check filed beside that
verdict. The two over-read theorems of the first version (Humean
pattern identity, elimination by definition) are removed; what they
actually showed is recorded in the companion note.

Encoding. A dyadic structure carries Logic-plus-Information data only:
a state type, a representation map rep into contents, an admissibility
gate adm (the lawlike constraint), and a law function
law : State -> State (a complete dynamical law). Transition (trans)
and obtaining (Obtains) are expansions or definitions over this data;
which targets they recover is reported per definition 0 of
execution-plan.md (T transition, E efficacy, O obtaining selection).

Theorems:
1. trans_not_determined: trans is a free expansion of the dyadic
   datum. This does not bear on a rival that defines trans.
2. law_not_determine_obtains: with a complete law fixed, two
   nonempty, law-respecting, law-closed obtaining predicates still
   differ. The law alone does not settle O; an actuality posit is
   the rival's stated cost for settling it.
3. range_definition_keeps_distinction: the range form can keep the
   represented/obtaining distinction; this exhibits it for a
   constant law. It holds generally when representation is
   injective and some state with admissible content lies outside
   the law's range.
4. orbit_obtaining_keeps_distinction: variant D's reachability form
   (obtaining as the orbit of one initial-state posit) is nonempty,
   law-respecting, law-closed, has a genuine change of state, and
   keeps a represented, admissible law output that does not obtain.
   A defined predicate meets the distinction; no primitive Obtains
   is used.
5. distinction_preserved_with_primitive: the same distinction is
   also satisfiable with Obtains primitive and law-closed.
-/

structure DyadStruct where
  State : Type
  Content : Type
  rep : State -> Content
  adm : Content -> Prop
  law : State -> State

/-- The two-state dyad of the first version, kept for theorem 1. -/
def dyad : DyadStruct where
  State := Bool
  Content := Bool
  rep := id
  adm := fun _ => True
  law := Bool.not

/-- 1. Transition is a free expansion: the same dyadic datum admits
    an expansion with no transition and one with transition. This
    shows only that unconstrained trans is undetermined; it does
    not bear on a rival that defines trans, for example as the
    graph of the law. -/
theorem trans_not_determined :
    ∃ t1 t2 : dyad.State -> dyad.State -> Prop,
      (∀ a b, ¬ t1 a b) ∧ (∃ a b, t2 a b) := by
  refine ⟨fun _ _ => False, fun a b => b = dyad.law a, ?_, ?_⟩
  · intro a b h; exact h
  · exact ⟨false, true, rfl⟩

/-- Law-respecting obtaining: every obtaining content is a law output
    of some represented state. Closure under the law is a further
    constraint, stated separately as LawClosed. -/
def LawRespecting (d : DyadStruct) (Obtains : d.Content -> Prop) : Prop :=
  ∀ x, Obtains x -> ∃ s, d.rep (d.law s) = x

/-- Law-closed obtaining: successors of obtaining states obtain.
    What a complete dynamical law adds beyond LawRespecting. -/
def LawClosed (d : DyadStruct) (O : d.State -> Prop) : Prop :=
  ∀ s, O s -> O (d.law s)

/-- Law on three states: 0 and 1 exchange, 2 is fixed. -/
def law3 (s : Fin 3) : Fin 3 := if s = 0 then 1 else if s = 1 then 0 else 2

def d3 : DyadStruct where
  State := Fin 3
  Content := Fin 3
  rep := id
  adm := fun _ => True
  law := law3

theorem law3_onto : ∀ x : Fin 3, ∃ s, law3 s = x := by decide

/-- 2. A complete law does not by itself settle obtaining: two
    nonempty, law-respecting, law-closed obtaining predicates on
    the same dyad differ. Settling O costs the rival its one stated
    actuality posit; this theorem does not show the posit carries
    efficacy. -/
theorem law_not_determine_obtains :
    ∃ o1 o2 : Fin 3 → Prop,
      LawRespecting d3 o1 ∧ LawRespecting d3 o2 ∧
      LawClosed d3 o1 ∧ LawClosed d3 o2 ∧
      (∃ x, o1 x) ∧ (∃ x, o2 x) ∧ ∃ x, o1 x ∧ ¬ o2 x := by
  refine ⟨fun _ => True, fun s => s = 2, fun x _ => law3_onto x,
    fun x _ => law3_onto x, fun _ _ => trivial, ?_,
    ⟨0, trivial⟩, ⟨2, rfl⟩, 0, trivial, by decide⟩
  intro s h; subst h; rfl

/-- Dyad with constant law, not onto. -/
def constDyad : DyadStruct where
  State := Bool
  Content := Bool
  rep := id
  adm := fun _ => True
  law := fun _ => true

/-- 3. The range form can keep the represented/obtaining
    distinction: exhibited here for a constant law, where a
    represented, admissible content lies outside the range. It
    holds generally when representation is injective and some
    state with admissible content lies outside the law's range. -/
theorem range_definition_keeps_distinction :
    (∃ x, ∃ s, constDyad.rep (constDyad.law s) = x) ∧
    ∃ s, constDyad.adm (constDyad.rep s) ∧
      ¬ ∃ t, constDyad.rep (constDyad.law t) = constDyad.rep s :=
  ⟨⟨true, false, rfl⟩, false, trivial, fun ⟨_, h⟩ => Bool.noConfusion h⟩

/-- Obtaining as the orbit of an initial state: variant D's
    reachability form, with the initial state as its one posit. -/
inductive Orbit (d : DyadStruct) (i : d.State) : d.State → Prop
  | init : Orbit d i i
  | step {s} : Orbit d i s → Orbit d i (d.law s)

theorem orbit_closed (d : DyadStruct) (i : d.State) :
    LawClosed d (Orbit d i) :=
  fun _ h => .step h

/-- The orbit is contained in every law-closed predicate holding at
    the initial state. -/
theorem orbit_least (d : DyadStruct) (i : d.State) (P : d.State → Prop)
    (h0 : P i) (hc : LawClosed d P) : ∀ s, Orbit d i s → P s := by
  intro s h
  induction h with
  | init => exact h0
  | step _ ih => exact hc _ ih

theorem orbit0 (s : Fin 3) (h : Orbit d3 (0 : Fin 3) s) :
    s = 0 ∨ s = 1 :=
  orbit_least d3 (0 : Fin 3) (fun s : Fin 3 => s = 0 ∨ s = 1) (.inl rfl)
    (fun s h => by rcases h with h | h <;> subst h <;> decide) s h

/-- 4. Variant D reachability form: obtaining defined as the orbit
    of the initial-state posit is law-respecting, law-closed,
    nonempty, has a genuine change of state, and keeps a
    represented, admissible law output that does not obtain. The
    represented/obtaining distinction is met by a defined
    predicate, with no primitive Obtains. -/
theorem orbit_obtaining_keeps_distinction :
    LawRespecting d3 (Orbit d3 (0 : Fin 3)) ∧
    LawClosed d3 (Orbit d3 (0 : Fin 3)) ∧
    (∃ x, Orbit d3 (0 : Fin 3) x) ∧ law3 0 ≠ 0 ∧
    ∃ x : Fin 3, (∃ s : Fin 3, d3.rep (d3.law s) = x) ∧ d3.adm x ∧
      ¬ Orbit d3 (0 : Fin 3) x := by
  refine ⟨fun x _ => law3_onto x, orbit_closed _ _, ⟨_, .init⟩,
    by decide, 2, ⟨(2 : Fin 3), rfl⟩, trivial, ?_⟩
  intro h; rcases orbit0 _ h with h | h <;> revert h <;> decide

/-- 5. With obtaining primitive and law-closed, the distinction is
    also satisfiable: obtaining is nonempty and law-respecting,
    while a represented, admissible law output does not obtain. -/
theorem distinction_preserved_with_primitive :
    ∃ Obtains : Fin 3 → Prop,
      LawRespecting d3 Obtains ∧ LawClosed d3 Obtains ∧
      (∃ x, Obtains x) ∧
      ∃ x : Fin 3, (∃ s : Fin 3, d3.rep (d3.law s) = x) ∧ d3.adm x ∧
        ¬ Obtains x := by
  refine ⟨fun s => s = 2, fun x _ => law3_onto x, ?_, ⟨2, rfl⟩,
    0, ⟨(1 : Fin 3), rfl⟩, trivial, by decide⟩
  intro s h; subst h; rfl

#print axioms trans_not_determined
#print axioms law_not_determine_obtains
#print axioms range_definition_keeps_distinction
#print axioms orbit_obtaining_keeps_distinction
#print axioms distinction_preserved_with_primitive
