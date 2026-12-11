#!/usr/bin/env python3
"""Per-theorem strangler for QOU/Transcendental/ (analysis and transcendence together).

Owner, 2026-12-04 (Carl):
  "i want transcendal results leaned up and their lean proofs strangled
   individually. take 'algebraic looking' proofs."
  "each thing in transcendal should reduce to one single transcendal statement...
   most should be restated in surreal/qou/q-tower algebraically/formally until
   archimedan functor. what lives on which side?"
  "where is analysis strangulation... lots of overlap w/ transcendental?"

`transcendental-boundary-audit.py` only counts analytic API used OUTSIDE
QOU/Transcendental/. Inside, every module is transcendental by definition, so
that gate says nothing about how much of each proof is really analytic. This
script looks inside, one declaration at a time.

There is one debt vocabulary for analysis and transcendence; an analytic step
counts whether or not a transcendental number appears in it:

  transcendental  exp, log, π, sin/cos/…, Γ, rpow, cpow, dilog, Clausen, …
  limit           Tendsto, nhds, atTop, limUnder, CauchySeq, HasSum, tsum, ∑',
                  Summable, Multipliable, HasProd
  calculus        deriv, HasDerivAt, Differentiable, ∫, integral, MeasureTheory,
                  AnalyticAt, holomorphy (DifferentiableOn ℂ)
  completion      Real.sqrt, √, sSup, iSup, LUB, CompleteSpace, NormedAlgebra ℂ
  topology        Continuous, ContinuousOn, IsCompact, Metric, ‖x‖ < 1

Every theorem/lemma gets one side:

  algebraic       neither statement nor proof uses a debt class. It belongs in
                  Core (over a commutative ring where the statement allows).
                  `carrier` records whether it still names ℝ/ℂ as its ring.
  analytic-proof  algebraic statement, analytic proof. Either the statement has
                  an algebraic proof (strangle it), or it is the archimedean
                  step itself.
  archimedean     the statement uses a debt class. This is transcendental
                  content; the target is ONE per module (the archimedean
                  functor step), every other line algebraic, in Core.

Per-module debt = algebraic + analytic-proof + max(archimedean - 1, 0).
`--check` warns when a module's debt grows past the baseline or a new module
starts with debt; the ratchet only drains (owner: warn-only, only the KG
JSON-LD gate is red).

Heuristic, by text: a hit is a candidate to read, not a verdict. Section
`variable` binders are not attributed to declarations; an `algebraic`
declaration in a module whose `variable` lines carry analytic structure is
marked `ctx`.

Modes
  (default)        summary counts
  --json PATH      write the full per-declaration inventory
  --table PATH     write the markdown per-module table
  --triage PATH    write the convenience/genuine split of analytic-proof theorems
  --write          write the baseline docs/audits/transcendental-per-theorem-baseline.json
Each module names its one archimedean statement in its docstring:
  Archimedean step: T1 <decl>   divided-power index continuation (Bohr–Mollerup)
  Archimedean step: T2 <decl>   integer-index tower summed at a point, with a rate
  Archimedean step: T3 <decl>   geometric or measure step
The count of modules that name it is reported; it should only grow.

Layout target (owner card 2026-12-04): QOU/Transcendental/Realisation/ holds the real place
(located cuts over ℚ have one real point); QOU/Transcendental/Bridges/ holds one naming
bridge per Mathlib function (exp, log, π, Γ, ζ, Li_s, θ, Φ_b, …) and is its own sub-KG:
`--check` also flags any import of a Bridges module from outside Bridges (the root excepted).

  --check          compare debt per module against the baseline (exit 1 on growth)
  --shrink         lower each baseline entry to the module's current debt (never raises one);
                   admissions of modules that reach 0 are dropped with them
  --admit-moved --base REV --bean ID
                   admit debt that came in from REV (normally origin/main), tracked by drain
                   bean ID (owner card 2026-12-11, "Admit, tracked"). A module's entry is
                   raised to its current debt only when that debt is <= the module's debt in
                   the merge-base tree of HEAD and REV: main's own debt is admitted, growth on
                   this branch never is. Each admitted module is recorded under "admitted"
                   with the bean, the merge-base and the debt admitted. Refused modules are
                   listed and stay GREW.
  --selftest       check the admission rule on fixed cases
"""
from __future__ import annotations
import json, re, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LEAN = ROOT / "folio/quantum-observable-universe/lean"
TRANS = LEAN / "QOU/Transcendental"
BASELINE = ROOT / "docs/audits/transcendental-per-theorem-baseline.json"

