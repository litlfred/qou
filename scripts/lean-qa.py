#!/usr/bin/env python3
"""lean-qa — run qou's Lean audits, one table, one verdict file each.

Owner, 2026-12-03: *"three should be LOTS of lean audits... vacuity, axioms, etc."*
and *"add QA checks these to skills/process tools for authoring and QA on publish"*.
Until then the Lean axis of the published QA page carried one audit
(`lean-vacuity-axiom-audit.ts`) and the module build list, while about thirty
source-level audits under `scripts/` ran only when an agent remembered them; two
ratchets (transcendental boundary, base ring) were red on main with nothing to
say so.

This is the Lean twin of `scripts/compute-qa.py` and writes the same record
shape, `test/results/lean-qa/<gate>.json` with `counts` in the shared vocabulary,
so `qa-writer.sh lean-audits` publishes it to the qa-reports branch and the
integrated QA page counts it.

Modes (what the exit code means):
  strict    a ratchet: non-zero is FAIL (something new crossed a line that only drains)
  warn      a detector: non-zero is WARN (it found something; never fails the run)
  census    exits 0 whatever it finds; WARN unless its output matches `clean`
A gate that cannot start, or needs a Lean build this checkout lacks, is UNKNOWN,
never PASS.

    python3 scripts/lean-qa.py --list
    python3 scripts/lean-qa.py --gate transcendental-boundary
    python3 scripts/lean-qa.py --fast        # the strict ratchets only (pre-commit)
    python3 scripts/lean-qa.py --all         # every gate (publish)
"""
from __future__ import annotations

import argparse
import hashlib
import json
import os
import re
import subprocess
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "test" / "results" / "lean-qa"
PY = "python3"
S = "scripts/"


def sci(tool, audit):
    """One audit of a science-layer Lean tool, over the paper."""
    return [PY, f"folio-assistant-sci/scripts/lean-{tool}-audits.py", "--root", "folio/quantum-observable-universe",
            "--audit", audit]


def g(gid, title, cmd, mode="census", clean=None, lines=14, needs=None, because=""):
    return dict(id=gid, title=title, cmd=cmd, mode=mode, clean=clean, lines=lines,
                needs=needs, because=because)


