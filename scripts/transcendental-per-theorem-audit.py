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
  calculus        deriv, HasDerivAt, Differentiable, MDifferentiable, ∫, integral, MeasureTheory,
                  AnalyticAt, holomorphy (DifferentiableOn ℂ)
  completion      Real.sqrt, √, sSup, iSup, LUB, CompleteSpace, NormedAlgebra ℂ
  topology        Continuous, ContinuousOn, IsCompact, Metric, ‖x‖ < 1
  norm            ‖x‖, Complex.norm (the archimedean absolute value)
  (and, in `debts`) x ^ y with y bound as ℝ/ℂ: a real or complex exponent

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
  --shrink         lower each baseline entry to min(baseline, current); never absorbs growth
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
  --selftest       run the real-power / norm fixtures (positive and negative cases)

Real-exponent powers and norms (owner card 2026-12-14, "Teach the audit real powers"): a
statement with `x ^ y` where y is ℝ- or ℂ-typed (`Real.rpow`, `cpow`), or with a norm `‖·‖`,
is archimedean. `x ^ n` with n : ℕ or ℤ, a cast `(n : ℝ)` of a natural number, and `|x|`
on an ordered ring stay algebraic. A bare name a module defines itself is that module's
definition, not a same-named analytic definition elsewhere.
"""
from __future__ import annotations
import json, re, sys
from functools import lru_cache
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LEAN = ROOT / "folio/quantum-observable-universe/lean"
TRANS = LEAN / "QOU/Transcendental"
# Analytic definitions of modules that moved to the MathlibContrib package of litlfred/mathlib4
# (epic qou-tcvs): {module path in qou: [full names]}. The module left here is an import shim, so
# the scan cannot see its definitions; without this list a statement about one reads as algebraic.
MOVED_DEFS = ROOT / "scripts/data/mathlib-contrib-analytic-defs.json"
BASELINE = ROOT / "docs/audits/transcendental-per-theorem-baseline.json"

DEBT = {
    "transcendental": r"\bReal\.(exp|log|pi|cos|sin|tan|arctan|arcsin|arccos|cosh|sinh|tanh|Gamma|logb)\b"
        r"|\bComplex\.(exp|log|cos|sin|cpow|Gamma)\b|\bReal\.rpow\b|\bcpow\b|\brexp\b|\bdilog\b|\bClausen\b"
        r"|\bCircle\.exp\b|\bComplex\.arg\b|(?<=[\w)])\.arg\b|\barg_\w+|\bComplex\.abs\b"
        r"|\bLobachevsky\b|\bNormedSpace\.exp\b|\briemannZeta\b|\bpolylog\b|\bcLiTwo\b|\bGamma\b"
        r"|\bReal\.(exp|log|sin|cos|sinh|cosh|tan|pi)_\w+|\bexp_\w+|\blog_\w+|\bsin_\w+|\bcos_\w+"
        r"|\bpi_(pos|ne_zero|nonneg|gt_\w+|lt_\w+|div_\w+|le_\w+)\b"
        r"|\b(?:Real\.|Complex\.|NNReal\.)?(?:rpow|cpow)_\w+"
        r"|\^\s*\(\(?[^()\n]*:\s*[ℝℂ]\)",
    "limit": r"\bTendsto\b|\bnhds\b|\batTop\b|\blimUnder\b|\bCauchySeq\b|\bHasSum\b|\btsum\b|∑'|∏'"
        r"|\bSummable\b|\bMultipliable\b|\bHasProd\b|\bsummable_\w+|\btendsto_\w+|\bhasSum_\w+|\bFilter\.\w+"
        # the notations of `nhds` and of the filter quantifiers
        r"|𝓝|∀ᶠ|∃ᶠ",
    "calculus": r"\bderiv\b|\bHasDerivAt\b|\bHasDerivWithinAt\b|\bM?Differentiable\w*|\bintervalIntegral\b|∫"
        r"|\bintegral_\w+|\bMeasureTheory\b|\bAnalyticAt\b|\bAnalyticOn\w*|\bHasFPowerSeries\w*|\biteratedDeriv\b"
        r"|\bderiv_\w+|\bhasDerivAt_\w+|\bHasFDerivAt\w*|\bHasFDerivWithinAt\b|\bfderiv\w*|\bhasFDerivAt_\w+|→L\["
        r"|\bgaussianReal\b|\bgaussianPDF\w*|\bMeromorphic\w*|∀ᵐ"
        # measurability (root namespace in Mathlib: `Measurable`, `MeasurableSet`, `AEMeasurable`)
        r"|\bMeasurable\w*|\bAEMeasurable\b"
        # maps of class C^n, and derivatives of maps between manifolds
        r"|\bContM?Diff\w*|\bmfderiv\w*|\bIsManifold\b",
    "completion": r"\bReal\.sqrt\b|√|\bNNReal\.sqrt\b|\bsSup\b|\bsInf\b|\biSup\b|\biInf\b|⨆|⨅|\bIsLUB\b"
        r"|\bexists_isLUB\b|\bCompleteSpace\b|\bNormedAlgebra\s+ℂ|\bsqrt_\w+",
    "topology": r"\bdist\b|\bnndist\b|\bedist\b|\bdist_\w+|\bEuclideanGeometry\.\w+|\bEuclideanSpace\b"
        r"|\bIs(?:Prec|C)onnected\b|\bLinearIsometry\w*|\bIsometry\w*|\bIsometryEquiv\b|\bContinuous\w*|\bIsCompact\b|\bMetric\.\w+|\bIsOpen\b|\bIsClosed\b|\bcontinuous_\w+"
        r"|\bIsEmbedding\b|\bIsInducing\b|\bIsOpenEmbedding\b|\bIsClosedEmbedding\b|\bHomeomorph\b|≃ₜ"
        # partial homeomorphisms (charts), and the topological closure, interior, frontier and
        # density of a set (2026-12-29); `closure` is the topological one unless the module
        # opens an algebraic namespace with its own `closure` (see ALGEBRAIC_CLOSURE)
        r"|\b(?:Open)?PartialHomeomorph\b|(?<![\w.'])(?:interior|frontier)(?![\w'₀-₉])"
        r"|\bDense\b|\bDenseRange\b|\bIsClopen\b"
        r"|‖[^‖\n]{1,40}‖\s*<\s*1\b",
    # The norm is the archimedean absolute value (on ℂ it is √(re² + im²)); owner card
    # 2026-12-14 "Teach the audit real powers". `Complex.normSq` and `|x|` on an ordered
    # ring stay algebraic.
    "norm": r"‖[^‖\n]+‖|\bComplex\.norm\b|\bnorm\s*\(",
}
RX = {k: re.compile(v) for k, v in DEBT.items()}
# Open namespaces (2026-12-29). `Metric.ball`, `MeasureTheory.Integrable` and `Filter.Eventually`
# count above because their namespace is spelled; under `open Metric` / `open MeasureTheory` /
# `open Filter` the same definitions are written bare (`ball d.c d.ρ`, `Integrable f μ`), and
# count exactly as the qualified spelling would. Each list holds Mathlib definitions of that
# namespace, not lemma names. A bare name the module defines itself is its own definition.
OPEN_BARE = {
    "Metric": ("topology", ("ball", "closedBall", "sphere", "diam", "infDist", "infNndist",
                            "thickening", "cthickening", "hausdorffDist")),
    "MeasureTheory": ("calculus", ("Measure", "volume", "Integrable", "IntegrableOn", "AEStronglyMeasurable",
                                   "StronglyMeasurable", "MeasurePreserving", "IsProbabilityMeasure",
                                   "IsFiniteMeasure", "MeasureSpace", "ae", "integral", "lintegral",
                                   "MemLp", "eLpNorm")),
    "Filter": ("limit", ("Eventually", "Frequently", "EventuallyEq", "EventuallyLE", "atBot", "cofinite")),
}
OPEN_LINE = re.compile(r"^\s*open\b(?!\s+scoped\b)([^\n]*)", re.M)
# Namespaces whose own `closure` is algebraic (the subgroup / subring / … generated by a set).
ALGEBRAIC_CLOSURE = {"Subgroup", "AddSubgroup", "Submonoid", "AddSubmonoid", "Subsemigroup",
                     "AddSubsemigroup", "Subring", "Subsemiring", "Subfield", "Subalgebra",
                     "IntermediateField", "Subsemiring", "NonUnitalSubring", "StarSubalgebra"}
BARE_CLOSURE = re.compile(r"(?<![\w.'])closure(?![\w'₀-₉])")


def opened(code: str) -> set[str]:
    """The namespaces a module opens (`open A B in` included; `open scoped` gives notation only)."""
    out: set[str] = set()
    for m in OPEN_LINE.finditer(code):
        out.update(t for t in re.split(r"\s+", m.group(1).strip()) if t and t not in ("in", "hiding", "renaming"))
    return out


def open_bare_rx(opens: set[str], own: frozenset[str]) -> dict[str, re.Pattern]:
    out = {}
    for ns, (cls, names) in OPEN_BARE.items():
        if ns in opens or any(o.endswith("." + ns) for o in opens):
            ns_names = [n for n in names if n not in own]
            if ns_names:
                out[cls] = re.compile(r"(?<![\w.'])(?:" + "|".join(sorted(ns_names, key=len, reverse=True))
                                      + r")(?![\w'₀-₉])")
    if "closure" not in own and not any(o.split(".")[-1] in ALGEBRAIC_CLOSURE for o in opens):
        out["topology"] = re.compile(out["topology"].pattern + "|" + BARE_CLOSURE.pattern) \
            if "topology" in out else BARE_CLOSURE
    return out
OPEN_REAL = re.compile(r"^\s*open\b[^\n]*\b(?:Real|Complex)\b", re.M)
OPEN_FOURIER = re.compile(r"^\s*open\b[^\n]*\bFourierTransform\b", re.M)
BARE_PI = re.compile(r"(?<![\w.])π(?![\w])")
# Under `open Real` / `open Complex` the functions are written bare: `sin θ`, `cos (π / m)`,
# `exp x`. Counted only in a module that opens the namespace.
BARE_TRIG = re.compile(r"(?<![\w.'])(?:sin|cos|tan|exp|log|arctan|arcsin|arccos|sinh|cosh|tanh|sqrt)(?![\w'₀-₉])")
# Under `open FourierTransform` / `open scoped FourierTransform`, `𝓕` denotes the Fourier integral.
BARE_FOURIER = re.compile(r"(?<![\w.])𝓕(?![\w])")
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


@lru_cache(maxsize=None)  # every module is scanned once per pass of the closure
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


def debts(text: str, open_real: bool, reals: set[str] | None = None,
          open_fourier: bool = False, bare: dict[str, re.Pattern] | None = None) -> list[str]:
    cls = {k for k, rx in RX.items() if rx.search(text)}
    for k, rx in (bare or {}).items():
        if rx.search(text):
            cls.add(k)
    if open_real and (BARE_PI.search(text) or BARE_TRIG.search(text)):
        cls.add("transcendental")
    if open_fourier and BARE_FOURIER.search(text):
        cls.add("calculus")
    if reals and real_power(text, reals):
        cls.add("transcendental")
    return sorted(cls)


# Real-exponent powers (owner card 2026-12-14, "Teach the audit real powers"). `x ^ y` is
# `Real.rpow` / `Complex.cpow` exactly when the exponent is ℝ- or ℂ-typed; `x ^ n` with
# n : ℕ (or ℤ) is a ring power and stays algebraic. The exponent is read as the operand
# after `^`: a name, or a parenthesised group. It is real when the name, or a name inside
# the group, is bound as ℝ/ℂ (or a function into ℝ/ℂ) in the declaration or a `variable`
# line, or the group ascribes `: ℝ` / `: ℂ`. A group that floors or rounds back to ℕ/ℤ is
# not real.
BINDER_BODY = re.compile(r"^\s*((?:[^\s:(){}\[\]⦃⦄,]+\s+)*[^\s:(){}\[\]⦃⦄,]+)\s*:(?!=)\s*(.+?)\s*$", re.S)
# `∀ x y : ℝ,` / `∃ A : ℝ,` / `fun t : ℝ =>`, and the parenthesised `∀ (x : ℝ) (y : ℂ),`.
QUANT_BINDER = re.compile(r"(?:∀|∃!?|fun|λ)\s+((?:[^\s:,()=⟨]+\s+)*[^\s:,()=⟨]+)\s*:\s*([^,=()]+?)\s*(?:,|=>|↦)")
QUANT_GROUPS = re.compile(r"(?:∀|∃!?|fun|λ)\s*((?:[(\[{⦃][^()\[\]{}⦃⦄]*[)\]}⦄]\s*)+)")
REAL_TYPE = re.compile(r"^(?:[^→]*→\s*)*[ℝℂ]$|^(?:Real|Complex)$")
POW = re.compile(r"(?<![\^])\^(?![\^\[])\s*-?\s*")
EXP_NAME = re.compile(r"[^\W\d][\w'₀-₉]*(?:\.[\w'₀-₉]+)*")
TO_INT = re.compile(r"⌊|⌈|\btoNat\b|\bnatAbs\b|\b(?:Nat|Int)\.(?:floor|ceil)\b|\bround\b|\b(?:Finset|Fintype)\.card\b")
REAL_ASCRIBE = re.compile(r":\s*[ℝℂ]\s*\)")
APPLICATION = re.compile(r"\s*([^\W\d][\w'₀-₉.]*)\s+[(\w⟨‹]")
GROUP_OPEN, GROUP_CLOSE = "([{⦃", ")]}⦄"


def _header_groups(text: str) -> list[str]:
    """The binder groups of a declaration header, `(x y : T)` `{z : U}` `[inst : C]`, read at
    depth 0 up to the header's own `:` or `:=`. A cast `(n : ℝ)` sits inside a type or the
    conclusion, never at depth 0 before the colon, so it is not taken for a binder."""
    i, out, depth, start = 0, [], 0, 0
    while i < len(text):
        ch = text[i]
        if ch in GROUP_OPEN:
            if depth == 0: start = i
            depth += 1
        elif ch in GROUP_CLOSE:
            depth = max(depth - 1, 0)
            if depth == 0: out.append(text[start + 1:i])
        elif depth == 0 and ch == ":" :
            break
        i += 1
    return out


def typed_names(text: str, header: bool = False) -> dict[str, bool]:
    """{name: is ℝ/ℂ-valued} for the typed binders in `text`: the header groups of a
    declaration (`header`), or a `variable` line, and every ∀ / ∃ / fun binder."""
    out: dict[str, bool] = {}

    def add(names: str, typ: str) -> None:
        real = bool(REAL_TYPE.match(typ.strip()))
        for n in names.split():
            out[n] = out.get(n, real) and real  # a name bound with another type is not real

    groups = _header_groups(text) if header else []
    for q in QUANT_GROUPS.finditer(text):
        groups += re.findall(r"[(\[{⦃]([^()\[\]{}⦃⦄]*)[)\]}⦄]", q.group(1))
    for g in groups:
        m = BINDER_BODY.match(g)
        if m: add(m.group(1), m.group(2))
    for m in QUANT_BINDER.finditer(text):
        add(m.group(1), m.group(2))
    return out


def _group(text: str, i: int) -> str:
    depth = 0
    for j in range(i, len(text)):
        if text[j] == "(": depth += 1
        elif text[j] == ")":
            depth -= 1
            if depth == 0:
                return text[i:j + 1]
    return text[i:]


def real_power(text: str, reals: set[str]) -> bool:
    for m in POW.finditer(text):
        i = m.end()
        if i < len(text) and text[i] == "(":
            g = _group(text, i)
            if TO_INT.search(g):
                continue
            app = APPLICATION.match(g[1:])
            if app and app.group(1).split(".")[0] not in reals and not REAL_ASCRIBE.search(g):
                continue  # `q ^ (nOfQ x q ρ)`: an application of real arguments, its type unknown
            if REAL_ASCRIBE.search(g) or any(n.split(".")[0] in reals for n in EXP_NAME.findall(g)):
                return True
        else:
            n = EXP_NAME.match(text, i)
            if n and n.group(0).split(".")[0] in reals:
                return True
    return False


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


@lru_cache(maxsize=None)
def moved_defs() -> dict[str, list[str]]:
    return json.loads(MOVED_DEFS.read_text(encoding="utf-8")) if MOVED_DEFS.exists() else {}


def _defrx(names: set[str]) -> re.Pattern | None:
    return re.compile(r"(?<![\w.])(?:\w+\.)*(" + "|".join(map(re.escape, sorted(names, key=len, reverse=True)))
                      + r")(?![\w'])") if names else None


def _nameable(short: str) -> bool:
    # >= 4 chars, or a short name that cannot be an ordinary bound variable (dH, Cl₂, Li3).
    return len(short) >= 4 or (len(short) >= 2 and bool(re.search(r"[A-Z0-9₀-₉]", short)))


def import_closure(files: list[Path]) -> dict[str, frozenset[str]]:
    """{module: every module inside the boundary it imports, directly or not}."""
    direct: dict[str, set[str]] = {}
    for p in files:
        rel = p.relative_to(LEAN).as_posix()
        direct[rel] = {m.replace(".", "/") + ".lean" for m in IMPORT_T.findall(p.read_text(encoding="utf-8", errors="replace"))}
    out: dict[str, frozenset[str]] = {}

    def walk(rel: str) -> frozenset[str]:
        if rel in out:
            return out[rel]
        seen, todo = set(), list(direct.get(rel, ()))
        while todo:
            m = todo.pop()
            if m in seen:
                continue
            seen.add(m)
            if m in out:
                seen |= out[m]
            else:
                todo.extend(direct.get(m, ()))
        out[rel] = frozenset(seen)
        return out[rel]

    for rel in direct:
        walk(rel)
    return out


def analytic_def_names() -> tuple[set[str], Resolver]:
    """Short names of definitions inside the boundary whose statement or body is analytic,
    closed transitively (Lob := Cl₂ …, BlochWigner_lob uses Lob). A statement that names
    one is analytic through the definition. The closure also yields the full names, with
    their modules, that the `Resolver` reads short names against."""
    files = sorted(TRANS.rglob("*.lean"))
    imports = import_closure(files)
    names = {n for full_list in moved_defs().values() for n in (f.split(".")[-1] for f in full_list) if _nameable(n)}
    full: dict[str, str] = {
        f: rel
        for rel, full_list in moved_defs().items()
        for f in full_list
        if f and not f.endswith(".")
    }
    while True:
        defrx, grown, grown_full = _defrx(names), set(names), dict(full)
        res = Resolver(full, imports)
        for p in files:
            rel = p.relative_to(LEAN).as_posix()
            for d in scan_module(p, defrx, None, res, rel)["decls"]:
                short = d["name"].split(".")[-1]
                if d["side"] == "def-analytic":
                    if _nameable(short):
                        grown.add(short)
                    if d.get("full"):
                        grown_full.setdefault(d["full"], rel)
        if grown == names and grown_full == full:
            return names, res
        names, full = grown, grown_full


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


def uses_definition(text: str, defrx: re.Pattern, bound: set[str],
                    own: frozenset[str] = frozenset(), own_analytic: frozenset[str] = frozenset()) -> bool:
    """True when `text` names an analytic definition other than a locally bound name. A bare
    name the module defines itself resolves to that definition (Lean declares before use), so
    it counts only when the module's own definition is analytic: `tailTerm` in one module is
    not another module's `tailTerm`."""
    for m in defrx.finditer(text):
        if "." not in m.group(0) and m.group(1) in own and m.group(1) not in own_analytic:
            continue
        if "." in m.group(0) or m.group(1) not in bound:
            return True
    return False


