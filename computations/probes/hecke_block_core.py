"""Shared post-processing for the Hecke-block Lean generators (bean qou-tnz3, 2026-12-04).

Per-theorem transcendental strangler: the Hecke / Temperley–Lieb / Young block files carry no
archimedean step. Their only non-polynomial ingredient is Hoefsmit's `b = √|aa′ + 1|`, an
algebraic square root, and their only sign input is `q > 1`. So the generators' "over `ℝ`"
sections are emitted over any ordered field `K` with chosen square roots of nonnegatives
(`QOU.Core.EuclideanSqrt`), and the files live in `QOU/Core/` as `HeckeBlock*.lean`.
`ℝ` is an instance through `Real.sqrt` (`QOU/Transcendental/Realisation/RealSqrt.lean`).

`to_core(src, euclid)` turns a generator's `ℝ` rendering into that form: code `ℝ` becomes `K`
(comments and docstrings untouched), `Real.sqrt` / `Real.sq_sqrt` / `Real.sqrt_nonneg` become
the `EuclideanSqrt` fields, and one `variable` line binds `K` after the `namespace`/`open` block.
"""
from __future__ import annotations

import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
CORE = ROOT / "folio" / "quantum-observable-universe" / "lean" / "QOU" / "Core"

VAR_EUCLID = "variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K]\n"
OMIT = "omit [QOU.Core.EuclideanSqrt K] in\n"
VAR_FIELD = "variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]\n"

IMPORTS = {
    "import QOU.Transcendental.MassTheory.HoefsmitOrth42Real\n": "import QOU.Core.HeckeBlockHoefsmitOrth42\n",
    "import QOU.MassTheory.HoefsmitOrth42\nimport QOU.MassTheory.HeckeTransport\n":
        "import QOU.Core.HeckeBlockHoefsmitOrth42\nimport QOU.MassTheory.HeckeTransport\n",
}


def code_r_to_k(src: str) -> str:
    """Replace `ℝ` by `K` outside comments and docstrings."""
    out, i, n, depth = [], 0, len(src), 0
    while i < n:
        if src.startswith("/-", i):
            depth += 1
            out.append("/-")
            i += 2
            continue
        if depth and src.startswith("-/", i):
            depth -= 1
            out.append("-/")
            i += 2
            continue
        if not depth and src.startswith("--", i):
            j = src.find("\n", i)
            j = n if j < 0 else j
            out.append(src[i:j])
            i = j
            continue
        out.append("K" if (src[i] == "ℝ" and not depth) else src[i])
        i += 1
    return "".join(out)


def to_core(src: str, euclid: bool = True, imports: dict | None = None) -> str:
    for a, b in (imports if imports is not None else IMPORTS).items():
        src = src.replace(a, b)
    src = src.replace("Real.sq_sqrt (abs_nonneg _)", "QOU.Core.EuclideanSqrt.sq_sqrt (abs_nonneg _)")
    src = src.replace("Real.sqrt_nonneg _", "QOU.Core.EuclideanSqrt.sqrt_nonneg _")
    src = src.replace("Real.sqrt |", "QOU.Core.EuclideanSqrt.sqrt |")
    src = src.replace("/-! ### Over `ℝ`, `qi = q⁻¹`, `q > 1` -/",
                      "/-! ### Over an ordered Euclidean field `K`, `qi = q⁻¹`, `q > 1` -/")
    src = src.replace("/-! ### Over `ℝ`, `q > 1` -/",
                      "/-! ### Over an ordered Euclidean field `K`, `q > 1` -/")
    src = src.replace("section Real", "section Ordered").replace("end Real", "end Ordered")
    src = code_r_to_k(src)
    m = re.search(r"^namespace [^\n]+\n(\n?open [^\n]+\n)*", src, re.M)
    assert m, "no namespace"
    src = src[:m.end()] + "\n" + (VAR_EUCLID if euclid else VAR_FIELD) + src[m.end():]
    return omit_unneeded(src) if euclid else src


DECL = re.compile(r"^(?:private |protected )?(?:noncomputable )?(theorem|lemma|def|abbrev|instance)\s+([^\s:({\[]+)")
STOP = re.compile(r"^(?:/-!|(?:section|end|namespace|variable|include|open|omit)\b)")


def omit_unneeded(src: str, seeds=("hB", "EuclideanSqrt")) -> str:
    """Prefix `omit [EuclideanSqrt K] in` to every declaration that does not use a square root.

    A declaration needs the instance iff its text names `hB`, the class, or (transitively)
    another declaration of this file that needs it. Declarations that do not mention `K` at all
    (the polynomial ones over `R`) never include it and are left alone.
    """
    lines = src.split("\n")
    starts = []  # (prefix_start, decl_line, name)
    for i, ln in enumerate(lines):
        m = DECL.match(ln)
        if not m:
            continue
        j = i
        while j > 0 and lines[j - 1].startswith("set_option "):
            j -= 1
        if j > 0 and lines[j - 1].rstrip().endswith("-/") and not lines[j - 1].startswith("/-!"):
            k = j - 1
            while not lines[k].startswith("/--"):
                k -= 1
            j = k
            while j > 0 and lines[j - 1].startswith("set_option "):
                j -= 1
        starts.append((j, i, m.group(2)))
    chunks = []
    for n, (j, i, name) in enumerate(starts):
        end = starts[n + 1][0] if n + 1 < len(starts) else len(lines)
        for t in range(i + 1, end):
            if STOP.match(lines[t]):
                end = t
                break
        chunks.append((j, name, "\n".join(lines[i:end])))
    need = set(seeds)
    changed = True
    while changed:
        changed = False
        for _, name, text in chunks:
            if name in need:
                continue
            if any(re.search(r"(?<![\w.'])" + re.escape(x) + r"(?![\w'])", text) for x in need):
                need.add(name)
                changed = True
    uses_k = re.compile(r"(?<![\w.'])K(?![\w'])")
    # sections with `variable (q : K)` make every declaration inside mention K
    out = list(lines)
    for j, name, text in sorted(chunks, reverse=True):
        if name in need:
            continue
        if not uses_k.search(text) and not _in_k_section(lines, j):
            continue
        out.insert(j, OMIT.rstrip("\n"))
    return "\n".join(out)


def _in_k_section(lines, j):
    depth = None
    for t in range(j - 1, -1, -1):
        if lines[t].startswith("section"):
            return depth
        if lines[t].startswith("end "):
            return False
        if lines[t].startswith("variable") and "K)" in lines[t]:
            depth = True
    return False