GATES = [
    # ── ratchets: drain-only baselines; a new entry fails ──────────────────────
    g("transcendental-boundary", "Transcendental boundary (analysis only inside QOU/Transcendental/)",
      [PY, S + "transcendental-boundary-audit.py", "--check"], "strict",
      because="owner ruling 2026-11-27, epic qou-dk7p"),
    g("transcendental-per-theorem", "Per-theorem transcendental strangler (each Transcendental module reduces to one archimedean statement)",
      [PY, S + "transcendental-per-theorem-audit.py", "--check"], "strict",
      because="owner 2026-12-04: strangle each transcendental proof individually; tiny-Transcendental layout card; merge-time warning like every strangler"),
    g("coev-routing", "Coev routing (non-constructive content in QOU/Transcendental/ goes through a rate, a resolution or a named [Coev] conjecture)",
      [PY, S + "coev-routing-audit.py", "--check"], "strict",
      because="owner rulings 2026-11-27, 2026-11-30, epic qou-dk7p"),
    g("divided-power", "Divided powers until the archimedean layer (no factorial inverted)",
      [PY, S + "divided-power-survey.py", "--check"], "strict",
      because="owner rulings 2026-11-29, 2026-12-03; milestone qou-ifwe"),
    g("base-ring", "Generic base ring, not ℝ, on the algebraic side (AGENTS.md §7c)",
      [PY, S + "base-ring-audit.py", "--check"], "strict"),
    g("saddle-exactness", "Saddle locations in exact form (closed form or Z-polynomial + root selector, no numeric location)",
      [PY, S + "saddle-exactness-audit.py", "--check"], "strict",
      because="owner 2026-12-04: \"anything new comes in gets a QA for non-exact forms\"; milestone qou-sdx0"),
    g("nonexact-compute", "Compute in exact form (no new root finders, fits, quadrature, truncations, typed-in floats)",
      [PY, S + "nonexact-compute-audit.py", "--check"], "strict",
      because="owner 2026-12-04: \"strangle on non0exact is not just saddles, all comptue\"; milestone qou-sdx0"),
    g("ame2020-single-source", "AME2020 is the one source for nuclear masses and bindings (computed, never typed)",
      [PY, S + "ame2020-single-source.py", "--check"], "warn",
      because="owner 2026-12-04: \"use on ame2020 soruce for all infra\"; bean qou-sdx12"),
    g("chart-in-definition", "Coordinates in the paper's definitions, statements and proofs only shrink",
      [PY, S + "chart-in-definition-audit.py", "--check"], "warn",
      because="owner 2026-12-28: definitions \"without coordinates [...] as much as possible\"; bean qou-jv66"),
    g("saddle-exactness-prose", "Saddle locations in exact form: paper prose and compute (census ratchet)",
      [PY, S + "saddle-exactness-audit.py", "--check", "--scope", "paper,compute"], "warn",
      because="milestone qou-sdx0"),
    g("named-choices", "Named-choice register only shrinks (N-table to zero)",
      [PY, S + "named-choices-ratchet.py", "--check"], "strict",
      because="owner 2026-12-04: \"make that a milestone-- Ntable to strangle\"; milestone qou-nt00"),
    g("local-classical", "Local classical use only shrinks (classical tactic, open Classical, Classical.* constants)",
      [PY, S + "local-classical-ratchet.py", "--check"], "strict",
      because="owner 2026-11-29 constructive strangler (milestone qou-ifwe, epic qou-4ljd); card 2026-12-05 \"Add Decidable hypotheses\""),
    g("matrix-use", "Lean Matrix use only shrinks (restate over Module.End; see skills/local/matrix-to-end.md)",
      [PY, S + "matrix-use-ratchet.py", "--check"], "strict",
      because="owner 2026-12-12: \"change all lean Matrix uses to End() uses where possible\", \"do properly, systematically; part of general strangulation guidance\""),
    g("result-completeness", "Every result is proved here (statement + narrative proof + resolving Lean, agreeing per its QA report), a tracked conjecture, or provedIn an external paper",
      [PY, S + "result-completeness-ratchet.py", "--check"], "strict",
      because="owner 2026-12-07: \"commit check that a results schema has all of the narrative statement, the narrative proof and a lean proof and that they are consistent\"; issue #13032"),
    g("half-power", "Half-powers of q only shrink (restate over Z[q^±1] where the elements are Laurent in q)",
      [PY, S + "half-power-audit.py", "--check"], "strict",
      because="owner ruling 2026-12-11: \"where can restate w/o q^½ do so\"; bean qou-ewqp, milestone qou-ifwe"),
    g("strangler-dodge", "No hidden strangled uses (Matrix aliases, open-Matrix unqualified names, export Matrix)",
      [PY, S + "strangler-dodge-audit.py", "--check"], "strict",
      because="owner 2026-12-13: \"add QA to check for open audit dodging\""),
    g("proved-result-axiom", "Proved-here results rest on a sorry-free, axiom-clean Lean theorem (static: ref kind, own sorry, import-cone sorry/axiom/native_decide)",
      [PY, S + "proved-result-axiom-audit.py", "--check"], "strict",
      because="owner rulings 2026-11-27 (one non-constructive axiom, Coev, a class), 2026-11-28 (Lean with a human equivalent), 2026-12-07 (issue #13032)"),
    g("mathlibext-namespace", "MathlibExt files carry no QOU namespace",
      [PY, S + "mathlibext-namespace-audit.py", "--check"], "strict",
      because="owner ruling 2026-11-29, issue #10383"),
    g("pre-transcription", "Pre-transcription functor boundaries (Bruguières–Bressler T0..T4 zones and stage non-regression)",
      [PY, S + "pre-transcription-audit.py", "--check"], "strict",
      because="owner 2026-12-08: stability milestone qou-5vkl / qou-pt00 functor-boundary strangulation (Bruguières-Bressler T0..T4 + T5 Archimedean)"),
    g("q-integer-carriers", "No new q-integer recursion or aether-ring carrier (canonical + bridges)",
      [PY, S + "q-integer-carrier-lint.py", "--check"], "warn",
      because="owner 2026-12-17: 'A Canonical + bridges'; canonical u_n is Polynomial.Chebyshev.S, canonical aether ring is the pair ring AetherExt"),
    g("axiom-level", "Each definition has a read level (braiding, duals, observability, transcription), and no page newly assumes more axioms than its Lean",
      [PY, S + "axiom-level-audit.py", "--check"], "warn",
      because="owner 2026-12-29: \"and what needs observability axioms?\", \"(should be QA checks for all these on content blocks)\"; epic qou-x2v3"),
    g("vacuum-aether", "Over-hypothesis findings in Lean and on pages only shrink (field, chiral q, unused universe axioms, needless tau fibre)",
      [PY, S + "vacuum-aether-axiom-audit.py", "--check"], "warn",
      because="owner 2026-12-29: \"part of checking the \\tau transcription / pullback strnagulation too\"; epic qou-dq3c. Built for qou-ae2x and never registered"),
    g("proof-pullback", "Agent audit: proofs that could be pulled back to an earlier stage or made simpler",
      [PY, S + "proof-pullback-audit.py", "--check"], "census", clean=r"\b0 open proposals\b",
      because="owner 2026-12-23: \"Set up qa agentic audit for proofs if they could be pulled back or simpler\""),
    g("mathlib-qa", "Agent audit: Lean theorems that could reuse Mathlib or should go upstream",
      [PY, S + "lean-mathlib-qa-audit.py", "--check"], "census", clean=r"\b0 open proposals\b",
      because="owner 2026-12-28: \"can this proof use mathlib core/contrib results or contribute to them? should be on each lean block\""),
    # ── vacuity and self-assumption ────────────────────────────────────────────
    g("vacuity-ledger", "Vacuity candidates carry a fresh agent verdict (review ledger)",
      ["bun", "run", "folio/pipeline/lean-vacuity-axiom-audit.ts", "--check-ledger", "--quiet"], "warn"),
    g("vacuity-ledger-freshness", "Ledger verdicts not older than the file they judge",
      [PY, S + "lean-vacuity-ledger-freshness-audit.py", "--strict"], "warn"),
    g("self-assuming", "Self-assuming projections (`theorem f (h : P) : P := h`)",
      [PY, S + "lean-self-assuming-audit.py"], "census", clean=r"^\s*$"),
    g("self-assuming-tactic", "Self-assuming projections in tactic mode",
      sci("shape", "tactic-projection"), "census", clean=r"^tactic-projection: 0 candidates"),
    g("vacuous-theorem", "Theorems carrying a syntactic tautology",
      sci("shape", "tautology"), "census", clean=r"^tautology: 0 candidates"),
    g("vacuous-existential", "Vacuous existentials (`∃ x, x = e := ⟨e, rfl⟩`)",
      sci("restatement", "vacuous-existential"), "census", clean=r"^vacuous-existential: 0 candidates"),
    g("definition-collapsed", "Theorems made true by a local definition",
      sci("local-definition", "definition-collapsed"), "census", clean=r"^definition-collapsed: 0 strong, 0 medium"),
    g("free-prop-field", "Carriers whose fields are free propositional variables",
      [PY, S + "free-prop-field-audit.py", "--strict"], "warn"),
    g("prop-field-carrier", "Bare `Prop` fields beside a sibling that asserts them",
      sci("assertion", "self-proved-field"), "census", clean=r"^self-proved-field: 0 strong, 0 medium"),
    g("decoy-hypothesis", "Decoy hypotheses in carriers",
      sci("shape", "decoy-hypothesis"), "census", clean=r"^decoy-hypothesis: 0 candidates"),
    g("one-sided-binder", "Statements quantifying over a meant-to-be-fixed constant (prove False)",
      sci("assertion", "one-sided-binder"), "census", clean=r"^one-sided-binder: 0 strong, 0 medium"),
    g("constant-def-under-axiom", "A `def` that discards its argument under an axiom",
      sci("shape", "constant-def"), "census", clean=r"^constant-def: 0 candidates"),
    # ── axioms and claims ──────────────────────────────────────────────────────
    g("axiom-degenerate-risk", "Axioms ranked by degenerate-instance risk",
      [PY, S + "lean-axiom-degenerate-risk-audit.py"], "census"),
    g("overclaim", "Axioms stated for more than their subject",
      sci("assertion", "wide-axiom"), "census", clean=r"^wide-axiom: 0 strong, 0 medium"),
    g("borrowed-name", "Theorems named after an external result they do not prove",
      sci("local-definition", "borrowed-name"), "census", clean=r"^borrowed-name: 0 strong, 0 medium"),
    g("cited-not-proved", "Cited results stated as hypotheses, not proved (classes with no instance)",
      sci("assertion", "uninhabited-class"), "census", clean=r"^uninhabited-class: 0 strong, 0 medium"),
    g("structure-word", "Names asserting a structure the declaration lacks",
      sci("assertion", "structure-word"), "census", clean=r"^structure-word: 0 strong, 0 medium"),
    # ── conventions, names, coverage ──────────────────────────────────────────
    g("markov-convention", "Markov parameter: convention C vs D in .lean",
      [PY, S + "lean-markov-convention-audit.py", "--strict"], "warn"),
    g("known-constant-literal", "Decimal literals against the constants they claim to be",
      [PY, S + "known-constant-literal-audit.py"], "warn"),
    g("best-practices", "Mathlib / Reservoir hygiene lint (critical findings)",
      [PY, S + "lean-best-practices-lint.py", "--package", "folio/quantum-observable-universe/lean",
       "--fail-on", "critical", "--max-print", "20"], "warn"),
    g("name-surface", "One Lean name stated differently in two blocks",
      sci("name", "block-clash"), "census", clean=r"^block-clash: 0 strong, 0 medium"),
    g("duplicate-class", "One class name declared in several files",
      [PY, S + "duplicate-class-declaration-census.py"], "census"),
    g("sibling-library-divergence", "Content-block siblings redeclaring a library name",
      sci("name", "block-copy"), "census", clean=r"^block-copy: 0 strong, 0 medium"),
    g("sibling-hypothesis", "Hypotheses that a sibling block proves (advisory)",
      sci("restatement", "sibling-hypothesis"), "census", clean=r"^sibling-hypothesis: 0 candidates"),
    g("lean-ref", "Names of Lean declarations outside Lean (block lean.ref, glossary, schema, tags) resolve",
      [PY, S + "lean-ref-check.py"], "census", clean=r"^block\s+\d+\s+\d+\s+\d+\s+\d+\s+\d+\s+0\s",
      because="owner 2026-12-03, issue #11069 option A; was only run by site-step.sh"),
    g("dead-lean-pointer", "Content-block .lean pointing at a missing library file",
      [PY, S + "dead-lean-pointer-audit.py"], "census", clean=r"actionable mentions: 0\b"),
    g("root-coverage", "Library modules the QOU root does not import",
      [PY, S + "lean-root-coverage-audit.py"], "warn"),
    # ── need a built library ──────────────────────────────────────────────────
    g("duplicate-fqn", "Fully-qualified names declared twice (verified against oleans)",
      [PY, S + "lean-duplicate-fqn-audit.py", "--verify", "--check-baseline"], "strict", needs="LEAN_PATH"),
    g("olean-staleness", "Modules whose olean is older than the source",
      [PY, S + "lean-olean-staleness-audit.py", "--strict"], "warn", needs="LEAN_PATH"),
    g("proved-result-print-axioms", "#print axioms on every proved-here declaration (only propext, Classical.choice, Quot.sound allowed)",
      [PY, S + "proved-result-axiom-audit.py", "--print-axioms"], "warn", needs="LEAN_PATH"),
]