def analytic_short_defs(defrx: re.Pattern | None, res: Resolver | None = None) -> dict[str, set[str]]:
    """{module: 2-3 character all-lowercase analytic definitions it makes} (`sk`, `mu`, `phi`).
    `_nameable` leaves these out because they look like bound variables; they count only in the
    defining module and its direct importers, and only where the statement does not bind them."""
    short: dict[str, set[str]] = {}
    for p in sorted(TRANS.rglob("*.lean")):
        rel = p.relative_to(LEAN).as_posix()
        for d in scan_module(p, defrx, None, res, rel)["decls"]:
            n = d["name"].split(".")[-1]
            if d["side"] == "def-analytic" and 2 <= len(n) < 4 and not _nameable(n):
                short.setdefault(rel, set()).add(n)
    for rel, full in moved_defs().items():
        for n in (f.split(".")[-1] for f in full):
            if 2 <= len(n) < 4 and not _nameable(n):
                short.setdefault(rel, set()).add(n)
    return short


IMPORT_T = re.compile(r"^import\s+(QOU\.Transcendental\.[\w.']+)", re.M)


NOTATION = re.compile(r'^\s*(?:(?:local|scoped)\s+)?notation\s+"([\w\'₀-₉]+)"\s*=>\s*([\w.\'₀-₉]+)\s*$', re.M)
NAMESPACE = re.compile(r"^namespace\s+(\S+)", re.M)