DEBT = {
    "transcendental": r"\bReal\.(exp|log|pi|cos|sin|tan|arctan|arcsin|arccos|cosh|sinh|tanh|Gamma|logb)\b"
        r"|\bComplex\.(exp|log|cos|sin|cpow|Gamma)\b|\bReal\.rpow\b|\bcpow\b|\brexp\b|\bdilog\b|\bClausen\b"
        r"|\bComplex\.arg\b|(?<=[\w)])\.arg\b|\barg_\w+|\bComplex\.abs\b"
        r"|\bLobachevsky\b|\bNormedSpace\.exp\b|\briemannZeta\b|\bpolylog\b|\bcLiTwo\b|\bGamma\b"
        r"|\bReal\.(exp|log|sin|cos|sinh|cosh|tan|pi)_\w+|\bexp_\w+|\blog_\w+|\bsin_\w+|\bcos_\w+"
        r"|\bpi_(pos|ne_zero|nonneg|gt_\w+|lt_\w+|div_\w+|le_\w+)\b"
        r"|\b(?:Real\.|Complex\.|NNReal\.)?(?:rpow|cpow)_\w+"
        r"|\^\s*\(\(?[^()\n]*:\s*[ℝℂ]\)",
    "limit": r"\bTendsto\b|\bnhds\b|\batTop\b|\blimUnder\b|\bCauchySeq\b|\bHasSum\b|\btsum\b|∑'|∏'"
        r"|\bSummable\b|\bMultipliable\b|\bHasProd\b|\bsummable_\w+|\btendsto_\w+|\bhasSum_\w+|\bFilter\.\w+",
    "calculus": r"\bderiv\b|\bHasDerivAt\b|\bHasDerivWithinAt\b|\bDifferentiable\w*|\bintervalIntegral\b|∫"
        r"|\bintegral_\w+|\bMeasureTheory\b|\bAnalyticAt\b|\bAnalyticOn\w*|\bHasFPowerSeries\w*|\biteratedDeriv\b"
        r"|\bderiv_\w+|\bhasDerivAt_\w+|\bHasFDerivAt\w*|\bHasFDerivWithinAt\b|\bfderiv\w*|\bhasFDerivAt_\w+|→L\[",
    "completion": r"\bReal\.sqrt\b|√|\bNNReal\.sqrt\b|\bsSup\b|\bsInf\b|\biSup\b|\biInf\b|⨆|⨅|\bIsLUB\b"
        r"|\bexists_isLUB\b|\bCompleteSpace\b|\bNormedAlgebra\s+ℂ|\bsqrt_\w+",
    "topology": r"\bdist\b|\bnndist\b|\bedist\b|\bdist_\w+|\bEuclideanGeometry\.\w+|\bEuclideanSpace\b"
        r"|\bLinearIsometry\w*|\bIsometry\w*|\bIsometryEquiv\b|\bContinuous\w*|\bIsCompact\b|\bMetric\.\w+|\bIsOpen\b|\bIsClosed\b|\bcontinuous_\w+"
        r"|‖[^‖\n]{1,40}‖\s*<\s*1\b",
}
RX = {k: re.compile(v) for k, v in DEBT.items()}
OPEN_REAL = re.compile(r"^\s*open\b[^\n]*\b(?:Real|Complex)\b", re.M)
BARE_PI = re.compile(r"(?<![\w.])π(?![\w])")
# Under `open Real` / `open Complex` the functions are written bare: `sin θ`, `cos (π / m)`,
# `exp x`. Counted only in a module that opens the namespace.
BARE_TRIG = re.compile(r"(?<![\w.'])(?:sin|cos|tan|exp|log|arctan|arcsin|arccos|sinh|cosh|tanh|sqrt)(?![\w'₀-₉])")
CARRIER = re.compile(r"ℝ|ℂ|\bReal\b|\bComplex\b")
DECL = re.compile(
    r"^(?:@\[[^\]]*\]\s*)*(?:(?:private|protected|noncomputable|nonrec|partial|unsafe)\s+)*"
    r"(theorem|lemma|def|abbrev|instance|structure|class|inductive|axiom|opaque)\b\s*([^\s:({\[]*)",
    re.M)
