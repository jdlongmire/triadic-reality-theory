"""Reproduce consolidation controls. Human-Curated, AI-Enabled (HCAE)."""
import argparse
import itertools
import json
from pathlib import Path
import re
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
manifest = json.loads((ROOT / "90-archive/manifest.json").read_text())
source = ROOT / manifest["prefix"]


def require(ok, message):
    if not ok:
        raise SystemExit("FAIL: " + message)


def run(*args, cwd=source):
    subprocess.run(args, cwd=cwd, check=True)


def verify(path, sha):
    digest = subprocess.check_output(["git", "hash-object", str(path)], text=True)
    require(digest.strip() == sha, str(path))


def inventory():
    entries = manifest["source_files"]
    require(len({x["path"] for x in entries}) == len(entries) == 82, "source coverage")
    for row in entries:
        path = source / row["path"]
        verify(path, row["sha"])
        require(not path.is_symlink() and bool(path.stat().st_mode & 0o111)
                == (row["mode"] == "100755"), str(path))
    require({p["number"] for p in manifest["drafts"]} == {7, 17, 18, 45, 46}, "pending PR coverage")
    for pr in manifest["drafts"]:
        for row in pr["files"]:
            verify(ROOT / row["target"], row["sha"])
    joint = (ROOT / "10-traceability/README.md").read_text()
    original = (source / "governance/claim-status-registry.md").read_text()
    claims = [line for line in original.splitlines() if line.startswith("| TRT2-C")]
    require(len(claims) == 13, "claim coverage")
    for line in claims:
        prefix = "|".join(line.split("|")[:4]) + "|"
        require(joint.count(prefix) == 1, prefix)
    for n in range(1, 7):
        require((source / f"theorem-obligations/TO-{n}.md").is_file(), str(n))
    for directory in ROOT.glob("[0-9][0-9]-*"):
        page = directory / "README.md"
        if not page.exists() or directory.name == "05-work-packages":
            continue
        for target in re.findall(r'\]\(([^)]+)\)', page.read_text()):
            if not target.startswith(("http:", "https:", "#")):
                require((directory / target.split("#")[0]).exists(), str(page) + " -> " + target)
    print("PASS source files, pending PRs, joint claim classifications, obligations and guide links")


def readout():
    histories = [[(0, bit), (1, True)] for bit in (False, True)]
    valuations = list(itertools.product((False, True), repeat=3))
    witnesses = [{v for v in valuations if all(v[i] == b for i, b in h)}
                 for h in histories]
    require([len(w) for w in witnesses] == [2, 2] and witnesses[0].isdisjoint(witnesses[1]),
            "two witnesses per history, no common witness")
    for address, response in itertools.product((0, 1), itertools.product((0, 1), repeat=2)):
        results = [response[dict(h)[address]] for h in histories]
        require((results[0] != results[1]) == (address == 0 and response[0] != response[1]),
                "readout must depend on the stored distinction")
    print("PASS finite witness and readout checks over all eight address/response pairs")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--lean", action="store_true")
    args = parser.parse_args()
    inventory()
    run(sys.executable, "tools/check_governance.py")
    run(sys.executable, "tools/check_loa_iteration.py")
    readout()
    if args.lean:
        project = source / "formalization/lean"
        run("lake", "build", cwd=project)
        run(sys.executable, "tools/check_lean_proofs.py")
        run("lake", "env", "lean", "DepGraph.lean", cwd=project)
    else:
        print("Lean checks omitted. Use --lean for compiled checks.")
