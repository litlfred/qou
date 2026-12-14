#!/usr/bin/env python3
"""Table of conjecture-carrier classes behind the Standard Model rows, with instance counts.

Bean qou-qqgo (epic qou-4iop, milestone qou-htfv). Ledger PR 14055 §8 L5: the true size of
the open surface is the number of zero-instance `class ... : Prop` carriers, and it was not
tabulated in one place. This script tabulates it, read-only, from the Lean source.

Method (text scan, no Lean build):
  * a carrier is a `class NAME ... : Prop` declaration (Prop-valued, possibly multi-line
    header) in the paper Lean tree, the content-block siblings included;
  * an instance is any `instance` declaration whose header names NAME as its target, or a
    `@[instance]`/`attribute [instance]` line naming it.
  * "SM scope" = files under QOU/StandardModel/, or any file declaring one of the classes the
    SM ledger (PR 14055 §3b) names, or a content-block sibling under knots-particles-confinement/
    or appendix-standard-model/.
Limits: a text scan cannot see instances produced by `inferInstance` chains or `deriving`; an
instance count of 0 is a grep result, not a kernel fact. Run `--check NAME` to grep one name.

Usage: python3 computations/audits/sm_zero_instance_classes.py [--json OUT] [--md OUT] [--all]
"""
import argparse, json, re, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
PAPER = ROOT / "folio" / "quantum-observable-universe"
LEDGER_CLASSES = [
    "MuonLeptonRelation", "TypeBHiggsPoleSplitClass", "HeavyQuarkGeorgiJarlskogBridgeClass",
    "ComplexSkewCayleyJarlskogClass", "BringA4SeesawPMNSClass", "AlphaEmTwoLoopBlochSchwingerClass",
    "TwoStageWeinbergThresholdRGClass", "ColourBridge", "StrongCPNearestNeighborSU3Class",
    "ElectroweakVevFixedPointClassP", "HiggsPlancherelAndCriticalityClass", "EWHiggsTorusLinkTriplet",
    "WeakAxialAndCabibboCayleyClass", "NucleonSplitScale", "PhysicsSmCompletenessAgainstQouQuestion",
    "HyperchargeInputs", "EquivariantGenerationBridge", "TwoVertexOneSided", "FormCPinned",
]
PROPDEF_RE = re.compile(r"^\s*(?:noncomputable\s+)?(?:def|abbrev)\s+([A-Za-z_][\w']*)")
SM_DIRS = ("lean/QOU/StandardModel/", "knots-particles-confinement/", "appendix-standard-model/")
CLASS_RE = re.compile(r"^\s*(?:@\[[^\]]*\]\s*)?(?:private\s+|protected\s+)?class\s+(?!inductive\b)([A-Za-z_][\w']*)")
INST_RE = re.compile(r"^\s*(?:@\[[^\]]*\]\s*)?(?:noncomputable\s+|private\s+|protected\s+|scoped\s+|local\s+)*instance\b")
ATTR_RE = re.compile(r"attribute\s+\[(?:local\s+|scoped\s+)?instance[^\]]*\]\s+(.+)")


def strip_comments(text):
    text = re.sub(r"/-.*?-/", lambda m: "\n" * m.group(0).count("\n"), text, flags=re.S)
    return re.sub(r"--[^\n]*", "", text)


def header(lines, i, stop=(":=", " where", "\n\n")):
    buf = []
    for j in range(i, min(i + 25, len(lines))):
        buf.append(lines[j])
        joined = " ".join(buf)
        if ":=" in joined or re.search(r"\bwhere\b", joined) or lines[j].strip() == "":
            break
    return " ".join(buf)


