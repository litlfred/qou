#!/usr/bin/env python3
"""Corpus-wide Vacuum-Ring / Quadratic-Aether / QU-vs-QOU-vs-tau Hypothesis Classifier & Ratchet
(Epic qou-dq3c, Bean qou-ae2x, under strangulation milestone qou-ifwe; Part of #15401).

Scans:
  1. All non-Transcendental Lean 4 modules under `folio/quantum-observable-universe/lean/QOU/`
     (the `T0..T4` pre-Archimedean corpus), and
  2. All monograph statement `.md` blocks under `folio/quantum-observable-universe/`
     (content blocks paired with a `.ts` manifest, excluding `*-proof.md`),

and classifies each item into one of the 6 canonical pre-Archimedean hypothesis strata:

  V0     (`T0`/`T1` Ring-Free Braided Monoidal / Vacuum Monoid `End_C(1)` / Observable Quotient):
         0 `[CommRing]`, 0 `QU`/`QOU`, 0 `Module`/`Matrix`/`[Field]`.
  V1     (`T2-Vacuum`, Pre-Chiral Vacuum Ring `(k, delta)`):
         `[CommRing k]` with loop scalar `delta` (`s_n`, `u_n`, `TL_n(delta)`, bar-even polynomials
         in `q + q^-1` and `h^2 = delta^2 - 4`) — 0 chiral root `q`, 0 `QU`/`QOU`, 0 `Module`/`Matrix`/`[Field]`.
  V2     (`T2-Aether`, Quadratic Aether Extension `k_q = k[x]/(x^2 - delta x + 1)`):
         `[CommRing]` with chiral root `q, q^-1` (`q * qi = 1`, `q + qi = delta`, Hecke `H_n(k_q)`,
         `hbar_q = 1 - q^-1`, `z_2`) — 0 `QU`/`QOU` axiom bundles, 0 `Module`/`Matrix`/`[Field]`.
  A1     (`QU` Axioms, Def. 2.3.2):
         Uses `QuantumUniverse` / frame coaction / symmetric Frobenius truncations / universal
         differential calculus `Omega^1 = ker mu` without `QOU` rigidity/Haar-radical/volume-form
         or `R-Mod` fibre coordinates.
  A2     (`QOU` Axioms, Def. 3.1.1):
         Uses `QuantumObservableUniverse` / rigidity duals / non-degenerate Haar radical /
         `Ad(A)` observability / `Lambda^2 V ~= 1_R` before `R-Mod` coordinates.
  T3_T4  (Post-Transcription Fibre `tau : C -> R-Mod`):
         Uses `Module`/`LinearMap`/`ModuleCat`/`TensorProduct` (`T3`) or `Matrix`/`[Field]` (`T4`).

Detects and counts 4 actionable over-hypothesis debt classes:
  1. `field_on_ring_algebra`    — Non-`Transcendental` `.lean` files using `[Field]`/`[DivisionRing]`
                                  or monograph `.md` statements saying `"of a field"` / `"over a field"`
                                  on polynomial/unit identities (e.g. `aether-parameter-formal-group.md`).
  2. `chiral_q_on_bar_even`     — `V2` `.lean` declarations taking `(q, qi)` or `(q : R^x)` whose
                                  statement mentions only bar-invariant combinations (`[n]_q`, `q + qi`,
                                  `(q - qi)^2`, `q^2 + 1 + qi^2`, etc.) and pulls back to `V1` `(k, delta)`.
  3. `overbundled_qou_axiom`    — `.lean` files or monograph `.md` statements carrying
                                  `QuantumObservableUniverse` (`#def:quantum-observable-universe`)
                                  that never invoke rigidity, Haar radical, `Ad(A)`, or `Lambda^2 V`.
  4. `gratuitous_post_tau_fibre`— `T3`/`T4` `.lean` files using fixed-size `Matrix` (`!![...]`, `Fin 2..5`)
                                  or `Module` wrappers for polynomial/Hecke/skein algebra without genuine
                                  post-`tau` fibre invariants (`finrank`/`Module.rank`, `LinearMap.trace`,
                                  `TensorProduct.comm`, `AlgHom` torus points, `ExteriorAlgebra`).

Modes:
  --summary              Print human-readable stratum & debt census + top-25 pullback targets.
  --json [PATH]          Emit machine-readable JSON inventory (to PATH or stdout).
  --write-baseline       Write `docs/audits/vacuum-aether-hypothesis-baseline.json` (refuses overwrite unless --force).
  --shrink               Lower baseline counts monotonically after a pullback tranche.
  --check                Drain-only ratchet check against `docs/audits/vacuum-aether-hypothesis-baseline.json`,
                         with the hand-reviewed exceptions of `docs/audits/vacuum-aether-exceptions.json`.
  --selftest             Run built-in classifier & debt-detector unit tests.

Exceptions. A finding that is not an over-hypothesis (the statement is false or meaningless over a
general ring, or the detector counts the subject of the statement) is recorded in
`docs/audits/vacuum-aether-exceptions.json` as `{"files": {path: {debt class: count, "reason": text,
"pr": where}}}`. The count is the reviewed growth above the baseline, so `--check` allows
`baseline + count`; a further finding in the same file still fails. An entry without a reason, with an
unknown debt class or with a count that is not a positive integer fails the check.

A field in a `.lean` file is reviewed once. `docs/audits/base-ring-exceptions.json`, the list of
`scripts/base-ring-audit.py`, holds a hand-reviewed reason for each file that keeps a field, with the
number `field-class` of its field binders. `--check` allows `field_on_ring_algebra` up to that number;
one more field binder in the same file still fails, and so does every other debt class.
"""
from __future__ import annotations

import argparse
import json
import re
import sys
from pathlib import Path
from typing import Any

ROOT = Path(__file__).resolve().parent.parent
if str(ROOT / "scripts" / "lib") not in sys.path:
    sys.path.insert(0, str(ROOT / "scripts" / "lib"))
from paper_roots import paper_folder_of, paper_roots  # noqa: E402