def could_not_start(code: int, out: str) -> bool:
    tail = out[-2000:]
    return code == 127 or (code != 0 and ("ModuleNotFoundError" in tail or "usage:" in tail
                                          or "No such file or directory" in tail and "Traceback" not in tail))


def run_gate(gate: dict) -> dict:
    base = dict(gate=gate["id"], title=gate["title"], mode=gate["mode"], because=gate["because"],
                command=" ".join(gate["cmd"]))
    if gate["needs"] and not os.environ.get(gate["needs"]):
        return dict(base, verdict="unknown", reason=f"needs {gate['needs']} (a built Lean library)",
                    seconds=0.0, exit_code=None, output_sha256="", output_head="")
    t0 = time.time()
    try:
        p = subprocess.run(gate["cmd"], cwd=ROOT, capture_output=True, text=True, timeout=600)
        code, out = p.returncode, p.stdout + p.stderr
    except subprocess.TimeoutExpired:
        code, out = None, "timed out after 600 s"
    if code is None or could_not_start(code, out):
        verdict, reason = "unknown", f"could not run (exit {code})"
    elif gate["mode"] == "strict":
        verdict, reason = ("fail", f"ratchet exited {code}") if code else ("pass", "")
    elif gate["mode"] == "warn":
        verdict, reason = ("warn", f"detector exited {code}: findings") if code else ("pass", "")
    else:
        clean = gate["clean"] and re.search(gate["clean"], out.strip() or "", re.M)
        clean = clean or (gate["clean"] == r"^\s*$" and not out.strip())
        verdict, reason = ("pass", "") if clean else ("warn", "census: read the findings")
    tail = [l for l in out.splitlines() if l.strip()]
    head = tail[-gate["lines"]:] if gate["mode"] != "census" else tail[: gate["lines"]]
    return dict(base, verdict=verdict, reason=reason, exit_code=code, seconds=round(time.time() - t0, 1),
                output_sha256=hashlib.sha256(out.encode()).hexdigest(), output_head="\n".join(head))