STOP = re.compile(r"^(?:end\b|namespace\b|section\b|open\b|variable\b|set_option\b|#|attribute\b|noncomputable section|omit\b|include\b|unseal\b|suppress_compilation\b)", re.M)
# Module docstring marker naming the one archimedean statement and its primitive:
#   T1  divided-power index continuation (γ_a = x^a/Γ(a+1) from a ∈ ℕ to a ∈ ℂ; Bohr–Mollerup)
#   T2  evaluation of an integer-index divided-power tower Σ c_n γ_n(x) at a point, with a rate
#   T3  geometric or measure step (volume as an integral, Čech ≅ singular, moment determinacy)
MARKER = re.compile(r"Archimedean step:\s*(T[123])\s+`?([\w.'₀-₉]+)`?")
VARIABLE = re.compile(r"^variable\b[^\n]*(?:\n[ \t]+[^\n]*)*", re.M)


def strip_comments(src: str) -> str:
    out, i, depth, n = [], 0, 0, len(src)
    while i < n:
        if src.startswith("/-", i):
            depth += 1; i += 2; continue
        if depth and src.startswith("-/", i):
            depth -= 1; i += 2; continue
        if depth:
            if src[i] == "\n": out.append("\n")
            i += 1; continue
        if src.startswith("--", i):
            j = src.find("\n", i); i = n if j < 0 else j; continue
        if src[i] == '"':
            j = i + 1
            while j < n and src[j] != '"':
                j += 2 if src[j] == "\\" else 1
            out.append('""'); i = j + 1; continue
        out.append(src[i]); i += 1
    return "".join(out)


def debts(text: str, open_real: bool) -> list[str]:
    cls = {k for k, rx in RX.items() if rx.search(text)}
    if open_real and (BARE_PI.search(text) or BARE_TRIG.search(text)):
        cls.add("transcendental")
    return sorted(cls)


LET_BINDER = re.compile(r"\b(?:let|letI|haveI)\s+[^;:=]*(?::[^;=]*)?$")


def split_statement(body: str) -> tuple[str, str]:
    """Statement = text before the first top-level `:=` (or `where` / `|` arm)."""
    depth = 0
    for i, ch in enumerate(body):
        if ch in "([{⟨": depth += 1
        elif ch in ")]}⟩": depth = max(depth - 1, 0)
        elif depth == 0 and body.startswith(":=", i):
            if LET_BINDER.search(body[:i].rsplit("\n", 1)[-1]):
                continue  # `letI t := …` inside the statement, not the proof's `:=`
            return body[:i], body[i + 2:]
        elif depth == 0 and body.startswith("\n  |", i):
            return body[:i], body[i:]
    return body, ""


def _defrx(names: set[str]) -> re.Pattern | None:
    return re.compile(r"(?<![\w.])(?:\w+\.)*(" + "|".join(map(re.escape, sorted(names, key=len, reverse=True)))
                      + r")(?![\w'])") if names else None


def _nameable(short: str) -> bool:
    # >= 4 chars, or a short name that cannot be an ordinary bound variable (dH, Cl₂, Li3).
    return len(short) >= 4 or (len(short) >= 2 and bool(re.search(r"[A-Z0-9₀-₉]", short)))


def analytic_def_names() -> set[str]:
    """Short names of definitions inside the boundary whose statement or body is analytic,
    closed transitively (Lob := Cl₂ …, BlochWigner_lob uses Lob). A statement that names
    one is analytic through the definition."""
    files = sorted(TRANS.rglob("*.lean"))
    names: set[str] = set()
    while True:
        defrx, grown = _defrx(names), set(names)
        for p in files:
            for d in scan_module(p, defrx)["decls"]:
                short = d["name"].split(".")[-1]
                if d["side"] == "def-analytic" and _nameable(short):
                    grown.add(short)
        if grown == names:
            return names
        names = grown


# Names bound locally in a declaration: binder groups `(hA hB : …)`, `{x}`, `[inst : …]`,
# `∀ x y,` / `∃ x,` / `fun x =>`, and tactic introductions (`intro hA`, `obtain ⟨hA, hB⟩`,
# `have hA :`, `let x :=`, `rcases … with ⟨…⟩`). A via-definition match on one of these is a
# local name that happens to spell an analytic definition (hA vs HoefsmitOrth42.hA), not a use.
BINDER_GROUP = re.compile(r"[({\[⦃]\s*([^:(){}\[\]⦃⦄\n]+?)\s*:")
BINDER_QUANT = re.compile(r"(?:∀|∃!?|fun|λ)\s+([^,:=⟨⟩\n]+?)\s*(?:,|:|=>|↦)")
BINDER_TACTIC = re.compile(r"\b(?:intro|intros|rintro|obtain|rcases|have|let|set|generalize|with)\s+([^:=\n]+)")
IDENT = re.compile(r"[^\s⟨⟩(),|@_]+[^\s⟨⟩(),|]*")