FOLIO_QOU = ROOT / "folio" / "quantum-observable-universe"
LEAN_ROOT = FOLIO_QOU / "lean"
QOU_LEAN_DIR = LEAN_ROOT / "QOU"
TRANS_PREFIX = "QOU/Transcendental/"
BASELINE_PATH = ROOT / "docs" / "audits" / "vacuum-aether-hypothesis-baseline.json"
EXCEPTIONS_PATH = ROOT / "docs" / "audits" / "vacuum-aether-exceptions.json"
BASE_RING_EXCEPTIONS_PATH = ROOT / "docs" / "audits" / "base-ring-exceptions.json"
SCHEMA_VERSION = "vacuum-aether-hypothesis/v1"

STRATA_ORDER = ("V0", "V1", "V2", "A1", "A2", "T3_T4")
DEBT_CLASSES = (
    "field_on_ring_algebra",
    "chiral_q_on_bar_even",
    "overbundled_qou_axiom",
    "gratuitous_post_tau_fibre",
)

IMPORT_LINE = re.compile(r"^import\s+\S+[^\n]*$", re.M)
NAMESPACE_OR_OPEN_LINE = re.compile(r"^\s*(?:namespace|end|open)\b[^\n]*$", re.M)

# Lean stratum detectors (aligned with scripts/pre-transcription-audit.py for T3/T4/T2)
RX_LEAN_MATRIX = re.compile(r"\bMatrix\b|!!\[")
RX_LEAN_T4 = re.compile(
    r"\bMatrix\b|!!\[|\[\s*(?:Field|DivisionRing|LinearOrderedField|IsROrC|RCLike)\b|\bfield_simp\b"
)
RX_LEAN_T3 = re.compile(
    r"\bModuleCat\b|\bLinearMap\b|→ₗ\[|→ₛₗ\[|≃ₗ\[|\[\s*Module\b|\bModule\.|\bSubmodule\b"
    r"|\bTensorProduct\b|⊗\["
)
RX_LEAN_T2_RING = re.compile(
    r"\[\s*(?:CommRing|Ring|Semiring|CommSemiring|Algebra|Preadditive|Linear)\b"
    r"|\bCategoryTheory\.Linear\b|\bFunctor\.Linear\b"
    r"|\bPolynomial\b|\bLaurentPolynomial\b|\bPowerSeries\b|\bMvPolynomial\b"
    r"|\bIdeal\b|\bZMod\b|→\+\*|\bRingHom\b|≃\+\*|\bRingEquiv\b|\bℤ\b|\bℚ\b"
)

# Lean A2 (QOU Def. 3.1.1) vs A1 (QU Def. 2.3.2) detectors
RX_LEAN_QOU_CARRIER = re.compile(
    r"(?::|\[\s*)\s*(?:QOU\.)?C?QuantumObservableUniverse\b"
    r"|\bextends\s+(?:QOU\.)?QuantumObservableUniverse\b"
)
RX_LEAN_QOU_SPECIFIC_API = re.compile(
    r"\brigidInst\b|\bRigidCategory\b|\bleftDual\b|\brightDual\b|ᘁ|ᗮ"
    r"|\badjointObj\b|\badjointIncl\b|\badjoint_mono\b|\badjoint_augmented\b"
    r"|\badjoint_nontrivial\b|\badjoint_vanishing\b|\badjointSections\b|\bcompactStateSections\b"
    r"|\bfundamentalObj\b|\bexteriorSquare\w*\b|\bvolumeIso\b|\bvolumeForm\w*\b"
    r"|\btwistScalar\w*\b|\btwist_fundamental\b|\bHaarRadical\w*\b|\bhaar_nondeg\w*\b"
)
RX_LEAN_QU_CARRIER = re.compile(
    r"(?::|\[\s*)\s*(?:QOU\.)?(?:Twisted)?QuantumUniverse\b"
    r"|\bFrobeniusHopfData\b|\bSemisimpleBlockData\b|\bUniversalDifferentials\b"
    r"|\bdifferentialForms\b|\bfrobenius_symmetric\b|\bunitEndEquiv\b|\bfrobHopf\b"
)

# Lean V2 (chiral root q, q^-1, Laurent, Hecke, hbar_q) vs V1 (vacuum ring (k, delta))
RX_LEAN_V2_CHIRAL = re.compile(
    r"\bLaurentPolynomial\b|\bAetherExt\b|\bAetherQuadExt\b"
    r"|\bIwahoriHecke\b|\bHecke\w*|\bhbar_?q\b|\bhbarQ\b"
    r"|\bq\s*\*\s*qi\s*=\s*1\b|\bqi\s*\*\s*q\s*=\s*1\b"
    r"|\bq\s*\*\s*q_inv\s*=\s*1\b|\bq\s*\*\s*qInv\s*=\s*1\b"
    r"|\(\s*q\s*:\s*[A-Za-z0-9_']+ˣ\s*\)|\{\s*q\s*:\s*[A-Za-z0-9_']+ˣ\s*\}"
    r"|\bqIntBal\b|\bqTwo\b|\bqThree\b|\broot_inv_root\b|\bhecke_from_root\b"
)

# Debt 1: Field class in non-Transcendental Lean, and "of/over a field" in monograph .md
RX_LEAN_FIELD_DEBT = re.compile(
    r"\[\s*(?:Field|DivisionRing|LinearOrderedField|IsROrC|RCLike)\b"
)
NON_OA_GENERATED_RE = re.compile(r"<!-- BEGIN:NON-OA-.*?<!-- END:NON-OA-[^>]*-->", re.S)
RX_MD_NEGATED_OVER_FIELD = re.compile(
    r"\b(?:not\s+only|rather\s+than|instead\s+of|without(?:\s+working)?)\s+over\s+a\s+field\b",
    re.I,
)
RX_MD_PHYSICAL_FIELD = re.compile(
    r"\b(?:magnetic|electric|electromagnetic|gravitational|gauge|higgs|scalar|vector|spinor|tensor"
    r"|quantum|classical|background|external|mean|effective|chiral|matter|velocity|pressure|flow|force)\s+field\b",
    re.I,
)
RX_MD_FIELD_DEBT = re.compile(
    r"\b(?:of|over|in)\s+a\s+(?:ground\s+|base\s+|commutative\s+|ordered\s+|characteristic-zero\s+)?field\b"
    r"(?!\s+(?:theor|on\b|at\b|config|equat|operat|strength|line|variabl))"
    r"|\blet\s+\$[A-Za-z_0-9\\]+\$\s+be\s+a\s+(?:ground\s+|base\s+|commutative\s+|ordered\s+)?field\b",
    re.I,
)

