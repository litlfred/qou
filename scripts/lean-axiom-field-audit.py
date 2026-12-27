#!/usr/bin/env python3
"""Axiom-field audit: which Lean `class` / `structure` carriers are ever built?

Producer for `computations/audits/lean-axiom-field-and-mathlib-gap-audit.witness.json`
(bean qou-dx7g, re-measured for bean qou-6f4w). That witness was committed on
2026-11-19 with no producer anywhere in the tree, so its headline counts could
not be re-measured. This script regenerates it. It is SYNTACTIC: it reads the
`.lean` sources under `folio/` and never runs Lean.

What it reports, per carrier (a `class` or `structure` with at least one
proposition-valued field, the "axiom fields" the name refers to):

  status       inhabited   -- at least one builder (an `instance`, `def`,
                              `abbrev`, `example`, `theorem` or `lemma` whose
                              RESULT type names the carrier; a theorem counts
                              because it is how a `Prop`-valued carrier is
                              built), and not every builder is a toy;
               toy_only    -- every builder's name marks it as one: it starts
                              with toy / trivial / dummy / stub / placeholder,
                              or contains toy, trivialModel or trivialWitness;
               conditional_only -- every builder takes another carrier
                              as an instance binder, or a free `Prop`
                              variable, so it only says "if X then this";
               uninhabited -- no builder in `folio/`.
  prop_fields  fields that state a proposition: every field of a `: Prop`
               carrier, otherwise a field whose type has a relation or
               quantifier (=, ≠, <, ≤, ↔, ∧, ∨, ¬, ∀, ∃, Prop). Heuristic.
  consumers    other declarations whose signature names the carrier
               (instance binders and argument types), builders excluded.
  role         assumption (a class, or a `: Prop` structure with no explicit
               data in its header: an unbuilt one is an open claim) or record
               (any other structure, passed as an ordinary argument: an unbuilt
               one means no worked example, not an assumption). Heuristic; see
               role().
  collision    the short name is declared more than once in `folio/`, so the
               builder and consumer counts for it are pooled across the
               declarations and are an upper bound.

Plus corpus-wide counts of `axiom`, `opaque` and `sorry` (comments stripped).

Builder detection is the multi-line rule of `scripts/lean-carrier-inhabited-
check.py` (the result type is what follows the last top-level colon of the
signature; a carrier passed as an argument does not count). A missed builder
reports a carrier as UNINHABITED, the finding-shaped answer, so `--selftest`
requires four known-inhabited carriers to be found inhabited and two known
open conjecture classes to be found uninhabited or conditional only.

Probe trees (`docs/`, `scripts/lean`) are not scanned: a builder there shows a
class is satisfiable, not that the formalization builds it.

Usage:
  scripts/lean-axiom-field-audit.py            # print summary
  scripts/lean-axiom-field-audit.py --write    # also write the witness
  scripts/lean-axiom-field-audit.py --selftest
"""
from __future__ import annotations

import json
import pathlib
import re
import subprocess
import sys
from collections import defaultdict
from datetime import datetime, timezone

ROOT = pathlib.Path(__file__).resolve().parent.parent
SCAN = ROOT / "folio"
WITNESS = ROOT / "computations/audits/lean-axiom-field-and-mathlib-gap-audit.witness.json"

INHABITED_CONTROLS = ["MatrixFarkas", "ConfinementSDPData",
                      "QIntRatioBoundSmall", "Term7ShellCorrectionClass"]
UNINHABITED_CONTROLS = ["QouPNeqNp", "BringZeroModeBlochClass"]

