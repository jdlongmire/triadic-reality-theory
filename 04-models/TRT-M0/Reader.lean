/- WP-G2-1/2. Alternating contact reader. Human-Curated, AI-Enabled (HCAE). -/
import TRT2.Syntax

namespace Contact
open TO1v02

abbrev Reading := Bool × Bool
abbrev Panel := Bool → Bool
abbrev State := Panel × Bool
abbrev History := List Reading
abbrev Val := Bool → Bool → Bool
inductive Atom where
  | atLevel : Bool → Bool → Atom

def encode (r : Reading) := Atom.atLevel r.1 r.2
def sat (m : Val) : Atom → Prop
  | .atLevel a b => m a b = true

-- Classical, exactly one true level at each address.
def classicalVal (m : Val) : Prop :=
  ∀ a, (∃ b, m a b = true) ∧ ∀ b c, m a b = true → m a c = true → b = c

def prepared (q : State) (m : Val) : Prop := ∀ a, m a (q.1 a) = true
def nextState (q : State) : State := (q.1, !q.2)
def output (q : State) : Reading := (q.2, q.1 q.2)
def raw (h : History) (q : State) (e : Reading) (k : History) (p : State) : Prop :=
  e.1 = q.2 ∧ k = h ++ [e] ∧ p = nextState q

def fragment : SynSchema where
  H := History
  Q := State
  E := Reading
  Rec := Reading
  Syntax := Atom
  Model := Val
  L3 := classicalVal
  records := id
  recOf := id
  enc := encode
  SatS := sat
  Interp := prepared
  Step := raw

def S := fragment.toSchema
def witness (v : Panel) : Val := fun a b => decide (b = v a)

theorem faithful (v : Panel) : classicalVal (witness v) := by
  intro a
  refine ⟨⟨v a, by simp [witness]⟩, ?_⟩
  intro b c hb hc
  simp [witness] at hb hc
  exact hb.trans hc.symm

theorem keep : S.C1 := by
  intro (h : History) (q : State) (e : Reading) (k : History) (p : State) hs (r : Reading) hr
  change raw h q e k p at hs
  obtain ⟨_, rfl, _⟩ := hs
  change r ∈ (h : History) ++ [(e : Reading)]
  change r ∈ h at hr
  exact List.mem_append_left _ hr

theorem record : S.C2 := by
  intro (h : History) (q : State) (e : Reading) (k : History) (p : State) hs
  change raw h q e k p at hs
  obtain ⟨_, rfl, _⟩ := hs
  change (e : Reading) ∈ (h : History) ++ [e]
  simp

theorem exhaust : S.C3 := by
  intro (h : History) (q : State) (e : Reading) (k : History) (p : State) hs (r : Reading) hr
  change raw h q e k p at hs
  obtain ⟨_, rfl, _⟩ := hs
  change r ∈ (h : History) ++ [(e : Reading)] at hr
  change r ∈ h ∨ r = e
  simpa only [List.mem_append, List.mem_singleton] using hr

-- Any admitted, routed reading coincides with the prepared output.
theorem determines (h k : History) (q p : State) (e : Reading)
    (ha : S.Adm h q e) (hs : S.Step h q e k p) : e = output q ∧ p = nextState q := by
  obtain ⟨m, good, matchQ, _, he⟩ := ha
  obtain ⟨addr, _, upd⟩ := hs
  change e.1 = q.2 at addr
  have eq : e.2 = q.1 e.1 := (good e.1).2 _ _ he (matchQ e.1)
  exact ⟨Prod.ext addr (eq.trans (congrArg q.1 addr)), upd⟩

def fits (v : Panel) (h : History) : Prop := ∀ r ∈ h, r.2 = v r.1

theorem progress (h : History) (q : State) (ok : fits q.1 h) :
    S.Adm h q (output q) ∧ S.Step h q (output q) (h ++ [output q]) (nextState q) ∧
    fits q.1 (h ++ [output q]) := by
  refine ⟨⟨witness q.1, faithful _, ?_, ?_, ?_⟩, ⟨rfl, rfl, rfl⟩, ?_⟩
  · intro a
    change witness q.1 a (q.1 a) = true
    simp [witness]
  · intro r hr
    change witness q.1 r.1 r.2 = true
    simp [witness, ok r hr]
  · change witness q.1 q.2 (q.1 q.2) = true
    simp [witness]
  · intro r hr
    rcases List.mem_append.mp hr with a | b
    · exact ok r a
    · obtain rfl := List.mem_singleton.mp b
      rfl