# Debt 2: V2 declaration taking (q, qi) or (q : Rˣ) whose statement uses only bar-even combinations
DECL_HEAD_RE = re.compile(
    r"^(?:@\[[^\]]*\]\s*)*(?:(?:private|protected|noncomputable)\s+)*(theorem|lemma|def)\s+([A-Za-z0-9_']+)",
    re.M,
)
RX_Q_QI_BINDER = re.compile(
    r"\bq\s*\*\s*qi\s*=\s*1\b|\bqi\s*\*\s*q\s*=\s*1\b|\(\s*q\s*:\s*[A-Za-z0-9_']+ˣ\s*\)|\{\s*q\s*:\s*[A-Za-z0-9_']+ˣ\s*\}"
)
RX_BAR_EVEN_TOKEN = re.compile(
    r"q\s*\+\s*qi|qi\s*\+\s*q|\(q\s*-\s*qi\)\s*\^\s*(?:2|4|6)"
    r"|q\s*\^\s*2\s*\+\s*1\s*\+\s*qi\s*\^\s*2|q\s*\^\s*2\s*\+\s*qi\s*\^\s*2"
    r"|\bqIntBal\b|\bqTwo\w*\b|\bqThree\w*\b"
)
RX_CHIRAL_ASYMMETRIC = re.compile(
    r"\b1\s*-\s*qi\b|\bq\s*-\s*1\b|\bhbarQ\b|\bhbar_q\b"
    r"|\bAetherExt\b|\bqRoot\b|\bqiRoot\b"
    r"|\breBS\b|\bimBS\b|\bwindingDet\w*\b|\bcornerTransfer\w*\b|\bslabNum\b|\bslabDen\b"
)

# Debt 4: Genuine post-tau invariants (files lacking ALL of these while in T3/T4 are gratuitous_post_tau_fibre)
RX_GENUINE_POST_TAU = re.compile(
    r"\bfinrank\b|\bModule\.rank\b|\bModule\.Free\b|\bModule\.Finite\b"
    r"|\bLinearMap\.trace\b|\bLinearMap\.det\b|\bTensorProduct\.comm\b|\bTensorProduct\.braiding\b"
    r"|\bExteriorAlgebra\b|→ₐ\[|≃ₐ\[|\bAlgHom\b|\bAlgEquiv\b"
    r"|\bfibreFunctor\b|\bModuleCat\b"
    r"|\bCoalgebra\b|\bComodule\b|\bBialgebra\b|\bHopfAlgebra\b"
    r"|\bAlternatingMap\b|→⋀\^|\bMultilinearMap\b|\bBilinForm\b|\bSesquilinearForm\b|\bQuadraticForm\b"
    r"|\bLieAlgebra\b|\bLieModule\b|\bDerivation\b"
)

# Monograph .md stratum & debt patterns
RX_MD_T3_T4 = re.compile(
    r"\bR\text\{-Mod\}|\\mathsf\{Mod\}|\bfibre\s+functor\b|\btranscription\s+functor\b"
    r"|#(?:meqou-[a-z-]+:)?def:transcription-functor|\bmatrices\b|\bmatrix\b|\\mathrm\{Mat\}|\\mathrm\{GL\}_|\\mathrm\{SL\}_"
    r"|\bfree\s+\$R\$-module\b|\bexterior\s+algebra\b|\\Lambda\^\{",
    re.I,
)
RX_MD_QOU = re.compile(
    r"\bquantum\s+observable\s+universe\b|#(?:meqou-[a-z-]+:)?def:quantum-observable-universe|#(?:meqou-[a-z-]+:)?def:c-quantum-observable-universe",
    re.I,
)
RX_MD_QOU_SPECIFIC = re.compile(
    r"\brigid\w*\b|\bdual\w*\b|\bantiparticle\w*\b|\badjoint\b|\\mathrm\{Ad\}|\bHaar\b"
    r"|\bvolume\s+form\b|\bvolume\s+constraint\b|\bexterior\s+square\b|\\Lambda\^2|\\bigwedge\^2",
    re.I,
)
RX_MD_QU = re.compile(
    r"\bquantum\s+universe\b|#(?:meqou-[a-z-]+:)?def:quantum-universe|#(?:meqou-[a-z-]+:)?def:c-quantum-universe"
    r"|\bFrobenius[–-]Hopf\b|\\Omega\^1|\buniversal\s+first-order\s+differential\b|\bframe\s+coaction\b",
    re.I,
)
RX_MD_V2 = re.compile(
    r"#(?:meqou-[a-z-]+:)?def:aether-parameter|\baether\s+parameter\b|\baether\s+algebra\b|q\^\{-1\}|\\hbar_q"
    r"|\bHecke\b|H_n\(q\)|\\mathcal\{O\}_q",
    re.I,
)
RX_MD_V1 = re.compile(
    r"\bTemperley[–-]Lieb\b|\bvacuum\s+ring\b|\bChebyshev\b|\bloop\s+scalar\b|\bcommutative\s+ring\b|\\mathbb\{Z\}\[",
    re.I,
)


def strip_lean_comments(src: str) -> str:
    out: list[str] = []
    i, depth, n = 0, 0, len(src)
    while i < n:
        if src.startswith("/-", i):
            depth += 1
            i += 2
            continue
        if depth and src.startswith("-/", i):
            depth -= 1
            i += 2
            continue
        if depth:
            if src[i] == "\n":
                out.append("\n")
            i += 1
            continue
        if src.startswith("--", i):
            j = src.find("\n", i)
            if j < 0:
                break
            out.append("\n")
            i = j + 1
            continue
        if src.startswith("'\"'", i) or src.startswith("'\\\"'", i):
            out.append("' '")
            i += 3 if src[i + 1] == '"' else 4
            continue
        if src[i] == '"':
            j = i + 1
            while j < n and src[j] != '"':
                j += 2 if src[j] == "\\" else 1
            out.append('""')
            i = j + 1
            continue
        out.append(src[i])
        i += 1
    return "".join(out)