def analytic_full_names(defrx: re.Pattern | None, res: Resolver | None = None) -> set[str]:
    """Full names of the analytic definitions, of any length, for `notation "x" => Full.name`:
    a statement written with such a notation names the definition."""
    out: set[str] = {f for full in moved_defs().values() for f in full}
    for p in sorted(TRANS.rglob("*.lean")):
        ns = NAMESPACE.search(p.read_text(encoding="utf-8", errors="replace"))
        for d in scan_module(p, defrx, None, res, p.relative_to(LEAN).as_posix())["decls"]:
            if d["side"] == "def-analytic":
                out.add((ns.group(1) + "." if ns else "") + d["name"])
    return out


def qualified_short(full: set[str]) -> set[str]:
    """`H3.vol` for the analytic definition `QOU.FluidDynamics.H3.vol`: a short, lowercase
    analytic name written with its namespace qualifier. `_nameable` leaves the bare `vol` out
    because it looks like a bound variable, but `H3.vol` cannot be one, so the qualified
    spelling counts in every module."""
    out: set[str] = set()
    for f in full:
        parts = f.split(".")
        if len(parts) >= 2 and 2 <= len(parts[-1]) < 4 and not _nameable(parts[-1]):
            out.add(".".join(parts[-2:]))
    return out


def short_rx(rel: str, raw: str, short: dict[str, set[str]], full: set[str] = frozenset()) -> re.Pattern | None:
    names = set(short.get(rel, ())) | {tok for tok, target in NOTATION.findall(raw) if target in full}
    names |= {q for q in qualified_short(full) if q in raw}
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