MODS = r"(?:@\[[^\]]*\]\s*)?(?:(?:noncomputable|protected|private|partial|unsafe)\s+)*"
CARRIER = re.compile(rf"^{MODS}(class|structure)\s+([^\W\d][\w.']*)")
DECL = re.compile(rf"^{MODS}(theorem|lemma|instance|def|abbrev|example|structure|class|axiom|opaque)\b\s*([^\W\d][\w.']*)?")
NAMESPACE = re.compile(r"^namespace\s+([\w.']+)")
END = re.compile(r"^end(?:\s+([\w.']+))?\s*$")
FIELD = re.compile(r"^\s+(?:\(\s*)?([^\W\d][\w']*)\s*(?:\{[^}]*\}\s*|\[[^\]]*\]\s*|\([^)]*\)\s*)*:\s*(.*)$")
PROPSHAPE = re.compile(r"=|≠|<|≤|>|≥|↔|∧|∨|¬|∀|∃|\bProp\b|\bTrue\b|\bFalse\b")
# A toy builder is named for being one: `trivialModel`, `toyInstance`,
# `habiroMotivicCoherenceTrivialWitness`, `trivialError` ... . NOT a bare
# "trivial" or "vacuum" anywhere in the name: `compositionsTrivial_iff`
# (trivial compositions, a Groebner-Shirshov term) and `toVerlindeVacuumRow`
# (the physical vacuum) are real constructions, and matching them made the
# 2026-12-19 run count real classes as toy-only.
TOY = re.compile(r"^(?:[\w.']*\.)?(?:toy|trivial|dummy|stub|placeholder)|toy|dummy|placeholder"
                 r"|trivial_?(?:model|witness|instance)", re.I)
AXIOM = re.compile(rf"^{MODS}axiom\s")
OPAQUE = re.compile(rf"^{MODS}opaque\s")
SORRY = re.compile(r"(?<![\w.'])sorry(?![\w'])")


def strip_comments(text: str) -> str:
    out, i, depth, n = [], 0, 0, len(text)
    while i < n:
        if text.startswith("/-", i):
            depth += 1
            i += 2
            continue
        if depth and text.startswith("-/", i):
            depth -= 1
            i += 2
            continue
        if depth:
            if text[i] == "\n":
                out.append("\n")
            i += 1
            continue
        if text.startswith("--", i):
            j = text.find("\n", i)
            i = n if j < 0 else j
            continue
        if text[i] == '"':
            j = i + 1
            while j < n and text[j] != '"':
                j += 2 if text[j] == "\\" else 1
            out.append(text[i:j + 1])
            i = j + 1
            continue
        out.append(text[i])
        i += 1
    return "".join(out)


def block(lines: list[str], i: int) -> int:
    j = i + 1
    while j < len(lines) and (lines[j].startswith((" ", "\t")) or not lines[j].strip()):
        j += 1
    return j


def signature(body: str) -> str:
    m = re.search(r":=|\bwhere\b", body)
    return body[:m.start()] if m else body


def explicit_data_binders(sig: str) -> list[str]:
    """Types of the explicit `( ... : T)` binders of a carrier header that are
    not themselves types (`Type*`, `Sort u`, `Type u` ...)."""
    hdr = sig[:len(sig) - len(result_type(sig))] if result_type(sig) else sig
    out, depth, start = [], 0, -1
    for k, ch in enumerate(hdr):
        if ch == "(":
            if depth == 0:
                start = k + 1
            depth += 1
        elif ch == ")":
            depth -= 1
            if depth == 0 and start >= 0:
                inner = hdr[start:k]
                if ":" in inner:
                    t = inner.split(":", 1)[1].strip()
                    if not re.match(r"(Type|Sort)\b", t):
                        out.append(t)
    return out


def role(kind: str, short: str, sig: str) -> str:
    """Heuristic split of a carrier into
         assumption -- a `class` (instance search makes it a standing
                       assumption), or a `structure ... : Prop` with no explicit
                       data in its header (it is one proposition). An unbuilt
                       one is an open claim or a gap: what this audit tracks.
         record     -- any other `structure`: a record type, or a property of
                       explicit data in its header (`structure IsDegree (f : X
                       → Y)`), passed as an ordinary argument. An unbuilt one
                       means no worked example is in the tree, NOT that a claim
                       is being assumed."""
    if kind == "class":
        return "assumption"
    is_prop = bool(re.search(r":\s*Prop\b", result_type(sig)))
    if is_prop and not explicit_data_binders(sig):
        return "assumption"
    return "record"