def count_importers_map() -> dict[str, int]:
    """Count direct intra-`lean/` importers for leverage ranking."""
    counts: dict[str, int] = {}
    if not LEAN_ROOT.exists():
        return counts
    imp_re = re.compile(r"^import\s+(QOU\.[A-Za-z0-9_.']+)", re.M)
    for p in LEAN_ROOT.rglob("*.lean"):
        if ".lake" in p.parts:
            continue
        txt = p.read_text(encoding="utf-8", errors="replace")
        for mod in imp_re.findall(txt):
            rel = mod.replace(".", "/") + ".lean"
            counts[rel] = counts.get(rel, 0) + 1
    return counts


def _extract_decl_statement(block: str) -> str:
    """Return declaration header/type signature prior to `:= by` / `:=` / `where`."""
    idx_by = block.find(":=")
    idx_wh = block.find(" where")
    cuts = [x for x in (idx_by, idx_wh) if x >= 0]
    return block[: min(cuts)] if cuts else block


def detect_chiral_q_on_bar_even_decls(clean_code: str) -> list[str]:
    """Find declarations taking `(q, qi)` (`q * qi = 1`) or `(q : Rˣ)` whose statement mentions
    bar-even combinations (`q + qi`, `(q - qi)^2`, `[n]_q`, etc.) and zero asymmetric chiral terms."""
    matches = list(DECL_HEAD_RE.finditer(clean_code))
    flagged: list[str] = []
    for idx, m in enumerate(matches):
        start = m.start()
        end = matches[idx + 1].start() if idx + 1 < len(matches) else len(clean_code)
        stmt = _extract_decl_statement(clean_code[start:end])
        if not RX_Q_QI_BINDER.search(stmt):
            continue
        stmt_wo_binder = RX_Q_QI_BINDER.sub("", stmt)
        if not RX_BAR_EVEN_TOKEN.search(stmt_wo_binder):
            continue
        if RX_CHIRAL_ASYMMETRIC.search(stmt_wo_binder):
            continue
        # Check if bare `q` or `qi` appears outside the bar-even patterns
        scrubbed = RX_BAR_EVEN_TOKEN.sub(" ", stmt_wo_binder)
        # Remove binder declarations like `(q qi : R)` or `{q qi : R}`
        scrubbed = re.sub(r"[\(\{]\s*q(?:\s+qi)?\s*:[^)\}]*[\)\}]", " ", scrubbed)
        if not re.search(r"\b(?:q|qi)\b", scrubbed):
            flagged.append(m.group(2))
    return flagged


def classify_lean_module(rel: str, raw: str, importer_count: int = 0) -> dict[str, Any]:
    no_comments = strip_lean_comments(raw)
    code = NAMESPACE_OR_OPEN_LINE.sub("", IMPORT_LINE.sub("", no_comments))

    matrix_hits = RX_LEAN_MATRIX.findall(code)
    t4_hits = RX_LEAN_T4.findall(code)
    t3_hits = RX_LEAN_T3.findall(code)
    t2_hits = RX_LEAN_T2_RING.findall(code)
    has_qou_carrier = bool(RX_LEAN_QOU_CARRIER.search(code))
    has_qou_api = bool(RX_LEAN_QOU_SPECIFIC_API.search(code))
    has_qu_carrier = bool(RX_LEAN_QU_CARRIER.search(code))
    has_v2_chiral = bool(RX_LEAN_V2_CHIRAL.search(code))

    if t4_hits or t3_hits:
        stratum = "T3_T4"
        sub_stage = "T4" if t4_hits else "T3"
    elif has_qou_carrier or has_qou_api:
        stratum = "A2"
        sub_stage = "A2"
    elif has_qu_carrier:
        stratum = "A1"
        sub_stage = "A1"
    elif has_v2_chiral:
        stratum = "V2"
        sub_stage = "V2"
    elif t2_hits:
        stratum = "V1"
        sub_stage = "V1"
    else:
        stratum = "V0"
        sub_stage = "V0"

    debts: dict[str, Any] = {}

    field_hits = RX_LEAN_FIELD_DEBT.findall(code)
    if field_hits:
        debts["field_on_ring_algebra"] = len(field_hits)

    if stratum == "V2":
        bar_even_decls = detect_chiral_q_on_bar_even_decls(code)
        if bar_even_decls:
            debts["chiral_q_on_bar_even"] = bar_even_decls

    if has_qou_carrier and not has_qou_api:
        debts["overbundled_qou_axiom"] = 1

    fibre_hits = len(matrix_hits) + len(t3_hits)
    if stratum == "T3_T4" and fibre_hits > 0 and not RX_GENUINE_POST_TAU.search(code):
        debts["gratuitous_post_tau_fibre"] = fibre_hits

    return {
        "surface": "lean",
        "path": rel,
        "stratum": stratum,
        "sub_stage": sub_stage,
        "importers": importer_count,
        "debts": debts,
    }


STATEMENT_MD_KINDS = {
    "definition",
    "theorem",
    "lemma",
    "proposition",
    "corollary",
    "conjecture",
    "algorithm",
    "identification",
}


def _scrub_md_for_field_debt(raw: str) -> str:
    s = NON_OA_GENERATED_RE.sub(" ", raw)
    s = RX_MD_NEGATED_OVER_FIELD.sub(" ", s)
    s = RX_MD_PHYSICAL_FIELD.sub(" ", s)
    return s


def classify_md_block(rel: str, raw: str, ts_raw: str) -> dict[str, Any]:
    scrubbed_field = _scrub_md_for_field_debt(raw)
    builder_m = re.search(
        r"\b(definition|theorem|lemma|proposition|corollary|conjecture|remark|example|prose"
        r"|introduction|table|generatedFigure|simulator|diagram|algorithm|identification)\s*\(",
        ts_raw,
    )
    kind = builder_m.group(1) if builder_m else "unknown"

    if RX_MD_T3_T4.search(raw) or RX_MD_FIELD_DEBT.search(scrubbed_field):
        stratum = "T3_T4"
    elif RX_MD_QOU.search(raw) or RX_MD_QOU_SPECIFIC.search(raw):
        stratum = "A2"
    elif RX_MD_QU.search(raw):
        stratum = "A1"
    elif RX_MD_V2.search(raw):
        stratum = "V2"
    elif RX_MD_V1.search(raw):
        stratum = "V1"
    else:
        stratum = "V0"

    debts: dict[str, Any] = {}
    field_matches = RX_MD_FIELD_DEBT.findall(scrubbed_field)
    if field_matches:
        debts["field_on_ring_algebra"] = [m.strip() for m in field_matches]

    stem = Path(rel).stem
    is_qou_defining_block = "quantum-observable-universe" in stem
    if (
        kind in STATEMENT_MD_KINDS
        and not is_qou_defining_block
        and RX_MD_QOU.search(raw)
        and not RX_MD_QOU_SPECIFIC.search(raw)
    ):
        debts["overbundled_qou_axiom"] = 1

    return {
        "surface": "monograph_md",
        "path": rel,
        "kind": kind,
        "stratum": stratum,
        "debts": debts,
    }