# Name resolution of short definitions (2026-12-29). `_nameable` leaves one-letter names (`D`,
# `γ`, `α`) out of the via-definition match, because a bare `D` usually is a bound variable.
# Lean resolves such a name in only two ways, and the audit follows both, against the full
# names of the analytic definitions of the module itself and of the modules it imports:
#   d.D, (d m).D   generalised field notation: `d` is bound with a type whose head is `T`
#                  (`d : ChartDisc X`, `d : ι → ChartDisc X`), so `d.D` is `T.D`;
#   D, Fan.α       a name not bound in the declaration, read inside the current namespaces
#                  and the opened ones (`MathlibExt.Rado.ChartDisc.D`).
# A structure field is not a definition, so `C.π` for a field `π` is never resolved.
SCOPE = re.compile(r"^(namespace|section|end)\b[ \t]*([^\s]*)", re.M)
DOTTED = re.compile(r"(?<![\w.'₀-₉])([^\W\d][\w'₀-₉!?]*(?:\.[^\W\d][\w'₀-₉!?]*)*)")
PAREN_FIELD = re.compile(r"\)\.([^\W\d][\w'₀-₉!?]*)")
TYPE_HEAD = re.compile(r"@?([^\W\d][\w'₀-₉.]*)")


def scopes(code: str) -> list[tuple[int, tuple[str, ...]]]:
    """[(offset, namespace stack)]: the namespace in force from each offset on."""
    stack: list[tuple[str, list[str]]] = []
    out = [(0, ())]
    for m in SCOPE.finditer(code):
        kind, name = m.group(1), m.group(2)
        if kind in ("namespace", "section"):
            stack.append((kind, name.split(".") if kind == "namespace" and name else []))
        elif stack:
            stack.pop()
        out.append((m.end(), tuple(p for _, parts in stack for p in parts)))
    return out


