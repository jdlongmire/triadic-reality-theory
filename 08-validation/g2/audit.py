"""WP-G2-3. Human-Curated, AI-Enabled (HCAE). Python 3.11+, Lean 4.28.0."""
import json
import shutil
from pathlib import Path
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
CAPTURE = HERE.parents[1] / "04-models/trt2/formalization/lean"
OUT = HERE / "receipts"
MODULES = {"Reader", "TRT2", "TRT2.Contract", "TRT2.Syntax", "TRT2.Seed", "TRT2.NegativeTests"}
EXPECTED = {"TO1v02." + s for s in """step_lemma to1 adm_step_iff closure syn_to1 vTrue_L3 vGlut_not_L3 L3_nc toy_C1 toy_C2 toy_C3 toy_hBoth_not_cons toy_N1 toy_N2 toy_N3 toy_N4 toy_L0 toy_N5 toy_conforms toy_TO1 toySyn_is_toy toySyn_conforms syn_both_excluded every_atom_admissible toy_closure reset_rejected noop_rejected subtype_rejected circ_rejected empty_rejected builtin_rejected reset_TO1 noop_TO1 circ_TO1 empty_TO1 builtin_TO1 subtype_TO1 required_rejections""".split()}
EXPECTED.update("Contact." + n for n in "faithful keep record exhaust determines progress reachable joint conflict badRead conforms consistent retained selectorMatters collision noConstant noStuck".split())
PINS = EXPECTED.copy()


def require(ok, why):
    if not ok:
        raise ValueError(why)


def lean(*args):
    cmd = ["lake", "env", "lean", *map(str, args)]
    proc = subprocess.run(cmd, cwd=PROJECT, text=True, stdout=subprocess.PIPE,
                          stderr=subprocess.STDOUT)
    print("+", *cmd, "exit", proc.returncode, flush=True)
    if proc.returncode:
        print(proc.stdout)
        raise RuntimeError("Lean failed")
    return proc.stdout


def imports(path):
    # Lean resolves each header. No regex or comment stripper is used.
    results = set()
    root = (PROJECT / ".lake/build/lib/lean").resolve()
    core = Path(subprocess.check_output(["lake", "env", "lean", "--print-prefix"],
                                        cwd=PROJECT, text=True).strip()) / "lib/lean"
    for line in lean("--deps", path).splitlines():
        obj = (PROJECT / line.strip()).resolve()
        require(obj.is_file() and obj.suffix == ".olean", "bad import: " + line)
        if obj == (core / "Init.olean").resolve():
            continue
        require(obj.is_relative_to(root), "foreign import: " + line)
        mod = ".".join(obj.relative_to(root).with_suffix("").parts)
        require(mod in MODULES, "unexpected project module " + mod)
        results.add(mod)
    return sorted(results)


def verify(rows):
    mods, graph, kinds, reports = set(), {}, {}, {}
    for rec in rows:
        tag, name, *rest = rec
        if tag == "module":
            require(name not in mods and name in MODULES, "module " + name)
            mods.add(name)
        elif tag == "decl":
            mod, kind, *deps = rest
            require(name not in graph and mod in MODULES, "declaration " + name)
            require(kind in {"theorem", "other"}, "unapproved declaration " + name)
            graph[name] = set(deps)
            kinds[name] = kind
        elif tag == "axioms":
            require(name not in reports, "duplicate report " + name)
            require(set(rest) <= {"propext", "Quot.sound"}, "axioms " + name)
            reports[name] = sorted(rest)
        else:
            raise ValueError("unknown record")
    require(mods == MODULES, "module coverage")
    theorems = {n for n in kinds if kinds[n] == "theorem"}
    require(EXPECTED <= theorems and PINS <= theorems, "missing named theorem")
    require(theorems == set(reports), "report coverage")
    require(all(ds <= graph.keys() for ds in graph.values()), "unresolved project edge")

    def reach(root):
        found, todo = set(), [root]
        while todo:
            n = todo.pop()
            if n not in found:
                found.add(n)
                todo.extend(graph[n])
        return found

    adm = reach("TO1v02.Schema.Adm")
    require({"TO1v02.Schema.L3", "TO1v02.Schema.Interp", "TO1v02.Schema.Sat"} <= adm,
            "admission lost required inputs")
    require(not adm.intersection({"TO1v02.Schema.Cons", "TO1v02.Schema.Step",
                                  "TO1v02.Schema.TO1", "TO1v02.to1"}),
            "admission depends on result or transition")
    require("TO1v02.Schema.Adm" not in reach("TO1v02.Schema.Cons"), "circular consistency")
    for root in ["Contact.prepared", "Contact.sat", "Contact.classicalVal",
                 "Contact.encode", "Contact.raw", "Contact.output", "Contact.nextState"]:
        require(all(n.startswith("Contact.") and kinds[n] != "theorem"
                    for n in reach(root)), "reader primitive depends on a proof or schema: " + root)
    require("Contact.raw" not in reach("Contact.prepared"), "interpretation depends on transition")
    return {n: {"axioms": reports[n], "pin": "statement" if n in PINS else "report-only"}
            for n in sorted(theorems)}, {n: sorted(ds) for n, ds in sorted(graph.items())}