def scan_corpus() -> dict[str, Any]:
    importers = count_importers_map()
    lean_items: list[dict[str, Any]] = []
    trans_skipped = 0

    if QOU_LEAN_DIR.exists():
        for p in sorted(QOU_LEAN_DIR.rglob("*.lean")):
            rel = p.relative_to(LEAN_ROOT).as_posix()
            if rel.startswith(TRANS_PREFIX):
                trans_skipped += 1
                continue
            raw = p.read_text(encoding="utf-8", errors="replace")
            lean_items.append(classify_lean_module(rel, raw, importers.get(rel, 0)))

    md_items: list[dict[str, Any]] = []
    for paper_dir in paper_roots(ROOT):
        if not paper_dir.exists():
            continue
        for md_path in sorted(paper_dir.rglob("*.md")):
            if "lean" in md_path.parts or "rendered" in md_path.parts:
                continue
            if md_path.name == "README.md" or md_path.name.endswith("-proof.md"):
                continue
            ts_path = md_path.with_suffix(".ts")
            if not ts_path.exists():
                continue
            ts_raw = ts_path.read_text(encoding="utf-8", errors="replace")
            if re.search(r"\bproof\s*\(", ts_raw):
                continue
            rel_md = md_path.relative_to(ROOT).as_posix()
            raw_md = md_path.read_text(encoding="utf-8", errors="replace")
            md_items.append(classify_md_block(rel_md, raw_md, ts_raw))

    lean_strata = {s: 0 for s in STRATA_ORDER}
    lean_t3_vs_t4 = {"T3": 0, "T4": 0}
    for item in lean_items:
        lean_strata[item["stratum"]] += 1
        if item["sub_stage"] in lean_t3_vs_t4:
            lean_t3_vs_t4[item["sub_stage"]] += 1

    md_strata = {s: 0 for s in STRATA_ORDER}
    for item in md_items:
        md_strata[item["stratum"]] += 1

    debt_counts = {
        "lean": {k: 0 for k in DEBT_CLASSES},
        "monograph_md": {k: 0 for k in DEBT_CLASSES},
        "total_files_or_blocks": {k: 0 for k in DEBT_CLASSES},
    }
    debt_files: dict[str, list[dict[str, Any]]] = {k: [] for k in DEBT_CLASSES}

    for item in lean_items:
        for d_cls, val in item["debts"].items():
            debt_counts["lean"][d_cls] += 1
            debt_counts["total_files_or_blocks"][d_cls] += 1
            weight = len(val) if isinstance(val, list) else int(val)
            debt_files[d_cls].append(
                {
                    "surface": "lean",
                    "path": item["path"],
                    "stratum": item["stratum"],
                    "importers": item["importers"],
                    "weight": weight,
                    "detail": val,
                    "leverage_score": item["importers"] * 25 + min(weight, 30),
                }
            )

    for item in md_items:
        for d_cls, val in item["debts"].items():
            debt_counts["monograph_md"][d_cls] += 1
            debt_counts["total_files_or_blocks"][d_cls] += 1
            weight = len(val) if isinstance(val, list) else int(val)
            is_ch2_ch3 = 1 if "quantum-observable-universes/" in item["path"] else 0
            is_core_ch = 1 if ("braids-and-knots/" in item["path"] or "lifting-and-descent/" in item["path"]) else 0
            debt_files[d_cls].append(
                {
                    "surface": "monograph_md",
                    "path": item["path"],
                    "kind": item["kind"],
                    "stratum": item["stratum"],
                    "importers": 0,
                    "weight": weight,
                    "detail": val,
                    "leverage_score": 250 * is_ch2_ch3 + 100 * is_core_ch + 40 + min(weight, 20),
                }
            )

    for d_cls in DEBT_CLASSES:
        debt_files[d_cls].sort(key=lambda e: (-e["leverage_score"], e["path"]))

    # Stratified top-25 across all 4 debt classes (quotas 7 + 6 + 6 + 6 = 25, backfilled by score)
    quotas = {
        "field_on_ring_algebra": 7,
        "chiral_q_on_bar_even": 6,
        "overbundled_qou_axiom": 6,
        "gratuitous_post_tau_fibre": 6,
    }
    top_25: list[dict[str, Any]] = []
    picked_keys: set[tuple[str, str, str]] = set()
    for d_cls in DEBT_CLASSES:
        for e in debt_files[d_cls][: quotas[d_cls]]:
            k = (d_cls, e["surface"], e["path"])
            picked_keys.add(k)
            top_25.append({"debt_class": d_cls, **e})
    if len(top_25) < 25:
        overflow: list[dict[str, Any]] = []
        for d_cls, entries in debt_files.items():
            for e in entries:
                if (d_cls, e["surface"], e["path"]) not in picked_keys:
                    overflow.append({"debt_class": d_cls, **e})
        overflow.sort(key=lambda e: (-e["leverage_score"], e["debt_class"], e["path"]))
        top_25.extend(overflow[: 25 - len(top_25)])
    top_25.sort(key=lambda e: (-e["leverage_score"], e["debt_class"], e["path"]))

    return {
        "schema": SCHEMA_VERSION,
        "totals": {
            "lean_pre_archimedean_modules": len(lean_items),
            "lean_transcendental_skipped": trans_skipped,
            "monograph_statement_blocks": len(md_items),
        },
        "strata": {
            "lean": lean_strata,
            "lean_t3_t4_split": lean_t3_vs_t4,
            "monograph_md": md_strata,
        },
        "debt_counts": debt_counts,
        "top_25_pullback_targets": top_25[:25],
        "debt_files": {
            k: [
                {"surface": e["surface"], "path": e["path"], "weight": e["weight"]}
                for e in entries
            ]
            for k, entries in debt_files.items()
        },
    }


