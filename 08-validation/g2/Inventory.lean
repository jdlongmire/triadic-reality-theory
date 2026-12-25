/- WP-G2-3. Read the compiled environment. Human-Curated, AI-Enabled (HCAE). -/
import Lean
import TRT2

open Lean

-- Additional independent statement pins. Audit.lean in the captured project
-- checks the contract definitions and the remaining pins listed by the driver.
open TO1v02 in
example : ∀ S : Schema, S.C3 →
    ∀ h q e h' q', S.Adm h q e → S.Step h q e h' q' → S.Cons h' := step_lemma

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