def ns_at(sc: list[tuple[int, tuple[str, ...]]], i: int) -> tuple[str, ...]:
    cur = ()
    for off, ns in sc:
        if off > i:
            break
        cur = ns
    return cur


def type_heads(text: str, header: bool = False) -> dict[str, str]:
    """{binder: head of its type's codomain}: `(d : ι → ChartDisc X)` gives d ↦ ChartDisc."""
    out: dict[str, str] = {}
    groups = _header_groups(text) if header else []
    for q in QUANT_GROUPS.finditer(text):
        groups += re.findall(r"[(\[{⦃]([^()\[\]{}⦃⦄]*)[)\]}⦄]", q.group(1))
    for g in groups:
        m = BINDER_BODY.match(g)
        if not m:
            continue
        cod = re.split(r"→", m.group(2))[-1].strip()
        h = TYPE_HEAD.match(cod)
        if h:
            for n in m.group(1).split():
                out[n] = h.group(1)
    return out


class Resolver:
    """Full names of the analytic definitions, each with the module that makes it, and the
    import closure of each module inside the boundary."""

    def __init__(self, full: dict[str, str], imports: dict[str, frozenset[str]]):
        self.full, self.imports = full, imports

    def visible(self, rel: str, name: str, local: set[str]) -> bool:
        if name in local:
            return True
        mod = self.full.get(name)
        return mod is not None and (mod == rel or mod in self.imports.get(rel, frozenset()))

    def resolve(self, rel: str, name: str, ns: tuple[str, ...], opens: set[str], local: set[str]) -> str | None:
        for k in range(len(ns), -1, -1):
            pre = ".".join(ns[:k])
            for o in ("", *sorted(opens)):
                cand = ".".join(x for x in (pre, o, name) if x)
                if self.visible(rel, cand, local):
                    return cand
        return None

    def names_analytic(self, rel: str, text: str, ns: tuple[str, ...], opens: set[str],
                       bound: set[str], heads: dict[str, str], local: set[str] = frozenset()) -> str | None:
        """The full name of the first analytic definition `text` names, or None."""
        for m in DOTTED.finditer(text):
            parts = m.group(1).split(".")
            if parts[0] in bound:
                # generalised field notation on a bound name
                hit = len(parts) >= 2 and parts[0] in heads and \
                    self.resolve(rel, heads[parts[0]] + "." + parts[1], ns, opens, local)
                if hit:
                    return hit
                continue
            hit = self.resolve(rel, m.group(1), ns, opens, local)
            if hit:
                return hit
        for m in PAREN_FIELD.finditer(text):
            depth, j = 0, m.start()
            while j >= 0:
                if text[j] == ")": depth += 1
                elif text[j] == "(":
                    depth -= 1
                    if depth == 0: break
                j -= 1
            h = DOTTED.match(text, j + 1) if j >= 0 else None
            hit = h and h.group(1) in heads and self.resolve(rel, heads[h.group(1)] + "." + m.group(1), ns, opens, local)
            if hit:
                return hit
        return None


BINDER_REL = re.compile(r"[∈∉<≤>≥⊆⊂≠]")


def binders(text: str) -> set[str]:
    """`bound_names`, except that `∀ u ∈ marks d i,` binds `u` only (the bounded quantifier)."""
    out: set[str] = set()
    for rx in (BINDER_GROUP, BINDER_QUANT, BINDER_TACTIC):
        for m in rx.finditer(text):
            out.update(IDENT.findall(BINDER_REL.split(m.group(1), 1)[0]))
    return out