def build_baseline_payload(report: dict[str, Any]) -> dict[str, Any]:
    files_map: dict[str, dict[str, int]] = {}
    for d_cls in DEBT_CLASSES:
        for e in report["debt_files"][d_cls]:
            files_map.setdefault(e["path"], {})[d_cls] = int(e["weight"])
    sorted_files = {
        k: {c: files_map[k][c] for c in DEBT_CLASSES if c in files_map[k]}
        for k in sorted(files_map)
    }
    return {
        "schema": SCHEMA_VERSION,
        "totals": report["totals"],
        "strata": report["strata"],
        "debt_counts": report["debt_counts"],
        "files": sorted_files,
    }


def print_summary(report: dict[str, Any]) -> None:
    tot = report["totals"]
    ls = report["strata"]["lean"]
    lt = report["strata"]["lean_t3_t4_split"]
    ms = report["strata"]["monograph_md"]
    dc = report["debt_counts"]

    print("=== Vacuum / Aether / QU-vs-QOU-vs-tau Hypothesis Census (qou-dq3c / qou-ae2x) ===")
    print(
        f"Lean modules scanned (T0..T4): {tot['lean_pre_archimedean_modules']} "
        f"(Transcendental T5 skipped: {tot['lean_transcendental_skipped']})"
    )
    print(f"Monograph statement .md blocks scanned: {tot['monograph_statement_blocks']}")
    print("\n1. Canonical 6-Stratum Distribution:")
    print(f"  {'Stratum':<8} {'Lean Modules':>14} {'Monograph .md':>15}")
    for s in STRATA_ORDER:
        extra = f" (T3={lt['T3']}, T4={lt['T4']})" if s == "T3_T4" else ""
        print(f"  {s:<8} {ls[s]:>14} {ms[s]:>15}{extra}")

    print("\n2. Actionable Over-Hypothesis Debt Classes (Files / Blocks):")
    print(f"  {'Debt Class':<28} {'Lean':>8} {'Monograph':>11} {'Total':>8}")
    for k in DEBT_CLASSES:
        print(
            f"  {k:<28} {dc['lean'][k]:>8} {dc['monograph_md'][k]:>11} "
            f"{dc['total_files_or_blocks'][k]:>8}"
        )

    print("\n3. Top 25 Highest-Leverage Pullback Targets:")
    for idx, t in enumerate(report["top_25_pullback_targets"], 1):
        print(
            f"  {idx:2d}. [{t['debt_class']}] ({t['surface']}, {t['stratum']}, "
            f"importers={t['importers']}, weight={t['weight']}) {t['path']}"
        )


def exception_errors(exceptions: dict[str, dict[str, Any]]) -> list[str]:
    """Entries that are not usable: no reason, no count, an unknown key, or a bad count."""
    errors: list[str] = []
    for path, entry in sorted(exceptions.items()):
        if not str(entry.get("reason", "")).strip():
            errors.append(f"EXCEPTION  {path}: no reason")
        counts = {k: v for k, v in entry.items() if k not in ("reason", "pr")}
        if not counts:
            errors.append(f"EXCEPTION  {path}: no debt class")
        for d_cls, val in counts.items():
            if d_cls not in DEBT_CLASSES:
                errors.append(f"EXCEPTION  {path}: unknown debt class {d_cls}")
            elif isinstance(val, bool) or not isinstance(val, int) or val <= 0:
                errors.append(f"EXCEPTION  {path}  {d_cls}: count must be a positive integer")
    return errors


def reviewed_fields(base_ring: dict[str, dict[str, Any]]) -> dict[str, int]:
    """The number of field binders that each file may keep, from the entries with a reason."""
    return {
        path: entry["field-class"]
        for path, entry in base_ring.items()
        if entry.get("field-class", 0) > 0 and str(entry.get("reason", "")).strip()
    }


LEGACY_CROSS_CHAPTER_MD: dict[str, str] = {
    "folio/meqou-geometry-and-mass/mechanics-of-the-aether/reeb-hodge-continuum-maxwell-limit.md": (
        "folio/quantum-observable-universe/quantum-networks-and-entanglement/reeb-hodge-continuum-maxwell-limit.md"
    ),
}
LEGACY_CROSS_CHAPTER_MD_REV: dict[str, str] = {v: k for k, v in LEGACY_CROSS_CHAPTER_MD.items()}


def _legacy_md_key(path: str) -> str | None:
    if path in LEGACY_CROSS_CHAPTER_MD:
        return LEGACY_CROSS_CHAPTER_MD[path]
    m = re.match(r"^folio/meqou-[^/]+/(.+)$", path)
    if m:
        return f"folio/quantum-observable-universe/{m.group(1)}"
    return None


def _lookup_base_debts(path: str, base_files: dict[str, dict[str, int]]) -> dict[str, int]:
    if path in base_files:
        return base_files[path]
    leg = _legacy_md_key(path)
    if leg and leg in base_files:
        return base_files[leg]
    return {}


def _lookup_cur_debts(path: str, cur_files: dict[str, dict[str, int]]) -> tuple[str, dict[str, int], bool]:
    """Return (target_key, current_debts, moved_same_chapter) for a baseline key."""
    if path in cur_files:
        return path, cur_files[path], False
    if path in LEGACY_CROSS_CHAPTER_MD_REV:
        moved = LEGACY_CROSS_CHAPTER_MD_REV[path]
        return path, cur_files.get(moved, {}), False
    m = re.match(r"^folio/quantum-observable-universe/(.+)$", path)
    if m:
        resolved = paper_folder_of(ROOT, m.group(1))
        if resolved and resolved in cur_files:
            return resolved, cur_files[resolved], True
    return path, {}, False


