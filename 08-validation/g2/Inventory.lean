/- WP-G2-3. Read the compiled environment. Human-Curated, AI-Enabled (HCAE). -/
import Lean
import TRT2

open Lean

-- Additional independent statement pins. Audit.lean in the captured project
-- checks the contract definitions and the remaining pins listed by the driver.
open TO1v02 in
example : ∀ S : Schema, S.C3 →
    ∀ h q e h' q', S.Adm h q e → S.Step h q e h' q' → S.Cons h' := step_lemma

namespace TO1v02.AdditionalPins
example : L3v vTrue := vTrue_L3
example : ∀ {V : V4}, L3v V → ∀ n, V n true = true → V n false = true → False := @L3_nc
example : ¬ toy.Cons hBoth := toy_hBoth_not_cons
example : toySyn.toSchema = toy := toySyn_is_toy
example : ∀ r : R0, ∃ M, L3v M ∧ M r.1 r.2 = true := every_atom_admissible
example :
    ∀ (n : Nat) (h : Nat → toy.H) (q : Nat → toy.Q) (e : Nat → toy.E),
      (∀ k, k < n → toy.Step (h k) (q k) (e k) (h (k+1)) (q (k+1))) →
      ∀ r, r ∈ toy.records (h n) ↔
        (r ∈ toy.records (h 0) ∨ ∃ k, k < n ∧ r = toy.recOf (e k)) := toy_closure
example : toy.C1 := toy_C1
example : toy.C2 := toy_C2
example : toy.C3 := toy_C3
example : toy.N1 := toy_N1
example : toy.N2 := toy_N2
example : toy.N3 := toy_N3
example : toy.N4 := toy_N4
example : toy.L0 := toy_L0
example : toy.N5 := toy_N5
example : toy.TO1 := toy_TO1
example : ¬ resetS.C1 := reset_rejected
example : resetS.TO1 := reset_TO1
example : ¬ noopS.C2 := noop_rejected
example : noopS.TO1 := noop_TO1
example : ¬ subtypeS.N1 := subtype_rejected
example : subtypeS.TO1 := subtype_TO1
example : ¬ circS.N4 := circ_rejected
example : circS.TO1 := circ_TO1
example : ¬ emptyS.N3 := empty_rejected
example : emptyS.TO1 := empty_TO1
example : ¬ builtinS.L0 := builtin_rejected
example : builtinS.TO1 := builtin_TO1
end TO1v02.AdditionalPins

#eval show CoreM Unit from do
  let env ← getEnv
  let mut project : NameSet := {}
  for modName in env.header.moduleNames do
    if modName == `TRT2 || (`TRT2).isPrefixOf modName then
      project := project.insert modName
  let mut names : Array Name := #[]
  let allNames : Array Name := env.constants.fold (fun acc n _ => acc.push n) #[]
  for name in allNames do
    if let some idx := env.getModuleIdxFor? name then
      if project.contains env.header.moduleNames[idx.toNat]! then
        names := names.push name
  for modName in project.toList do
    IO.println ("G2 " ++ (toJson #["module", modName.toString]).compress)
  for name in names.qsort (fun x y => x.toString < y.toString) do
    let some info := env.find? name | throwError "unresolved declaration {name}"
    let some idx := env.getModuleIdxFor? name | throwError "no module for {name}"
    let modName := env.header.moduleNames[idx.toNat]!
    let kind := match info with
      | .thmInfo _ => "theorem"
      | .axiomInfo _ => "axiom"
      | .opaqueInfo _ => "opaque"
      | _ => "other"
    let body := match info.value? with
      | some e => e.getUsedConstants
      | none => #[]
    let mut deps := #[]
    for dep in info.type.getUsedConstants ++ body do
      if let some j := env.getModuleIdxFor? dep then
        let src := env.header.moduleNames[j.toNat]!
        if project.contains src then
          deps := deps.push dep.toString
        else if !((`Init).isPrefixOf src) then
          throwError "external dependency {name} -> {dep} in {src}"
      else
        throwError "unknown dependency {name} -> {dep}"
    IO.println ("G2 " ++ (toJson (#["decl", name.toString, modName.toString, kind] ++ deps)).compress)
    if kind == "theorem" then
      let axs ← Lean.collectAxioms name
      IO.println ("G2 " ++ (toJson (#["axioms", name.toString] ++ axs.map Name.toString)).compress)