def bound_names(text: str) -> set[str]:
    out: set[str] = set()
    for rx in (BINDER_GROUP, BINDER_QUANT, BINDER_TACTIC):
        for m in rx.finditer(text):
            out.update(IDENT.findall(m.group(1)))
    return out


def uses_definition(text: str, defrx: re.Pattern, bound: set[str]) -> bool:
    """True when `text` names an analytic definition other than a locally bound name."""
    for m in defrx.finditer(text):
        if "." in m.group(0) or m.group(1) not in bound:
            return True
    return False


def analytic_short_defs(defrx: re.Pattern | None) -> dict[str, set[str]]:
    """{module: 2-3 character all-lowercase analytic definitions it makes} (`sk`, `mu`, `phi`).
    `_nameable` leaves these out because they look like bound variables; they count only in the
    defining module and its direct importers, and only where the statement does not bind them."""
    short: dict[str, set[str]] = {}
    for p in sorted(TRANS.rglob("*.lean")):
        rel = p.relative_to(LEAN).as_posix()
        for d in scan_module(p, defrx)["decls"]:
            n = d["name"].split(".")[-1]
            if d["side"] == "def-analytic" and 2 <= len(n) < 4 and not _nameable(n):
                short.setdefault(rel, set()).add(n)
    return short


IMPORT_T = re.compile(r"^import\s+(QOU\.Transcendental\.[\w.']+)", re.M)


def short_rx(rel: str, raw: str, short: dict[str, set[str]]) -> re.Pattern | None:
    names = set(short.get(rel, ()))
    for m in IMPORT_T.findall(raw):
        names |= short.get(m.replace(".", "/") + ".lean", set())
    if not names:
        return None
    return re.compile(r"(?<![\w.'])(?:\w+\.)*(" + "|".join(map(re.escape, sorted(names, key=len, reverse=True)))
                      + r")(?![\w'₀-₉])")


def bound_in(stmt: str, name: str) -> bool:
    """`name` is a binder of the statement (a hypothesis or variable), not the definition."""
    n = re.escape(name) + r"(?![\w'₀-₉])"
    ids = r"(?:[\w'₀-₉]+\s+)*"
    return bool(re.search(r"[(\[{⦃]\s*" + ids + n + r"(?:\s+[\w'₀-₉]+)*\s*:", stmt)
                or re.search(r"(?:∀|∃|fun|λ)\s*" + ids + n, stmt))


def scan_module(p: Path, defrx: re.Pattern | None = None, shortrx: re.Pattern | None = None) -> dict:
    raw = p.read_text(encoding="utf-8", errors="replace")
    marks = [dict(primitive=m.group(1), decl=m.group(2)) for m in MARKER.finditer(raw)]
    code = strip_comments(raw)
    code = re.sub(r"^import\s+[^\n]*$", "", code, flags=re.M)
    open_real = bool(OPEN_REAL.search(code))
    ctx = any(debts(v.group(0), open_real) for v in VARIABLE.finditer(code))
    starts = [(m.start(), m.group(1), m.group(2)) for m in DECL.finditer(code)]
    stops = [m.start() for m in STOP.finditer(code)]
    decls = []
    for idx, (s, kind, name) in enumerate(starts):
        nxt = starts[idx + 1][0] if idx + 1 < len(starts) else len(code)
        nxt = min([nxt] + [t for t in stops if s < t < nxt])
        body = code[s:nxt]
        stmt, proof = split_statement(body)
        sd, pd = debts(stmt, open_real), debts(proof, open_real)
        bound = bound_names(body) if defrx is not None else set()
        if defrx is not None and not sd and uses_definition(stmt, defrx, bound):
            sd = ["via-definition"]
        if defrx is not None and kind not in ("theorem", "lemma") and not pd and uses_definition(proof, defrx, bound):
            pd = ["via-definition"]
        if shortrx is not None and not sd and any(not bound_in(stmt, m.group(1)) for m in shortrx.finditer(stmt)):
            sd = ["via-definition"]
        line = code.count("\n", 0, s) + 1
        if kind in ("theorem", "lemma"):
            side = "archimedean" if sd else ("analytic-proof" if pd else "algebraic")
        else:
            side = "def-analytic" if (sd or pd) else "def-algebraic"
        d = dict(name=name, kind=kind, line=line, side=side, statement=sd, proof=sorted(set(pd) - set(sd)))
        if side == "algebraic":
            d["carrier"] = bool(CARRIER.search(stmt))
            if ctx: d["ctx"] = True
        decls.append(d)
    return dict(decls=decls, ctx=ctx, archimedean_step=marks)