def scan_module(p: Path, defrx: re.Pattern | None = None, shortrx: re.Pattern | None = None,
                res: Resolver | None = None, rel: str = "") -> dict:
    raw = p.read_text(encoding="utf-8", errors="replace")
    marks = [dict(primitive=m.group(1), decl=m.group(2)) for m in MARKER.finditer(raw)]
    code = strip_comments(raw)
    code = re.sub(r"^import\s+[^\n]*$", "", code, flags=re.M)
    open_real = bool(OPEN_REAL.search(code))
    open_fourier = bool(OPEN_FOURIER.search(code))
    var_types: dict[str, bool] = {}
    for v in VARIABLE.finditer(code):
        g = v.group(0)
        var_types.update(typed_names(g[len("variable"):], header=True))
    var_reals = {n for n, r in var_types.items() if r}
    starts = [(m.start(), m.group(1), m.group(2), m.end()) for m in DECL.finditer(code)]
    stops = [m.start() for m in STOP.finditer(code)]
    decls = []
    own = frozenset(n.split(".")[-1] for _, k, n, _ in starts if k not in ("theorem", "lemma"))
    opens = opened(code)
    bare = open_bare_rx(opens, own)
    ctx = any(debts(v.group(0), open_real, var_reals, open_fourier, bare) for v in VARIABLE.finditer(code))
    sc = scopes(code)
    var_heads: dict[str, str] = {}
    var_bound: set[str] = set()
    for v in VARIABLE.finditer(code):
        var_heads.update(type_heads(v.group(0)[len("variable"):], header=True))
        var_bound |= binders(v.group(0))
    own_analytic: set[str] = set()
    local_full: set[str] = set()
    for idx, (s, kind, name, hdr) in enumerate(starts):
        nxt = starts[idx + 1][0] if idx + 1 < len(starts) else len(code)
        nxt = min([nxt] + [t for t in stops if s < t < nxt])
        body = code[s:nxt]
        stmt, proof = split_statement(body)
        local = typed_names(code[hdr:nxt], header=True)
        reals = {n for n in var_reals if local.get(n, True)} | {n for n, r in local.items() if r}
        sd = debts(stmt, open_real, reals, open_fourier, bare)
        pd = debts(proof, open_real, reals, open_fourier, bare)
        bound = bound_names(body) if defrx is not None else set()
        ns = ns_at(sc, s)
        full = ".".join((*ns, name)) if name else ""
        if res is not None:
            rbound = binders(body) | var_bound
            heads = {**var_heads, **type_heads(code[hdr:nxt], header=True)}
            after = stmt[hdr - s:]  # the statement after the declaration's own name
            via = None if sd else res.names_analytic(rel, after, ns, opens, rbound, heads, local_full)
            if via:
                sd = ["via-definition"]
            if kind not in ("theorem", "lemma") and not pd and not via:
                via = res.names_analytic(rel, proof, ns, opens, rbound, heads, local_full)
                if via:
                    pd = ["via-definition"]
        oa = frozenset(own_analytic)
        if defrx is not None and not sd and uses_definition(stmt, defrx, bound, own, oa):
            sd = ["via-definition"]
        if defrx is not None and kind not in ("theorem", "lemma") and not pd and uses_definition(proof, defrx, bound, own, oa):
            pd = ["via-definition"]
        if shortrx is not None and not sd and any(not bound_in(stmt, m.group(1)) for m in shortrx.finditer(stmt)):
            sd = ["via-definition"]
        line = code.count("\n", 0, s) + 1
        if kind in ("theorem", "lemma"):
            side = "archimedean" if sd else ("analytic-proof" if pd else "algebraic")
        else:
            side = "def-analytic" if (sd or pd) else "def-algebraic"
            if side == "def-analytic":
                own_analytic.add(name.split(".")[-1])
                if full: local_full.add(full)
        d = dict(name=name, kind=kind, line=line, side=side, statement=sd, proof=sorted(set(pd) - set(sd)))
        if full: d["full"] = full
        if res is not None and via: d["via"] = via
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
    names, res = analytic_def_names()
    defrx = _defrx(names)
    short, full = analytic_short_defs(defrx, res), analytic_full_names(defrx, res)
    out = {}
    for p in sorted(TRANS.rglob("*.lean")):
        rel = p.relative_to(LEAN).as_posix()
        out[rel] = scan_module(p, defrx, short_rx(rel, p.read_text(encoding="utf-8", errors="replace"), short, full),
                               res, rel)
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
        if not p.exists():
            continue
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