def result_type(sig: str) -> str:
    depth, last = 0, -1
    for k, ch in enumerate(sig):
        if ch in "([{⟨":
            depth += 1
        elif ch in ")]}⟩":
            depth -= 1
        elif ch == ":" and depth == 0 and sig[k + 1:k + 2] != "=":
            last = k
    return sig[last + 1:] if last >= 0 else ""


def scan():
    carriers, builders, consumers = [], defaultdict(list), defaultdict(set)
    sigs = []  # (file, line, decl_name, signature, kind)
    standalone = {"axiom": 0, "opaque": 0, "sorry": 0}
    for p in sorted(SCAN.rglob("*.lean")):
        if ".lake" in p.parts:
            continue
        rel = str(p.relative_to(ROOT))
        lines = strip_comments(p.read_text(errors="ignore")).split("\n")
        ns: list[str] = []
        for i, l in enumerate(lines):
            if AXIOM.match(l):
                standalone["axiom"] += 1
            if OPAQUE.match(l):
                standalone["opaque"] += 1
            standalone["sorry"] += len(SORRY.findall(l))
            m = NAMESPACE.match(l)
            if m:
                ns.extend(m.group(1).split("."))
                continue
            m = END.match(l)
            if m and m.group(1):
                k = len(m.group(1).split("."))
                if ns[-k:] == m.group(1).split("."):
                    del ns[-k:]
                continue
            m = DECL.match(l)
            if not m:
                continue
            kind, name = m.group(1), m.group(2) or ""
            j = block(lines, i)
            body = "\n".join(lines[i:j])
            sig = signature(body)
            if kind in ("class", "structure"):
                cm = CARRIER.match(l)
                short = cm.group(2).split(".")[-1]
                full = ".".join(ns + [cm.group(2)])
                is_prop = bool(re.search(r":\s*Prop\b", sig.split("\n")[0] + sig))
                fields, props = 0, 0
                wm = re.search(r"\bwhere\b", body)
                if wm:
                    flines = body[wm.end():].split("\n")
                    k = 0
                    while k < len(flines):
                        fl = flines[k]
                        fm = FIELD.match(fl)
                        indent = len(fl) - len(fl.lstrip())
                        k += 1
                        if not fm or indent > 4:
                            continue
                        ftype = fm.group(2)
                        while k < len(flines) and (not flines[k].strip() or
                                                   len(flines[k]) - len(flines[k].lstrip()) > indent):
                            ftype += " " + flines[k].strip()
                            k += 1
                        fields += 1
                        if is_prop or PROPSHAPE.search(ftype):
                            props += 1
                if props:
                    carriers.append({"name": full, "short": short, "kind": kind, "file": rel,
                                     "line": i + 1, "prop_fields": props, "fields": fields,
                                     "role": role(kind, short, sig)})
                sigs.append((rel, i + 1, name, sig, kind, short))
                continue
            sigs.append((rel, i + 1, name, sig, kind, None))
            if kind in ("instance", "def", "abbrev", "example", "theorem", "lemma"):
                rt = result_type(sig)
                args = sig[:len(sig) - len(rt)]
                inst = set(re.findall(r"\[\s*(?:\w+\s*:\s*)?([^\W\d][\w.']*)", args))
                free_prop = bool(re.search(r":\s*Prop\s*[)}]", args))
                toks = set(re.findall(r"[^\W\d][\w']*", rt))
                if kind in ("theorem", "lemma"):
                    # a theorem builds a Prop carrier only when the carrier is
                    # the head of its statement, not when it is negated or
                    # merely projected from
                    hm = re.match(r"\s*(?:@)?([^\W\d][\w.']*)", rt)
                    toks = {hm.group(1).split(".")[-1]} if hm else set()
                for tok in toks:
                    builders[tok].append((rel, i + 1, name, inst, free_prop))
    shorts = defaultdict(int)
    for c in carriers:
        shorts[c["short"]] += 1
    wanted = set(shorts)
    for rel, line, name, sig, kind, own in sigs:
        for tok in set(re.findall(r"[^\W\d][\w']*", sig)) & wanted:
            if tok == own:
                continue
            if any(b[0] == rel and b[1] == line for b in builders.get(tok, [])):
                continue
            consumers[tok].add((rel, line))
    for c in carriers:
        bl = builders.get(c["short"], [])
        c["collision"] = shorts[c["short"]] > 1
        c["consumers"] = len(consumers.get(c["short"], ()))
        def conditional(b):
            return b[4] or any(t.split(".")[-1] in shorts and t.split(".")[-1] != c["short"]
                               for t in b[3])
        if not bl:
            c["status"] = "uninhabited"
        elif all(TOY.search(b[2] or "") for b in bl):
            c["status"] = "toy_only"
        elif all(conditional(b) for b in bl):
            c["status"] = "conditional_only"
        else:
            c["status"] = "inhabited"
        c["evidence"] = [f"{b[0]}:{b[1]} {b[2]}".strip() for b in bl[:3]]
    return carriers, standalone