def tally(mod: dict) -> dict:
    c = {k: 0 for k in ("algebraic", "algebraic_real", "analytic_proof", "archimedean", "defs_analytic", "defs_algebraic")}
    for d in mod["decls"]:
        s = d["side"]
        if s == "algebraic":
            c["algebraic"] += 1; c["algebraic_real"] += d.get("carrier", False)
        elif s == "analytic-proof": c["analytic_proof"] += 1
        elif s == "archimedean": c["archimedean"] += 1
        elif s == "def-analytic": c["defs_analytic"] += 1
        else: c["defs_algebraic"] += 1
    c["tagged"] = int(bool(mod.get("archimedean_step")))
    c["debt"] = c["algebraic"] + c["analytic_proof"] + max(c["archimedean"] - 1, 0)
    return c


def scan_all() -> dict:
    """Scan QOU/Transcendental/ under the current LEAN root (see `scan_tree`)."""
    defrx = _defrx(analytic_def_names())
    short = analytic_short_defs(defrx)
    out = {}
    for p in sorted(TRANS.rglob("*.lean")):
        rel = p.relative_to(LEAN).as_posix()
        out[rel] = scan_module(p, defrx, short_rx(rel, p.read_text(encoding="utf-8", errors="replace"), short))
    return out


# Triage of `analytic-proof` theorems (owner 2026-12-04: "laziness?").
# Convenience: the proof leans on ℝ/ℂ only for signs, square roots, exp/log inverse
# identities or bundled continuous-linear-map structure; an algebraic proof is expected.
# Genuine: the proof uses a limit, derivative, integral, compactness/openness, a complete
# space or a power series; the first such token is reported as its analytic lemma.
GENUINE = re.compile(r"\bTendsto\b|\bnhds\b|\batTop\b|\bFilter\.\w+|\bHasDerivAt\w*|\bhasDerivAt_\w+|\bderiv\w*"
    r"|∫|\bintervalIntegral\b|\bintegral_\w+|\bMeasureTheory\b|\bAnalyticAt\b|\bAnalyticOn\w*|\bHasFPowerSeries\w*"
    r"|\bIsCompact\b|\bIsOpen\b|\bIsClosed\b|\bMetric\.\w+|∑'|∏'|\btsum\b|\bHasSum\b|\bSummable\b|\bsummable_\w+"
    r"|\bCompleteSpace\b|\bCauchySeq\b|\bDifferentiable\w*|\bContinuousOn\b|\bContinuousAt\b|\bcontinuous_\w+|\bContinuous\b"
    r"|\bintermediate_value\w*|\bIsAlgClosed\b|\bComplex\.exists_root\b|\bTranscendental\b|\blimUnder\b")


def triage(inv: dict) -> list[dict]:
    rows = []
    for f, m in inv.items():
        code = strip_comments((LEAN / f).read_text(encoding="utf-8", errors="replace"))
        lines = code.split("\n")
        decls = m["decls"]
        for i, d in enumerate(decls):
            if d["side"] != "analytic-proof":
                continue
            end = decls[i + 1]["line"] - 1 if i + 1 < len(decls) else len(lines)
            text = "\n".join(lines[d["line"] - 1:end])
            _, proof = split_statement(text)
            g = GENUINE.search(proof)
            rows.append(dict(module=f, name=d["name"], line=d["line"],
                             kind="genuine" if g else "convenience",
                             lemma=g.group(0) if g else ", ".join(sorted({x.group(0) for rx in RX.values() for x in rx.finditer(proof)})[:4])))
    return rows