# Fixtures for `--selftest` (owner card 2026-12-14, "Teach the audit real powers"): each is a
# module body and the side its last declaration must get. The positives are real-exponent
# powers and norms in a statement; the negatives are ring identities over ℝ, ℕ/ℤ powers,
# casts `(n : ℝ)` of a natural number, and a floor or a ℕ-valued function in the exponent.
SELFTEST = [
    ("theorem t (f : ℂ → ℂ) (h : MeromorphicAt f 0) : MeromorphicAt f 0 := h", "archimedean"),
    ("theorem t (hf : ContMDiff I J n f) : ContMDiff I J n f := hf", "archimedean"),
    ("theorem t (hf : ContDiff ℝ n f) : ContDiff ℝ n f := hf", "archimedean"),
    ("theorem t : mfderiv I J f x v = w := sorry", "archimedean"),
    ("theorem t (P : ℂ → Prop) (h : ∀ᶠ y in 𝓝 0, P y) : P 0 := h.self_of_nhds", "archimedean"),
    ("theorem t (A θ : ℝ) (h : 0 < A) : A ^ θ = A ^ θ := rfl", "archimedean"),
    ("theorem t {t c : ℝ} : (2 : ℝ) ^ ((c - 1) / 2) * t = t := sorry", "archimedean"),
    ("theorem t (A : ℝ) : A ^ (-(1 : ℝ)) = A⁻¹ := sorry", "archimedean"),
    ("theorem t (c e : ℝ) (M : ℕ) : ∃ n : ℕ, M ≤ n ∧ c < (n : ℝ) ^ e := sorry", "archimedean"),
    ("theorem t (s : ℂ) (k : ℕ) : ((k : ℂ) + 1) ^ (-s) = 0 := sorry", "archimedean"),
    ("theorem t (c θ : ℝ) : P (fun A => c * A ^ θ) := sorry", "archimedean"),
    ("theorem t : ∀ x y : ℝ, x ^ y = x ^ y := sorry", "archimedean"),
    ("variable {σ : ℝ}\ntheorem t (x : ℝ) : x ^ σ ≤ 1 := sorry", "archimedean"),
    ("theorem t (z : ℂ) : ‖z‖ ^ 2 = Complex.normSq z := sorry", "archimedean"),
    ("theorem t (x : ℝ) : ‖e x‖ = 1 := sorry", "archimedean"),
    ("noncomputable def f (p A : ℝ) : ℝ := A ^ (-p)\ntheorem t (A : ℝ) : f 1 A = A⁻¹ := sorry", "archimedean"),
    ("theorem t (x : ℝ) (n : ℕ) : x ^ (n + 1) = x * x ^ n := pow_succ' x n", "algebraic"),
    ("theorem t (x : ℝ) (i : ℕ) : x ^ (2 * i + 1) = x * (x ^ i) ^ 2 := sorry", "algebraic"),
    ("theorem t (x : ℝ) (j : ℕ) : x ^ j / (j.factorial : ℝ) = x ^ j / (j.factorial : ℝ) := rfl", "algebraic"),
    ("theorem t (a b : ℝ) : (a + b) ^ 2 = a ^ 2 + 2 * a * b + b ^ 2 := by ring", "algebraic"),
    ("theorem t (n : ℕ) (q : ℝ) : (n : ℝ) * q ^ n = (n : ℝ) * q ^ n := rfl", "algebraic"),
    ("theorem t (x : ℝ) (k : ℤ) : x ^ (k : ℤ) * x ^ (-k) = 1 := sorry", "algebraic"),
    ("theorem t (x : ℝ) (hx : |x| < 1) (n : ℕ) : |x ^ n| ≤ |x| ^ n := sorry", "algebraic"),
    ("theorem t (q y : ℝ) : q ^ (⌊y⌋₊) ≤ q ^ (⌊y⌋₊ + 1) := sorry", "algebraic"),
    ("def m (x q : ℝ) : ℕ := 0\ntheorem t (x q : ℝ) : x * q ^ (m x q) ≤ x := sorry", "algebraic"),
    ("theorem t (z : ℂ) (n : ℕ) : (z ^ n).re = (z ^ n).re := rfl", "algebraic"),
    ("theorem t (z : ℂ) : Complex.normSq z = z.re * z.re + z.im * z.im := sorry", "algebraic"),
    ("open MeasureTheory Complex FourierTransform\ntheorem fourier_even_real {r : ℝ → ℝ} (h : ∀ x, r (-x) = r x) (u : ℝ) : conj (𝓕 (fun x => (r x : ℂ)) u) = 𝓕 (fun x => (r x : ℂ)) u := sorry", "archimedean"),
    ("open scoped FourierTransform\ntheorem t (f : ℝ → ℂ) (u : ℝ) : 𝓕 f u = 𝓕 f u := rfl", "archimedean"),
    ("def 𝓕 (x : ℝ) : ℝ := x\ntheorem t (x : ℝ) : 𝓕 x = x := rfl", "algebraic"),
    # Open namespaces and topology words (2026-12-29): bare `ball` under `open Metric` is
    # `Metric.ball`; a ring identity under `open Metric` stays algebraic, and so do a module's
    # own `ball` and an algebraic `closure` under `open Subgroup`.
    ("open Set Metric\ntheorem t (c : ℂ) (r : ℝ) : ball c r ⊆ closedBall c r := ball_subset_closedBall", "archimedean"),
    ("open Metric Topology\ntheorem t (c : ℂ) (r : ℝ) (x : ℂ) (h : x ∈ sphere c r) : x ∈ sphere c r := h", "archimedean"),
    ("open MeasureTheory\ntheorem t (f : ℝ → ℝ) (h : Integrable f volume) : Integrable f volume := h", "archimedean"),
    ("open MeasureTheory\ntheorem t (φ : ℝ → ℝ) (h : MeasurePreserving φ volume volume) : MeasurePreserving φ volume volume := h", "archimedean"),
    ("theorem t {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y] (f : X → Y) (hf : Measurable f) : Measurable f := hf", "archimedean"),
    ("theorem t {X : Type*} [TopologicalSpace X] (s : Set X) : s ⊆ closure s := subset_closure", "archimedean"),
    ("theorem t {X : Type*} [TopologicalSpace X] (s : Set X) (h : interior s = ∅) : Dense sᶜ := sorry", "archimedean"),
    ("theorem t {X : Type*} [TopologicalSpace X] (e : OpenPartialHomeomorph X ℂ) : e.source ⊆ e.source := subset_rfl", "archimedean"),
    ("open Set Metric\ntheorem t (a b : ℝ) : (a + b) ^ 2 = a ^ 2 + 2 * a * b + b ^ 2 := by ring", "algebraic"),
    ("open Metric\ntheorem t (k : ℕ) (s : ℝ) (h : 0 ≤ s) : (k : ℝ) ≤ k + s := by linarith", "algebraic"),
    ("open Metric\ndef ball (n : ℕ) : ℕ := n\ntheorem t (n : ℕ) : ball n = n := rfl", "algebraic"),
    ("open Subgroup\ntheorem t {G : Type*} [Group G] (s : Set G) : s ⊆ closure s := subset_closure", "algebraic"),
]

# Fixtures for name resolution (2026-12-29): one module each, run through the whole closure
# (`scan_all`), so one-letter definitions are resolved as Lean resolves them. Each is a module
# body and {declaration: side}.
RESOLVE_SELFTEST = [
    # `d.D`, `(e i).D` and a bare `D` inside `namespace Disc` are `R.Disc.D`, a metric ball.
    ("open Set Metric\nnamespace R\nstructure Disc where\n  c : ℂ\n  ρ : ℝ\nnamespace Disc\n"
     "variable (d : Disc)\ndef D : Set ℂ := ball d.c d.ρ\ndef E : Set ℂ := closedBall d.c d.ρ\n"
     "theorem D_sub_E : d.D ⊆ d.E := ball_subset_closedBall\ntheorem t4 : D d ⊆ E d := d.D_sub_E\nend Disc\n"
     "variable {ι : Type*} (e : ι → Disc)\ntheorem t2 (i : ι) : (e i).D ⊆ (e i).E := (e i).D_sub_E\n"
     "theorem t3 (x : ℂ) (h : x ∈ Disc.D (e 0)) : x ∈ Disc.D (e 0) := h\nend R",
     {"D_sub_E": "archimedean", "t2": "archimedean", "t3": "archimedean", "t4": "archimedean"}),
    # A one-letter definition that unfolds to π, read in its own namespace.
    ("namespace Fan\nnoncomputable def α (m : ℕ) : ℝ := 2 * Real.pi / m\n"
     "theorem α_pos (m : ℕ) (hm : 0 < m) : 0 < α m := sorry\nend Fan", {"α_pos": "archimedean"}),
    # A one-letter definition that unfolds to ring arithmetic stays algebraic, read bare or
    # through field notation; so does a structure field (`C.m`), even of an analytic structure,
    # and a bound variable that spells an analytic definition.
    ("open Metric\nnamespace R\nstructure Cell where\n  π : ℝ → ℂ\n  cont : ContinuousOn π (Set.Icc 0 1)\n"
     "  m : ℕ\n  m_pos : 0 < m\nnamespace Cell\nvariable (C : Cell)\n"
     "def s (t : ℝ) : ℝ := 1 - t\ndef k (t : ℝ) : ℝ := t * t\n"
     "theorem s_add (t : ℝ) : C.s t + t = 1 := by simp [s]\ntheorem k_nonneg (t : ℝ) : 0 ≤ C.k t := mul_self_nonneg t\n"
     "theorem s_bare (t : ℝ) : s t + t = 1 := by simp [s]\ntheorem m_pos' : 0 < C.m := C.m_pos\n"
     "def D : Set ℂ := ball 0 1\ntheorem bound (D : Set ℂ) : D ⊆ D := subset_rfl\nend Cell\nend R",
     {"s_add": "algebraic", "k_nonneg": "algebraic", "s_bare": "algebraic", "m_pos'": "algebraic",
      "bound": "algebraic"}),
]