def compare(
    cur_files: dict[str, dict[str, int]],
    base_files: dict[str, dict[str, int]],
    exceptions: dict[str, dict[str, Any]],
    fields: dict[str, int] | None = None,
) -> tuple[list[str], list[str]]:
    """Findings above `baseline + exception` and above the reviewed number of field binders, and
    exceptions larger than the growth they cover."""
    grew: list[str] = []
    stale: list[str] = []
    for path, c_debts in sorted(cur_files.items()):
        b_debts = _lookup_base_debts(path, base_files)
        for d_cls, c_val in c_debts.items():
            b_val = b_debts.get(d_cls, 0)
            e_val = exceptions.get(path, {}).get(d_cls, 0)
            if d_cls == "field_on_ring_algebra" and c_val <= (fields or {}).get(path, 0):
                continue
            if c_val > b_val + e_val:
                word = "GREW " if b_val else "NEW  "
                extra = f", {e_val} excepted" if e_val else ""
                grew.append(f"{word} {path}  {d_cls}: ({b_val} -> {c_val}{extra})")
    for path, entry in sorted(exceptions.items()):
        b_debts = _lookup_base_debts(path, base_files)
        c_debts = cur_files.get(path, {})
        for d_cls in DEBT_CLASSES:
            if d_cls in entry:
                b_val = b_debts.get(d_cls, 0)
                c_val = c_debts.get(d_cls, 0)
                if d_cls == "field_on_ring_algebra" and c_val <= (fields or {}).get(path, 0):
                    growth = 0
                else:
                    growth = max(0, c_val - b_val)
                if entry[d_cls] > growth:
                    stale.append(f"{path}  {d_cls}: {entry[d_cls]} excepted, {growth} found")
    return grew, stale


def run_check(report: dict[str, Any]) -> int:
    if not BASELINE_PATH.exists():
        print(f"ERROR: missing baseline {BASELINE_PATH.relative_to(ROOT)}", file=sys.stderr)
        return 2
    base = json.loads(BASELINE_PATH.read_text(encoding="utf-8"))
    base_files: dict[str, dict[str, int]] = base.get("files", {})
    cur_payload = build_baseline_payload(report)
    cur_files: dict[str, dict[str, int]] = cur_payload["files"]

    exceptions: dict[str, dict[str, Any]] = {}
    if EXCEPTIONS_PATH.exists():
        exceptions = json.loads(EXCEPTIONS_PATH.read_text(encoding="utf-8")).get("files", {})
    errors = exception_errors(exceptions)
    if errors:
        for line in errors:
            print(line)
        print(f"vacuum-aether-axiom-audit: FAIL ({len(errors)} unusable exception entries)")
        return 1

    fields: dict[str, int] = {}
    if BASE_RING_EXCEPTIONS_PATH.exists():
        fields = reviewed_fields(
            json.loads(BASE_RING_EXCEPTIONS_PATH.read_text(encoding="utf-8")).get("files", {})
        )
    grew, stale = compare(cur_files, base_files, exceptions, fields)
    drained = 0
    for path, b_debts in base_files.items():
        _, c_debts, _ = _lookup_cur_debts(path, cur_files)
        for d_cls, b_val in b_debts.items():
            if c_debts.get(d_cls, 0) < b_val:
                drained += 1

    for line in stale:
        print(f"note: exception larger than needed, lower it: {line}")
    for line in grew:
        print(line)
    if grew:
        print(f"vacuum-aether-axiom-audit: FAIL ({len(grew)} new/grown over-hypothesis debt findings)")
        return 1
    print(
        f"vacuum-aether-axiom-audit: clean ({len(DEBT_CLASSES)} debt classes checked; "
        f"{drained} baseline entries drained below ceiling; {len(exceptions)} files with "
        f"hand-reviewed exceptions)"
    )
    return 0


def run_selftest() -> int:
    # 1. V0 ring-free
    r_v0 = classify_lean_module("QOU/PreTranscription/T0Demo.lean", "def idMorph (x : Nat) : Nat := x\n")
    assert r_v0["stratum"] == "V0" and not r_v0["debts"], r_v0

    # 2. V1 vacuum ring
    r_v1 = classify_lean_module(
        "QOU/PreTranscription/T2VacDemo.lean",
        "def chebU {k : Type*} [CommRing k] (d : k) : k := d ^ 2 - 1\n",
    )
    assert r_v1["stratum"] == "V1" and not r_v1["debts"], r_v1

    # 3. V2 chiral_q_on_bar_even detection
    r_v2_debt = classify_lean_module(
        "QOU/Core/BarEvenDemo.lean",
        "theorem t {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) : (q + qi) ^ 2 - (q - qi) ^ 2 = 4 := sorry\n",
    )
    assert r_v2_debt["stratum"] == "V2" and "chiral_q_on_bar_even" in r_v2_debt["debts"], r_v2_debt

    # 4. A2 overbundled_qou_axiom detection (vs namespace exclusion)
    r_ns = classify_lean_module(
        "QOU/Core/NsOnly.lean",
        "namespace QOU.QuantumObservableUniverse\ntheorem x {R : Type*} [CommRing R] (a : R) : a = a := rfl\nend QOU.QuantumObservableUniverse\n",
    )
    assert r_ns["stratum"] == "V1" and "overbundled_qou_axiom" not in r_ns["debts"], r_ns

    r_a2_debt = classify_lean_module(
        "QOU/Core/OverQou.lean",
        "theorem y {R : Type*} [CommRing R] (U : QuantumObservableUniverse R) : U.C = U.C := rfl\n",
    )
    assert r_a2_debt["stratum"] == "A2" and "overbundled_qou_axiom" in r_a2_debt["debts"], r_a2_debt

    # 5. Monograph field_on_ring_algebra detection (aether-parameter-formal-group.md pattern)
    r_md = classify_md_block(
        "folio/meqou-foundations/quantum-observable-universes/aether-parameter-formal-group.md",
        "*For units $q, q'$ of a field, put $\\hbar_q = 1 - q^{-1}$.*",
        "export default lemma({ label: 'lem:test' })",
    )
    assert "field_on_ring_algebra" in r_md["debts"], r_md

    # 6. Exceptions: they cover the reviewed growth above the baseline and nothing more
    cls = "field_on_ring_algebra"
    base = {"a.md": {cls: 2}}
    exc = {"a.md": {cls: 1, "reason": "a dimension over a field"}}
    assert compare({"a.md": {cls: 3}}, base, exc) == ([], [])
    grew, _ = compare({"a.md": {cls: 4}}, base, exc)
    assert len(grew) == 1 and "2 -> 4" in grew[0], grew
    assert compare({"b.md": {cls: 1}}, base, exc)[0], "a finding without an exception must fail"
    assert compare({"a.md": {cls: 2}}, base, exc)[1], "an exception that covers nothing is reported"
    assert exception_errors(exc) == []
    assert exception_errors({"a.md": {cls: 1, "reason": " "}})
    assert exception_errors({"a.md": {"reason": "no count"}})
    assert exception_errors({"a.md": {"field": 1, "reason": "unknown class"}})
    assert exception_errors({"a.md": {cls: 0, "reason": "zero"}})

    # 7. Fields reviewed for the base-ring check: that many binders, that debt class, with a reason
    assert reviewed_fields({"a.lean": {"field-class": 1, "reason": " "}}) == {}
    assert reviewed_fields({"a.lean": {"field-tactic": 1, "reason": "a dimension"}}) == {}
    fields = reviewed_fields({"a.lean": {"field-class": 2, "reason": "a dimension"}})
    assert compare({"a.lean": {cls: 2}}, {}, {}, fields) == ([], [])
    assert compare({"a.lean": {cls: 2}}, {}, {"a.lean": {cls: 2, "reason": "dup"}}, fields)[1], (
        "duplicate exception already covered by base-ring-exceptions is reported stale"
    )
    assert compare({"a.lean": {cls: 3}}, {}, {}, fields)[0], "one more field must fail"
    assert compare({"a.lean": {"gratuitous_post_tau_fibre": 1}}, {}, {}, fields)[0]
    assert compare({"b.lean": {cls: 1}}, {}, {}, fields)[0]

    # 8. Field binder without Matrix/Module is not double-counted as gratuitous_post_tau_fibre
    r_fld_only = classify_lean_module(
        "QOU/Core/FieldOnlyDemo.lean",
        "theorem inv_ne {K : Type*} [Field K] {x : K} (hx : x ≠ 0) : x * x⁻¹ = 1 := mul_inv_cancel₀ hx\n",
    )
    assert r_fld_only["stratum"] == "T3_T4"
    assert r_fld_only["debts"] == {"field_on_ring_algebra": 1}, r_fld_only

    # 9. Genuine CommRing comodule / multilinear modules are not gratuitous_post_tau_fibre,
    #    and physical fields / prose intros do not trigger monograph false positives.
    r_comod = classify_lean_module(
        "QOU/Core/ComodDemo.lean",
        "def coact {R A M : Type*} [CommRing R] [Coalgebra R A] [AddCommGroup M] [Module R M] [Comodule R A M] : M →ₗ[R] TensorProduct R A M := sorry\n",
    )
    assert r_comod["stratum"] == "T3_T4" and not r_comod["debts"], r_comod
    r_phys_md = classify_md_block(
        "folio/meqou-foundations/dynamics-of-the-vacuum/phys-demo.md",
        "The expectation of a field theory in a magnetic field holds over any commutative ring, not only over a field.",
        "export default prose({ label: 'prose:demo' })",
    )
    assert not r_phys_md["debts"], r_phys_md
    r_intro_qou = classify_md_block(
        "folio/meqou-foundations/braids-and-knots/thread-demo.md",
        "This chapter introduces the [quantum observable universe](#meqou-foundations:def:quantum-observable-universe).",
        "export default introduction({ label: 'intro:demo' })",
    )
    assert not r_intro_qou["debts"], r_intro_qou

    print("selftest ok (10 fixtures)")
    return 0