def write_triage(path: str, inv: dict) -> None:
    rows = triage(inv)
    gen = [r for r in rows if r["kind"] == "genuine"]
    con = [r for r in rows if r["kind"] == "convenience"]
    lem = {}
    for r in gen: lem[r["lemma"]] = lem.get(r["lemma"], 0) + 1
    L = ["# Algebraic statements with analytic proofs: triage", "",
         "Generated by `scripts/transcendental-per-theorem-audit.py --triage`. Statements that name an",
         "analytic definition are already counted as archimedean (`via-definition`) and are not here.", "",
         f"- convenience (signs, √, exp/log inverses, bundled maps; re-prove algebraically): {len(con)}",
         f"- genuine (a limit, derivative, integral, compactness, completeness or series): {len(gen)}", "",
         "## Analytic lemma used by the genuine ones", "", "| first analytic token | theorems |", "|---|---:|"]
    for k, v in sorted(lem.items(), key=lambda x: -x[1]):
        L.append(f"| `{k}` | {v} |")
    L += ["", "## Convenience (quickest wins first: fewest analytic tokens)", "", "| module | theorem | tokens |", "|---|---|---|"]
    for r in sorted(con, key=lambda r: (r["lemma"].count(",") , r["module"])):
        L.append(f"| `{r['module'].removeprefix('QOU/Transcendental/')}:{r['line']}` | `{r['name']}` | {r['lemma']} |")
    L += ["", "## Genuine", "", "| module | theorem | analytic lemma |", "|---|---|---|"]
    for r in sorted(gen, key=lambda r: r["module"]):
        L.append(f"| `{r['module'].removeprefix('QOU/Transcendental/')}:{r['line']}` | `{r['name']}` | `{r['lemma']}` |")
    Path(path).write_text("\n".join(L) + "\n")
    print(f"wrote {path}: convenience {len(con)}, genuine {len(gen)}")


# Tiny-Transcendental layout (owner card 2026-12-04, "Build it with a swarm"; folders and sub-KG
# isolation, owner 20:35Z): the real place once in Realisation/, one naming bridge per
# Mathlib function in Bridges/ (its own sub-KG), split by family (owner 20:47Z):
# Bridges/Periods/, Bridges/Exponential/, Bridges/Gamma/, Bridges/Liouville/. A Bridges module is imported only by another
# Bridges module or by the root; everything else states results on cuts.
REALISATION = "QOU/Transcendental/Realisation/"
BRIDGES = "QOU/Transcendental/Bridges/"


def bridge_leaks() -> list[tuple[str, str]]:
    """(importer, bridge module) pairs that cross into the Bridges sub-KG from outside."""
    leaks = []
    rx = re.compile(r"^import\s+(QOU\.Transcendental\.Bridges\.[\w.']+)", re.M)
    for p in sorted(LEAN.rglob("*.lean")):
        rel = p.relative_to(LEAN).as_posix()
        if rel.startswith(".lake/") or rel.startswith(BRIDGES) or rel == "QOU.lean":
            continue
        for m in rx.findall(p.read_text(encoding="utf-8", errors="replace")):
            leaks.append((rel, m))
    return leaks


def write_table(path: str, inv: dict) -> None:
    rows = {f: tally(m) for f, m in inv.items()}
    tot = {k: sum(r[k] for r in rows.values()) for k in next(iter(rows.values()))}
    one = sum(1 for r in rows.values() if r["debt"] == 0 and r["archimedean"] <= 1)
    L = ["# Transcendental per-theorem strangler: inventory", "",
         "Generated by `scripts/transcendental-per-theorem-audit.py --table`. One row per module of",
         "`QOU/Transcendental/`. A theorem is *algebraic* when neither its statement nor its proof",
         "uses analysis or a transcendental function (it belongs in Core), *analytic-proof* when only",
         "the proof does, *archimedean* when the statement does. Target per module: debt 0, one",
         "archimedean statement. Text heuristic: a row is a candidate to read, not a verdict.", "",
         "## Totals", "",
         f"- modules: {len(rows)}; already at target (debt 0, ≤ 1 archimedean): {one}",
         f"- theorems: algebraic {tot['algebraic']} (of which naming ℝ/ℂ {tot['algebraic_real']}),"
         f" analytic-proof {tot['analytic_proof']}, archimedean {tot['archimedean']}",
         f"- definitions: analytic {tot['defs_analytic']}, algebraic {tot['defs_algebraic']}",
         f"- total debt: {tot['debt']}",
         f"- modules naming their archimedean step (`Archimedean step: T1|T2|T3 <decl>`): {tot['tagged']}", "",
         "## By directory", "", "| directory | modules | algebraic | analytic-proof | archimedean | debt |",
         "|---|---:|---:|---:|---:|---:|"]
    dirs = {}
    for f, r in rows.items():
        d = f.split("/")[2] if f.count("/") > 2 else "."
        a = dirs.setdefault(d, dict(n=0, algebraic=0, analytic_proof=0, archimedean=0, debt=0))
        a["n"] += 1
        for k in ("algebraic", "analytic_proof", "archimedean", "debt"): a[k] += r[k]
    for d, a in sorted(dirs.items(), key=lambda x: -x[1]["debt"]):
        L.append(f"| `{d}` | {a['n']} | {a['algebraic']} | {a['analytic_proof']} | {a['archimedean']} | {a['debt']} |")
    L += ["", "## Modules by debt", "",
          "| module | algebraic (ℝ/ℂ) | analytic-proof | archimedean | debt |", "|---|---:|---:|---:|---:|"]
    for f, r in sorted(rows.items(), key=lambda x: (-x[1]["debt"], x[0])):
        L.append(f"| `{f.removeprefix('QOU/Transcendental/')}` | {r['algebraic']} ({r['algebraic_real']}) |"
                 f" {r['analytic_proof']} | {r['archimedean']} | {r['debt']} |")
    Path(path).write_text("\n".join(L) + "\n")
    print(f"wrote {path}")