def resolve_selftest() -> list[str]:
    import tempfile
    global LEAN, TRANS
    bad, saved = [], (LEAN, TRANS)
    try:
        for i, (src, want) in enumerate(RESOLVE_SELFTEST):
            with tempfile.TemporaryDirectory() as d:
                LEAN = Path(d)
                TRANS = LEAN / "QOU/Transcendental"
                TRANS.mkdir(parents=True)
                (TRANS / f"R{i}.lean").write_text(src + "\n")
                inv = scan_all()
                got = {x["name"]: x["side"] for m in inv.values() for x in m["decls"]}
                for name, side in want.items():
                    if got.get(name) != side:
                        bad.append(f"  resolve fixture {i}: {name} {side} expected, got {got.get(name)}")
    finally:
        LEAN, TRANS = saved
    return bad


def selftest() -> int:
    import tempfile
    bad = []
    with tempfile.TemporaryDirectory() as d:
        for i, (src, want) in enumerate(SELFTEST):
            p = Path(d) / f"T{i}.lean"
            p.write_text(src + "\n")
            names = {d["name"] for d in scan_module(p)["decls"] if d["side"] == "def-analytic"}
            got = scan_module(p, _defrx(names))["decls"][-1]["side"]
            if got != want:
                bad.append(f"  {want} expected, got {got}: {src!r}")
        # A module's own algebraic `tailTerm` is not another module's analytic `tailTerm`.
        p = Path(d) / "Own.lean"
        p.write_text("def tailTerm (x : ℝ) (m : ℕ) : ℝ := x ^ m\ntheorem t (x : ℝ) : tailTerm x 0 = 1 := sorry\n")
        got = scan_module(p, _defrx({"tailTerm"}))["decls"][-1]["side"]
        if got != "algebraic":
            bad.append(f"  algebraic expected (own definition shadows), got {got}")
        # A statement written with `notation "e" => X.e` names the definition `X.e`.
        p = Path(d) / "Notation.lean"
        p.write_text('local notation "e" => X.e\ntheorem t (x : ℂ) : e (-x) = (e x)⁻¹ := sorry\n')
        got = [scan_module(p, None, short_rx("", p.read_text(), {}, full))["decls"][-1]["side"] for full in ({"X.e"}, set())]
        if got != ["archimedean", "algebraic"]:
            bad.append(f"  notation: archimedean, algebraic expected, got {got}")
        # A short analytic definition written with its namespace (`H3.vol`) names it in any
        # module; the bare short name `vol` bound as a variable does not.
        p = Path(d) / "Qualified.lean"
        p.write_text("theorem t (S : Set X) : H3.vol S = H3.vol S := rfl\n")
        q = Path(d) / "Bound.lean"
        q.write_text("theorem t (vol : ℕ) : vol = vol := rfl\n")
        full = {"QOU.FluidDynamics.H3.vol"}
        got = [scan_module(f, None, short_rx("", f.read_text(), {}, full))["decls"][-1]["side"] for f in (p, q)]
        if got != ["archimedean", "algebraic"]:
            bad.append(f"  qualified short name: archimedean, algebraic expected, got {got}")
    bad += resolve_selftest()
    n = len(SELFTEST) + 3 + sum(len(w) for _, w in RESOLVE_SELFTEST)
    print("\n".join(bad) if bad else f"selftest ok ({n} fixtures)")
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
    # Realisation/ and Bridges/ are the designed transcendental surface: listed, not counted as debt.
    debt = {f: (0 if f.startswith((REALISATION, BRIDGES)) else tally(m)["debt"]) for f, m in inv.items()}
    if "--write" in sys.argv:
        BASELINE.parent.mkdir(parents=True, exist_ok=True)
        BASELINE.write_text(json.dumps({"schema": "transcendental-per-theorem/v1",
                                        "debt": {f: v for f, v in debt.items() if v}},
                                       indent=1, ensure_ascii=False) + "\n")
        print(f"wrote {BASELINE.relative_to(ROOT)}: {sum(debt.values())} debt in {sum(1 for v in debt.values() if v)} modules")
        return 0
    if "--shrink" in sys.argv:
        # Lower-only update: each module's entry becomes min(baseline, current). Growth and
        # new modules are never absorbed (strangler-guard: baselines only shrink).
        base = json.loads(BASELINE.read_text())["debt"]
        low = {f: min(b, debt.get(f, 0)) for f, b in base.items()}
        low = {f: v for f, v in low.items() if v}
        BASELINE.write_text(json.dumps({"schema": "transcendental-per-theorem/v1", "debt": low},
                                       indent=1, ensure_ascii=False) + "\n")
        print(f"shrank {BASELINE.relative_to(ROOT)}: {sum(base.values())} -> {sum(low.values())}"
              f" ({sum(1 for f in base if low.get(f, 0) < base[f])} modules lowered; growth not absorbed)")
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