def main() -> int:
    parser = argparse.ArgumentParser(description="Vacuum / Aether / QU-vs-QOU-vs-tau hypothesis classifier & ratchet.")
    parser.add_argument("--summary", action="store_true", help="Print stratum & debt summary table.")
    parser.add_argument("--json", nargs="?", const="-", default=None, help="Write full JSON report to PATH (or '-' for stdout).")
    parser.add_argument("--write-baseline", action="store_true", help="Write initial baseline JSON.")
    parser.add_argument("--force", action="store_true", help="Allow overwriting existing baseline with --write-baseline.")
    parser.add_argument("--shrink", action="store_true", help="Monotonically lower baseline entries.")
    parser.add_argument("--check", action="store_true", help="Fail if any debt entry is new or grew vs baseline.")
    parser.add_argument("--selftest", action="store_true", help="Run built-in unit tests.")
    args = parser.parse_args()

    if args.selftest:
        return run_selftest()

    report = scan_corpus()

    if args.write_baseline:
        if BASELINE_PATH.exists() and not args.force:
            print(f"ERROR: {BASELINE_PATH} exists (use --shrink or --force)", file=sys.stderr)
            return 2
        BASELINE_PATH.parent.mkdir(parents=True, exist_ok=True)
        payload = build_baseline_payload(report)
        BASELINE_PATH.write_text(json.dumps(payload, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote baseline: {BASELINE_PATH.relative_to(ROOT)}")

    if args.shrink:
        if not BASELINE_PATH.exists():
            print(f"ERROR: missing baseline {BASELINE_PATH}", file=sys.stderr)
            return 2
        old = json.loads(BASELINE_PATH.read_text(encoding="utf-8"))
        cur = build_baseline_payload(report)
        old_files: dict[str, dict[str, int]] = old.get("files", {})
        cur_files: dict[str, dict[str, int]] = cur["files"]
        shrunk_files: dict[str, dict[str, int]] = {}
        lowered = 0
        for path in sorted(old_files):
            b_debts = old_files[path]
            target_key, c_debts, _ = _lookup_cur_debts(path, cur_files)
            new_debts: dict[str, int] = {}
            for d_cls in DEBT_CLASSES:
                if d_cls not in b_debts:
                    continue
                b_val = b_debts[d_cls]
                c_val = c_debts.get(d_cls, 0)
                m_val = min(b_val, c_val)
                if m_val < b_val:
                    lowered += 1
                if m_val > 0:
                    new_debts[d_cls] = m_val
            if new_debts:
                shrunk_files[target_key] = new_debts
        shrunk_files = {k: shrunk_files[k] for k in sorted(shrunk_files)}
        old["files"] = shrunk_files
        old["totals"] = cur["totals"]
        old["strata"] = cur["strata"]
        old["debt_counts"] = cur["debt_counts"]
        BASELINE_PATH.write_text(json.dumps(old, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Shrank baseline {BASELINE_PATH.relative_to(ROOT)}: {lowered} entries lowered.")

    if args.json is not None:
        txt = json.dumps(report, indent=2, ensure_ascii=False)
        if args.json == "-":
            print(txt)
        else:
            Path(args.json).write_text(txt + "\n", encoding="utf-8")

    if args.check:
        return run_check(report)

    if args.summary or (args.json is None and not args.write_baseline and not args.shrink):
        print_summary(report)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