LEAN_REL = LEAN.relative_to(ROOT).as_posix()


def scan_tree(rev: str) -> dict:
    """Per-module debt of QOU/Transcendental/ as committed at git revision `rev` (read-only:
    `git archive` into a temporary directory, then the same scan with LEAN pointed there)."""
    import subprocess, tarfile, tempfile, io
    global LEAN, TRANS
    blob = subprocess.run(["git", "archive", "--format=tar", rev, f"{LEAN_REL}/QOU/Transcendental"],
                          cwd=ROOT, capture_output=True, check=True).stdout
    saved = (LEAN, TRANS)
    with tempfile.TemporaryDirectory() as tmp:
        with tarfile.open(fileobj=io.BytesIO(blob)) as tf:
            tf.extractall(tmp, filter="data")
        LEAN = Path(tmp) / LEAN_REL
        TRANS = LEAN / "QOU/Transcendental"
        try:
            inv = scan_all()
        finally:
            LEAN, TRANS = saved
    return module_debt(inv)


def module_debt(inv: dict) -> dict:
    # Realisation/ and Bridges/ are the designed transcendental surface: listed, not counted as debt.
    return {f: (0 if f.startswith((REALISATION, BRIDGES)) else tally(m)["debt"]) for f, m in inv.items()}


def plan_admission(current: dict, baseline: dict, at_base: dict) -> tuple[dict, list]:
    """Owner card 2026-12-11 ("Admit, tracked"). For each module over its baseline: admit it at
    its current debt when that is <= its debt at the merge base (the debt came from main);
    refuse it otherwise (this branch grew it). Returns ({module: debt to admit}, [(module,
    baseline, current, at_base)] refused)."""
    admit, refused = {}, []
    for f, v in sorted(current.items()):
        b = baseline.get(f, 0)
        if v <= b:
            continue
        if v <= at_base.get(f, 0):
            admit[f] = v
        else:
            refused.append((f, b, v, at_base.get(f, 0)))
    return admit, refused


def write_baseline(data: dict) -> None:
    data["debt"] = {f: v for f, v in sorted(data["debt"].items()) if v}
    adm = {f: a for f, a in sorted(data.get("admitted", {}).items()) if f in data["debt"] and a.get("units", 0) > 0}
    if adm:
        data["admitted"] = adm
    else:
        data.pop("admitted", None)
    BASELINE.write_text(json.dumps(data, indent=1, ensure_ascii=False) + "\n")


def admit_moved(debt: dict) -> int:
    import subprocess
    def arg(flag):
        if flag not in sys.argv or sys.argv.index(flag) + 1 >= len(sys.argv):
            print(f"refused: --admit-moved needs {flag}"); sys.exit(2)
        return sys.argv[sys.argv.index(flag) + 1]
    base_rev, bean = arg("--base"), arg("--bean")
    if not re.fullmatch(r"qou-[0-9a-z]{4}", bean) or not list((ROOT / "beans/defs").glob(f"{bean}--*.md")):
        print(f"refused: no drain bean beans/defs/{bean}--*.md"); return 2
    mb = subprocess.run(["git", "merge-base", "HEAD", base_rev], cwd=ROOT, capture_output=True, text=True)
    if mb.returncode:
        print(f"refused: no merge base of HEAD and {base_rev} (UNKNOWN; deepen the fetch)"); return 3
    mb = mb.stdout.strip()
    at_base = scan_tree(mb)
    data = json.loads(BASELINE.read_text())
    admit, refused = plan_admission(debt, data["debt"], at_base)
    adm = data.setdefault("admitted", {})
    units = 0
    for f, v in admit.items():
        added = v - data["debt"].get(f, 0)
        units += added
        adm[f] = {"bean": bean, "base": mb[:11], "units": adm.get(f, {}).get("units", 0) + added}
        data["debt"][f] = v
    write_baseline(data)
    for f, b, v, a in refused:
        print(f"REFUSED {f}  {b} -> {v}  (merge base {mb[:11]} has {a}: grown on this branch, drain it)")
    print(f"admitted {len(admit)} modules / {units} units from merge base {mb[:11]} of HEAD and "
          f"{base_rev}, tracked by {bean}; refused {len(refused)}")
    return 1 if refused else 0