def scan():
    classes, inst_targets = {}, {}
    for f in sorted(PAPER.rglob("*.lean")):
        if ".lake" in f.parts:
            continue
        rel = f.relative_to(ROOT).as_posix()
        lines = strip_comments(f.read_text(encoding="utf-8", errors="replace")).split("\n")
        for i, ln in enumerate(lines):
            m = CLASS_RE.match(ln)
            if m:
                h = header(lines, i)
                head = re.split(r"\bwhere\b|:=", h)[0]
                is_prop = bool(re.search(r":\s*Prop\s*$", head.strip()))
                classes.setdefault(m.group(1), []).append({"file": rel, "line": i + 1, "prop": is_prop})
                continue
            if INST_RE.match(ln):
                h = re.split(r":=|\bwhere\b", header(lines, i))[0]
                tgt = h.rsplit(":", 1)[-1] if ":" in h else h
                for name in re.findall(r"[A-Za-z_][\w'.]*", tgt):
                    inst_targets.setdefault(name.split(".")[-1], []).append(f"{rel}:{i + 1}")
                    break
            a = ATTR_RE.search(ln)
            if a:
                for name in re.findall(r"[A-Za-z_][\w'.]*", a.group(1)):
                    inst_targets.setdefault(name.split(".")[-1], []).append(f"{rel}:{i + 1}")
    return classes, inst_targets


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--json"); ap.add_argument("--md"); ap.add_argument("--all", action="store_true")
    a = ap.parse_args()
    classes, insts = scan()
    rows = []
    for name, decls in sorted(classes.items()):
        if not any(d["prop"] for d in decls) and name not in LEDGER_CLASSES:
            continue
        sm = name in LEDGER_CLASSES or any(any(s in d["file"] for s in SM_DIRS) for d in decls)
        if not (sm or a.all):
            continue
        rows.append({"class": name, "declarations": decls, "instances": insts.get(name, []),
                     "ledger_named": name in LEDGER_CLASSES})
    missing = [c for c in LEDGER_CLASSES if c not in classes]
    # A ledger name that is a `def`/`abbrev` Prop is a hypothesis predicate taken as an
    # explicit argument, not an instance-resolved class; say where it lives.
    predicates = {}
    for f in sorted(PAPER.rglob("*.lean")):
        if ".lake" in f.parts or not missing:
            continue
        for i, ln in enumerate(f.read_text(encoding="utf-8", errors="replace").split("\n")):
            m = PROPDEF_RE.match(ln)
            if m and m.group(1) in missing:
                predicates.setdefault(m.group(1), []).append(f"{f.relative_to(ROOT).as_posix()}:{i + 1}")
    zero = [r for r in rows if not r["instances"]]
    summary = {"scope": "all" if a.all else "SM", "classes": len(rows), "prop_classes": sum(any(d["prop"] for d in r["declarations"]) for r in rows), "zero_instance": len(zero),
               "with_instance": len(rows) - len(zero), "ledger_classes_not_found_as_class": missing,
               "ledger_names_that_are_prop_predicates": predicates,
               "duplicate_names": sorted(r["class"] for r in rows if len(r["declarations"]) > 1)}
    out = {"summary": summary, "rows": rows}
    if a.json:
        Path(a.json).write_text(json.dumps(out, indent=1) + "\n")
    md = [f"# Zero-instance classes behind the Standard Model rows (generated)", "",
          "Generated by `computations/audits/sm_zero_instance_classes.py`; do not edit by hand. "
          "Instance counts are a text scan, not a kernel fact.", "",
          f"- Classes in scope: **{summary['classes']}** ({summary['prop_classes']} Prop, the rest data-valued ledger classes)",
          f"- Zero instances: **{summary['zero_instance']}**; with at least one: {summary['with_instance']}",
          f"- Ledger names not declared as a class: {', '.join(missing) or 'none'}",
          *[f"  - `{k}` is a Prop-valued def/abbrev (a hypothesis predicate, not a class): "
            + ", ".join(f"`{x.split('/lean/')[-1]}`" for x in v) for k, v in sorted(predicates.items())],
          f"- Names declared more than once: {', '.join(summary['duplicate_names']) or 'none'}", "",
          "Kind `Prop` is a statement carrier; kind `data` is a structure-valued class (it carries a choice, not only a claim).", "",
          "| Class | Kind | Ledger | Instances | Declared at |", "|---|---|---|---|---|"]
    for r in sorted(rows, key=lambda r: (bool(r["instances"]), not r["ledger_named"], r["class"])):
        decl = "; ".join(f"`{d['file'].split('/lean/')[-1]}:{d['line']}`" for d in r["declarations"])
        kind = "Prop" if any(d["prop"] for d in r["declarations"]) else "data"
        md.append(f"| `{r['class']}` | {kind} | {'yes' if r['ledger_named'] else ''} | {len(r['instances'])} | {decl} |")
    text = "\n".join(md) + "\n"
    if a.md:
        Path(a.md).write_text(text)
    print(json.dumps(summary, indent=1))


if __name__ == "__main__":
    sys.exit(main())
