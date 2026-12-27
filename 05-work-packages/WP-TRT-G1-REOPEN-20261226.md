# WP-TRT-G1-REOPEN-20261226: Gate G1 recheck under amended AX-3

Status: open, 2026-12-26. Origin: BR-A0 adoption record
(00-governance/bra0-adoption-record.md). Amending AX-3 to its refined
efficacy form (A0 plus bridge principle BR-A0 as kept axiom) reopens
gate G1, hard-core consistency, for the amended axiom set.

## Scope

1. Restate the amended axiom set in successor text: AX-1, AX-2, AX-3
   refined, AX-4, AX-5, with BR-A0 stated at its adopted modal
   strength. Preserved foundations files remain byte-identical.
2. Recheck consistency against the typed ontology contract
   (WP-TRT2-001 vocabulary: Schema, Cons, Adm, Step, Interp) and the
   negative tests NT-1 to NT-9, at a pinned revision, machine-checked
   where the construction admits it (Lean 4.28.0, axiom audit within
   propext and Quot.sound, no sorryAx).
3. Test consistency with and without registered companion premise
   DR-A0 (below); report both ledgers.
4. Discharge or record: AX-4 reduced nondefinability with a specified
   language; AX-5 existential-reading question (whether foundations
   text should require an operator at every stage boundary);
   spec-coverage commitment in the intended interpretation.
5. Independent verification by thinx-003 in the Advisor role before
   G1 is recorded reclosed. Delegated approval settlement unchanged.

## Registered companion premise DR-A0 (JD decision, 2026-12-26)

JD decision 2026-12-26: denotation-respect is registered in this Gate
G1 recheck as a named companion premise, not as a clause of refined
AX-3. Origin: Primitive Action Refinement (PAR) Task 4 key finding
(pull request (PR) #58) and Advisor verdict 2026-12-26
(ai-bridge inbox/thinx-muse/2026-12-26-thinx-003-trt-par-task4-verdict.md):
denotation-respect is absent from the adopted candidate text, does
not follow from BR-A0 plus domain typing, and is sufficient but not
necessary for strong spec-coverage. Tier 1 coverage stands without
it; Tier 2 stays conditional until adoption.

> **DR-A0 (denotation-respect).** For every specification s in the
> domain of A0 and every determinate content x, if A0(s) = x then s
> denotes x, necessarily across admissible interpretations. Status:
> candidate axiom, pending JD's adoption.

Registration is not adoption. JD decision 2026-12-27: DR-A0 adoption held pending Gate G1 recheck evidence; Tier 2 remains conditional, no adoption claim. The recheck tests consistency of the
amended set with and without DR-A0, keeps the Tier 1 and Tier 2
premise ledgers separate, and leaves the five AX-3 clauses
unchanged. Adoption, folding into AX-3 later, or rejection remains
JD's decision on the recheck evidence. DR-A0 does not replace domain
typing and does not make outputs physically admissible; that gap
belongs to Theorem Obligation 6.

## Pass criteria

G1 recloses when the amended set is shown consistent at a pinned
revision with the checks above dispositioned, or is recorded as
failed with the inconsistency exhibited. Until then the amended set
is adopted-but-recheck-pending and is not cited as gate-passed.

Human-Curated, AI-Enabled (HCAE)