def selftest() -> int:
    cases = [
        # (current, baseline, at merge base) -> (admitted, refused modules)
        ({"a": 3}, {}, {"a": 3}, {"a": 3}, []),          # came in from main unchanged
        ({"a": 2}, {}, {"a": 3}, {"a": 2}, []),          # main's debt, partly drained here
        ({"a": 4}, {}, {"a": 3}, {}, ["a"]),             # grown on this branch past main
        ({"a": 9}, {"a": 7}, {"a": 7}, {}, ["a"]),       # baseline module grown here
        ({"a": 5}, {"a": 5}, {"a": 8}, {}, []),          # not over baseline: untouched
        ({"a": 3}, {}, {}, {}, ["a"]),                   # new module on this branch
    ]
    bad = 0
    for k, (cur, base, mb, want_a, want_r) in enumerate(cases):
        a, r = plan_admission(cur, base, mb)
        if a != want_a or [x[0] for x in r] != want_r:
            bad += 1; print(f"FAIL case {k}: got {a} {r}, want {want_a} {want_r}")
    print(f"selftest: {len(cases) - bad}/{len(cases)} pass")
    return 1 if bad else 0


def main() -> int:
    if "--selftest" in sys.argv:
        return selftest()
    inv = scan_all()
    if "--json" in sys.argv:
        Path(sys.argv[sys.argv.index("--json") + 1]).write_text(json.dumps(inv, indent=1, ensure_ascii=False))
    if "--triage" in sys.argv:
        write_triage(sys.argv[sys.argv.index("--triage") + 1], inv)
    if "--table" in sys.argv:
        write_table(sys.argv[sys.argv.index("--table") + 1], inv)
    debt = module_debt(inv)
    if "--write" in sys.argv:
        BASELINE.parent.mkdir(parents=True, exist_ok=True)
        BASELINE.write_text(json.dumps({"schema": "transcendental-per-theorem/v1",
                                        "debt": {f: v for f, v in debt.items() if v}},
                                       indent=1, ensure_ascii=False) + "\n")
        print(f"wrote {BASELINE.relative_to(ROOT)}: {sum(debt.values())} debt in {sum(1 for v in debt.values() if v)} modules")
        return 0
    if "--admit-moved" in sys.argv:
        return admit_moved(debt)
    if "--shrink" in sys.argv:
        data = json.loads(BASELINE.read_text())
        before = sum(data["debt"].values())
        old = dict(data["debt"])
        data["debt"] = {f: min(b, debt.get(f, 0)) for f, b in old.items()}
        for f, a in data.get("admitted", {}).items():
            # A drop drains the admitted units first; the admitted list only shrinks.
            a["units"] = max(0, a["units"] - (old.get(f, 0) - data["debt"].get(f, 0)))
        write_baseline(data)
        lowered = sum(1 for f in old if data["debt"].get(f, 0) < old[f])
        print(f"shrank {BASELINE.relative_to(ROOT)}: {before} -> {sum(data['debt'].values())}"
              f" ({lowered} modules lowered; growth not absorbed, never raises an entry)")
        return 0
    if "--check" in sys.argv:
        base = json.loads(BASELINE.read_text())["debt"]
        grew = [(f, base.get(f, 0), v) for f, v in debt.items() if v > base.get(f, 0)]
        shrank = [(f, b, debt.get(f, 0)) for f, b in base.items() if debt.get(f, 0) < b]
        for f, b, v in grew: print(f"GREW   {f}  {b} -> {v}")
        for f, b, v in shrank: print(f"DRAINED {f}  {b} -> {v}  (lower the baseline)")
        leaks = bridge_leaks()
        for a, b in leaks: print(f"NEW  {a}  bridge-leak: imports {b} (Bridges/ is imported only by Bridges/ or the root)")
        print(f"per-theorem debt: {sum(debt.values())} (baseline {sum(base.values())}), grew {len(grew)}, drained {len(shrank)}, bridge leaks {len(leaks)}")
        return 1 if (grew or shrank or leaks) else 0
    t = {k: sum(tally(m)[k] for m in inv.values()) for k in tally(next(iter(inv.values())))}
    print(f"modules {len(inv)}: " + ", ".join(f"{k} {v}" for k, v in t.items()))
    return 0


if __name__ == "__main__":
    sys.exit(main())