def reject(label, operation, reason):
    try:
        operation()
    except ValueError as exc:
        require(reason in str(exc), "unexpected failure " + str(exc))
        print("PASS rejected", label, str(exc))
        return
    raise ValueError("mutation escaped: " + label)


def enumerate_reader():
    # Independent truth-table cross-check. Bit 2*a+b stands for contact a at b.
    from itertools import product
    masks = range(16)
    admitted = [v for v in masks if all(((v >> i) & 3) in (1, 2) for i in (0, 2))]
    require(len(admitted) == 4, "classical assignments")
    def fits(h, v):
        return h & v == h
    def consistent(h):
        return any(fits(h, v) for v in admitted)
    totals = dict(raw=0, physical=0, denied_consistent=0, breaks=0)
    for bits, a in product(product(range(2), repeat=2), range(2)):
        setup = sum(1 << (2*i + x) for i, x in enumerate(bits))
        models = [v for v in admitted if fits(setup, v)]
        require(models == [setup], "unique faithful preparation")
        for h in masks:
            outcomes = []
            for bit in range(2):
                after = h | (1 << (2*a + bit))
                ok = any(fits(after, v) for v in models)
                totals["raw"] += 1
                totals["physical"] += int(ok)
                totals["denied_consistent"] += int(consistent(after) and not ok)
                totals["breaks"] += int(consistent(h) and not consistent(after))
                if ok:
                    outcomes.append(bit)
            require(outcomes == ([bits[a]] if fits(h, setup) else []), "output")
        pair = [(a, bits[a]), (1-a, bits[1-a])]
        require(pair[0][0] != pair[1][0], "selector stuck")
        if bits[0] != bits[1]:
            for constant in range(2):
                require([x[1] for x in pair] != [constant]*2, "constant response")
    require(totals == dict(raw=256, physical=32, denied_consistent=64, breaks=48), "reader counts")
    print("PASS reader controls", totals)
    (OUT / "reader.json").write_text(json.dumps(totals, indent=2) + "\n")


def main():
    OUT.mkdir(exist_ok=True)
    require((PROJECT / "lean-toolchain").read_text().strip() == "leanprover/lean4:v4.28.0",
            "toolchain")
    enumerate_reader()
    sources = [PROJECT / 'Reader.lean', PROJECT / "TRT2.lean", *sorted((PROJECT / "TRT2").rglob("*.lean"))]
    require({".".join(p.relative_to(PROJECT).with_suffix("").parts) for p in sources}
            == MODULES, "source set")
    resolved = {str(p.relative_to(PROJECT)): imports(p) for p in sources}
    with tempfile.TemporaryDirectory() as tmp:
        probe = Path(tmp) / "Header.lean"
        probe.write_text('/- /- import Lean -/ -/\nimport TRT2.Contract\n'
                         '-- import Lean\nimport TRT2.Seed\n'
                         'def probe := "/- import Lean --"\n')
        require(imports(probe) == ["TRT2.Contract", "TRT2.Seed"], "header parsing")
        lean(probe)
        probe.write_text("import TRT2.Contract\n/- nested /- ... -/ -/\nimport Lean\n")
        reject("foreign import", lambda: imports(probe), "foreign import")
    # The legacy pins are typechecked. Only the compiled inventory below
    # contributes authoritative axiom rows to this audit.
    require(resolved["Reader.lean"] == ["TRT2.Syntax"], "reader imports")
    lean("-o", ".lake/build/lib/lean/Reader.olean", "Reader.lean")
    lean("Audit.lean")
    raw = lean(HERE / "Inventory.lean")
    rows = [json.loads(s[3:]) for s in raw.splitlines() if s.startswith("G2 ")]
    inventory, graph = verify(rows)
    target = next(r for r in rows if r[:2] == ["axioms", "TO1v02.to1"])
    reject("duplicate", lambda: verify(rows + [target]), "duplicate report")
    reject("conflict", lambda: verify(rows + [target[:2]]), "duplicate report")
    reject("missing", lambda: verify([r for r in rows if r != target]), "report coverage")
    reject("foreign axiom", lambda: verify([r + ["Classical.choice"] if r == target else r
                                            for r in rows]), "axioms TO1v02.to1")
    changed = [r + ["TO1v02.Schema.Cons"] if r[:2] == ["decl", "TO1v02.Schema.Adm"]
               else r for r in rows]
    reject("forbidden edge", lambda: verify(changed), "admission depends")
    for name, data in [("imports", resolved), ("declarations", rows),
                       ("axioms", inventory), ("dependencies", graph)]:
        (OUT / (name + ".json")).write_text(json.dumps(data, indent=2, sort_keys=True) + "\n")
    for n, result in inventory.items():
        print(n, result["pin"], result["axioms"])
    print("PASS", len(graph), "declarations", len(inventory), "theorems", len(PINS), "pinned")


if __name__ == "__main__":
    with tempfile.TemporaryDirectory() as sandbox:
        PROJECT = Path(sandbox) / "lean"
        shutil.copytree(CAPTURE, PROJECT, ignore=shutil.ignore_patterns(".lake"))
        shutil.copyfile(HERE.parents[1] / "04-models/TRT-M0/Reader.lean", PROJECT / "Reader.lean")
        subprocess.run(["lake", "build"], cwd=PROJECT, check=True)
        main()