def left : State := (fun a => a, false)
def right := nextState left
def low : Reading := (false, false)
def high : Reading := (true, true)
def fault : Reading := (false, true)
def both : History := [low, high]
def clash : History := [low, high, fault]
def glut : Val := fun _ _ => true

theorem reachable :
    S.Cons [] ∧ S.Adm [] left low ∧ S.Step [] left low [low] right ∧
    S.Adm [low] right high ∧ S.Step [low] right high both left := by
  have h := progress [] left (by intro r hr; cases hr)
  have k := progress [low] right h.2.2
  exact ⟨⟨witness left.1, faithful _, by intro r hr; cases hr⟩, h.1, h.2.1, k.1, k.2.1⟩

theorem joint : S.Cons both := by
  exact step_lemma S exhaust [low] right high both left reachable.2.2.2.1 reachable.2.2.2.2

theorem conflict : ¬ S.Cons clash := by
  rintro ⟨m, good, hm⟩
  have a : m false false = true := hm low (List.Mem.head _)
  have b : m false true = true := hm fault (List.Mem.tail _ (List.Mem.tail _ (List.Mem.head _)))
  exact (by decide : false ≠ true) ((good false).2 false true a b)

theorem badRead : S.Step [] left fault [fault] right ∧ S.Cons [fault] ∧ ¬ S.Adm [] left fault := by
  have hs : S.Step [] left fault [fault] right := ⟨rfl, rfl, rfl⟩
  refine ⟨hs, ⟨witness (fun _ => true), faithful _, ?_⟩, ?_⟩
  · intro r hr
    change r ∈ [fault] at hr
    obtain rfl := List.mem_singleton.mp hr
    rfl
  · intro ha
    have eq := (determines [] [fault] left right fault ha hs).1
    exact (by decide : true ≠ false) (congrArg Prod.snd eq)

theorem conforms : S.Conforms := by
  refine ⟨keep, record, exhaust, ⟨clash, conflict⟩,
    ⟨both, left, fault, clash, right, joint, ⟨rfl, rfl, rfl⟩, conflict⟩,
    ⟨[], left, low, [low], right, reachable.1, reachable.2.1, reachable.2.2.1⟩,
    ⟨[], left, fault, [fault], right, badRead⟩, ⟨glut, ?_⟩,
    ⟨clash, ⟨glut, ?_⟩, conflict⟩⟩
  · intro good
    exact (by decide : false ≠ true) ((good false).2 false true rfl rfl)
  · intro r _
    rfl

theorem consistent : S.TO1 := syn_to1 fragment exhaust

theorem retained :
    ∀ (n : Nat) (h : Nat → S.H) (q : Nat → S.Q) (e : Nat → S.E),
      (∀ k, k < n → S.Step (h k) (q k) (e k) (h (k+1)) (q (k+1))) →
      ∀ r, r ∈ S.records (h n) ↔
        (r ∈ S.records (h 0) ∨ ∃ k, k < n ∧ r = S.recOf (e k)) :=
  closure S keep record exhaust

theorem selectorMatters :
    (output left).2 ≠ (output right).2 ∧
    ¬ S.Step [low] right low [low,low] left ∧
    S.Adm [low] right low := by
  refine ⟨(by decide : false ≠ true), fun hs => (by decide : false ≠ true) hs.1, ?_⟩
  obtain ⟨m, g, i, h, _⟩ := reachable.2.2.2.1
  exact ⟨m, g, i, h, h low (List.Mem.head _)⟩

theorem collision :
    S.Cons both ∧ ¬ S.Cons clash ∧ high.2 = fault.2 ∧ encode high ≠ encode fault := by
  refine ⟨joint, conflict, rfl, ?_⟩
  intro eq
  cases eq

theorem noConstant (v : Panel) (diff : v false ≠ v true) (b : Bool) :
    ¬ ((output (v,false)).2 = b ∧ (output (nextState (v,false))).2 = b) := by
  rintro ⟨x,y⟩
  exact diff (x.trans y.symm)

theorem noStuck (q : State) : (output q).1 ≠ (output (nextState q)).1 := by
  change q.2 ≠ (!q.2)
  cases q.2 <;> decide

end Contact