def selftest(carriers) -> list[str]:
    by = defaultdict(set)
    for c in carriers:
        by[c["short"]].add(c["status"])
    bad = [f"{n}: expected inhabited, got {sorted(by.get(n, {'missing'}))}"
           for n in INHABITED_CONTROLS if "inhabited" not in by.get(n, set())]
    bad += [f"{n}: expected uninhabited, got {sorted(by.get(n, {'missing'}))}"
            for n in UNINHABITED_CONTROLS
            if not by.get(n) or by[n] - {"uninhabited", "conditional_only"}]
    roles = {c["short"]: c["role"] for c in carriers}
    bad += [f"{n}: expected role assumption, got {roles.get(n)}"
            for n in UNINHABITED_CONTROLS if roles.get(n) != "assumption"]
    return bad


def main() -> int:
    args = sys.argv[1:]
    carriers, standalone = scan()
    bad = selftest(carriers)
    if bad:
        print("SELFTEST FAIL — the scanner is measuring itself:\n  " + "\n  ".join(bad))
        return 1
    if "--selftest" in args:
        print(f"SELFTEST OK — {len(INHABITED_CONTROLS)} inhabited and "
              f"{len(UNINHABITED_CONTROLS)} uninhabited controls classified correctly")
        return 0
    counts = defaultdict(int)
    for c in carriers:
        counts[c["status"]] += 1
    uninh = [c for c in carriers if c["status"] != "inhabited"]
    by_role = defaultdict(int)
    for c in carriers:
        if c["status"] == "uninhabited":
            by_role[c["role"]] += 1
    print(f"carriers {len(carriers)}: " + ", ".join(f"{k} {v}" for k, v in sorted(counts.items())))
    print("  uninhabited by role: " + ", ".join(f"{k} {v}" for k, v in sorted(by_role.items())))
    print(f"  prop fields on non-inhabited carriers: {sum(c['prop_fields'] for c in uninh)}")
    print(f"  consumers of non-inhabited carriers:   {sum(c['consumers'] for c in uninh)}")
    print(f"standalone: axiom {standalone['axiom']}, opaque {standalone['opaque']}, sorry {standalone['sorry']}")
    if "--write" in args:
        sha = subprocess.run(["git", "rev-parse", "HEAD"], cwd=ROOT, capture_output=True,
                             text=True).stdout.strip()
        w = {
            "description": "Axiom-field audit (qou-dx7g, re-measured for qou-6f4w); syntactic, "
                           "see scripts/lean-axiom-field-audit.py docstring",
            "producer": "scripts/lean-axiom-field-audit.py",
            "commitSha": sha,
            "computedAt": datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
            "counts": dict(sorted(counts.items())),
            "uninhabited_by_role": dict(sorted(by_role.items())),
            "carriers_total": len(carriers),
            "standalone": standalone,
            "calibration_failures": bad,
            "carriers": sorted(carriers, key=lambda c: (c["status"] != "uninhabited",
                                                        -c["consumers"], c["name"])),
        }
        WITNESS.write_text(json.dumps(w, indent=1, ensure_ascii=False) + "\n")
        print(f"wrote {WITNESS.relative_to(ROOT)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