def emit(res: dict) -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    (OUT / f"{res['gate']}.json").write_text(json.dumps(
        {"$schema": "qou-lean-qa/v1", **res, "counts": {res["verdict"]: 1}}, indent=2, ensure_ascii=False) + "\n")
    mark = {"pass": "✓", "warn": "!", "fail": "✗", "unknown": "?"}[res["verdict"]]
    print(f"{mark} {res['gate']:<28} {res['verdict']:<8} {res['seconds']:>6}s  {res['reason']}")


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("--list", action="store_true")
    ap.add_argument("--gate", action="append")
    ap.add_argument("--fast", action="store_true", help="strict ratchets only (pre-commit)")
    ap.add_argument("--all", action="store_true")
    a = ap.parse_args()
    if a.list:
        for x in GATES:
            print(f"{x['id']:<28} {x['mode']:<7} {x['title']}")
        return 0
    if a.gate:
        sel = [x for x in GATES if x["id"] in a.gate]
    elif a.fast:
        sel = [x for x in GATES if x["mode"] == "strict" and not x["needs"]]
    elif a.all:
        sel = GATES
    else:
        ap.error("give --list, --gate, --fast or --all")
    before = subprocess.run(["git", "status", "--porcelain", "--untracked-files=no"], cwd=ROOT,
                            capture_output=True, text=True).stdout
    fails = 0
    for x in sel:
        r = run_gate(x)
        emit(r)
        fails += r["verdict"] == "fail"
    # Leave the tree as found: put back any tracked file an audit rewrote.
    after = subprocess.run(["git", "diff", "--name-only"], cwd=ROOT, capture_output=True, text=True).stdout
    for f in after.split():
        if f not in before:
            subprocess.run(["git", "checkout", "-q", "--", f], cwd=ROOT)
    print(f"lean-qa: {len(sel)} gate(s), {fails} failed; records in {OUT.relative_to(ROOT)}/")
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
