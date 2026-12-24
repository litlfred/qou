#!/usr/bin/env python3
"""Pre-transcription functor-boundary audit and drain-only ratchet
(owner 2026-12-08: stability milestone qou-5vkl / qou-pt00 / qou-pt01).

Classifies every non-transcendental Lean module under
`folio/quantum-observable-universe/lean/QOU/` (outside `QOU/Transcendental/`,
which is Stage `T5`) along the Bruguières–Bressler 6-stage functor-boundary
spine `T0 -> T1 -> T2 -> T3 -> T4 (-> T5)`:

  T0 (0)  Ring-free braided monoidal / combinatorial aether `(C, A)`:
          no CommRing/Ring/Semiring/Algebra/Preadditive/Linear,
          no Setoid/Quotient, no Module/LinearMap/ModuleCat, no Matrix/Field.
  T1 (1)  Ring-free observable quotient / Bruguières congruence `C_τ`:
          Setoid / Quotient / ObservableQuotient / BruguieresTensorCongruence,
          with zero ring, linear, module, matrix, or field structure.
  T2 (2)  Pre-fibre R-linear chiral braided / Bressler algebroid-gerbe `D_R`
          and `[CommRing R]` / `[Ring E] [Algebra R E]` algebra:
          CommRing / Ring / Semiring / Algebra / Preadditive / Linear /
          Polynomial / Ideal / ZMod, with zero Module, LinearMap, ModuleCat,
          TensorProduct, Matrix, or Field.
  T3 (3)  Post-transcription basis-free module / comodule fibre `R-Mod`:
          Module / LinearMap / ModuleCat / Submodule / TensorProduct,
          with zero Matrix or Field.
  T4 (4)  Coordinate matrix / field realization `Mat_n(R)` / `[Field K]`:
          Matrix / `!![...]` / `[Field ...]` / `field_simp`.

Two strict rules in `--check`:
  1. Hard pre-transcription boundary zones under `QOU/PreTranscription/`:
       - `QOU/PreTranscription/T0*` must classify as stage <= 0 (`T0`)
       - `QOU/PreTranscription/T1*` must classify as stage <= 1 (`T1`)
       - `QOU/PreTranscription/T2*` must classify as stage <= 2 (`T2`)
     Any crossing prints `NEW <path> pre-transcription-zone: ...` and exits 1.
  2. Drain-only stage ratchet on tracked corpus modules
     (`docs/audits/pre-transcription-baseline.json`):
     if a tracked module regresses to a higher stage (`stage > base[path]`),
     prints `GREW <path> stage: <b> -> <stage>` and exits 1.
     Brand-new feature modules outside `QOU/PreTranscription/` are not blocked
     by `--check`, so parallel feature PRs adding `[CommRing R]` (`T2`) modules
     pass `strangler-ratchet-diff.py` without baseline churn.

Modes
  (default)        print stage summary across QOU/
  --check          enforce PreTranscription zones and stage non-regression
  --write          write initial baseline JSON (refuses if present unless --force)
  --shrink         lower tracked baseline stages where modules moved toward T0
  --triage PATH    write full markdown boundary census and qou-pt02 uplift candidates
  --selftest       run built-in classifier and comment-stripper fixtures
"""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LEAN = ROOT / "folio/quantum-observable-universe/lean"
QOU_DIR = LEAN / "QOU"
TRANS_PREFIX = "QOU/Transcendental/"
PRE_PREFIX = "QOU/PreTranscription/"
BASELINE = ROOT / "docs/audits/pre-transcription-baseline.json"
SCHEMA = "pre-transcription-audit/v1"

STAGE_NAMES = {
    0: "T0 (ring-free braided/combinatorial)",
    1: "T1 (ring-free observable quotient)",
    2: "T2 (pre-fibre R-linear / CommRing)",
    3: "T3 (basis-free R-Mod / LinearMap)",
    4: "T4 (coordinate Matrix / Field)",
}

IMPORT_LINE = re.compile(r"^import\s+\S+[^\n]*$", re.M)

RX_T4 = re.compile(
    r"\bMatrix\b|!!\[|\[\s*(?:Field|DivisionRing|LinearOrderedField|IsROrC|RCLike)\b|\bfield_simp\b"
)
RX_T3 = re.compile(
    r"\bModuleCat\b|\bLinearMap\b|→ₗ\[|→ₛₗ\[|≃ₗ\[|\[\s*Module\b|\bModule\.|\bSubmodule\b"
    r"|\bTensorProduct\b|⊗\["
)
RX_T2 = re.compile(
    r"\[\s*(?:CommRing|Ring|Semiring|CommSemiring|Algebra|Preadditive|Linear)\b"
    r"|\bCategoryTheory\.Linear\b|\bFunctor\.Linear\b"
    r"|\bPolynomial\b|\bLaurentPolynomial\b|\bPowerSeries\b|\bMvPolynomial\b"
    r"|\bIdeal\b|\bZMod\b|→\+\*|\bRingHom\b|≃\+\*|\bRingEquiv\b|\bℤ\b|\bℚ\b"
)
RX_T1 = re.compile(
    r"\bSetoid\b|\bQuotient\b|\bQuot\b|\bObservableQuotient\b|\bBruguieresTensorCongruence\b"
)

ZONE_RULES = (
    ("QOU/PreTranscription/T0", 0),
    ("QOU/PreTranscription/T1", 1),
    ("QOU/PreTranscription/T2", 2),
    ("QOU/PreTranscription/T3", 3),
)


def strip_comments(src: str) -> str:
    out, i, depth, n = [], 0, 0, len(src)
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


def classify_code(raw: str) -> dict:
    code = IMPORT_LINE.sub("", strip_comments(raw))
    t4 = RX_T4.findall(code)
    t3 = RX_T3.findall(code)
    t2 = RX_T2.findall(code)
    t1 = RX_T1.findall(code)
    if t4:
        stage = 4
    elif t3:
        stage = 3
    elif t2:
        stage = 2
    elif t1:
        stage = 1
    else:
        stage = 0
    return {
        "stage": stage,
        "t4_hits": len(t4),
        "t3_hits": len(t3),
        "t2_hits": len(t2),
        "t1_hits": len(t1),
        "sample_t4": sorted(set(t4))[:4],
        "sample_t3": sorted(set(t3))[:4],
    }


def expected_zone_max(rel: str) -> int | None:
    for prefix, max_stage in ZONE_RULES:
        if rel.startswith(prefix):
            return max_stage
    return None


def scan_all() -> tuple[dict[str, dict], int]:
    results: dict[str, dict] = {}
    trans_count = 0
    if not QOU_DIR.exists():
        return results, 0
    for p in sorted(QOU_DIR.rglob("*.lean")):
        rel = p.relative_to(LEAN).as_posix()
        if rel.startswith(TRANS_PREFIX):
            trans_count += 1
            continue
        results[rel] = classify_code(p.read_text(encoding="utf-8", errors="replace"))
    return results, trans_count


def zone_violations(results: dict[str, dict]) -> list[tuple[str, int, int]]:
    bad = []
    for rel, info in sorted(results.items()):
        zmax = expected_zone_max(rel)
        if zmax is not None and info["stage"] > zmax:
            bad.append((rel, zmax, info["stage"]))
    return bad


def write_triage(path: Path, results: dict[str, dict], trans_count: int) -> None:
    by_stage = {s: 0 for s in range(5)}
    by_dir: dict[str, dict[int, int]] = {}
    for rel, info in results.items():
        s = info["stage"]
        by_stage[s] += 1
        parts = rel.split("/")
        dom = parts[1] if len(parts) > 2 else "(root)"
        row = by_dir.setdefault(dom, {0: 0, 1: 0, 2: 0, 3: 0, 4: 0})
        row[s] += 1

    total_non_trans = len(results)
    total_all = total_non_trans + trans_count
    lines = [
        "# Pre-Transcription Functor-Boundary Triage (`T0..T5`)",
        "",
        "Generated by `python3 scripts/pre-transcription-audit.py --triage docs/audits/pre-transcription-triage.md`",
        "(stability milestone `qou-5vkl` / epic `qou-pt00` / bean `qou-pt01`).",
        "",
        "## 1. Corpus-Wide `T0..T5` Stage Summary",
        "",
        f"- **Total `QOU/` Lean modules scanned:** `{total_all}` "
        f"(`{total_non_trans}` pre-Archimedean `T0..T4` + `{trans_count}` Stage `T5` inside `QOU/Transcendental/`)",
        f"- **`T0` Ring-free braided / combinatorial (`0` ring, `0` `+`, `0` module, `0` matrix):** `{by_stage[0]}`",
        f"- **`T1` Ring-free observable quotient / Bruguières congruence (`Setoid` / `Quotient`):** `{by_stage[1]}`",
        f"- **`T2` Pre-fibre `R`-linear chiral braided / `[CommRing R]` algebra (`0` `Module`/`LinearMap`/`Matrix`/`Field`):** `{by_stage[2]}`",
        f"- **`T3` Post-transcription basis-free `R-Mod` / `LinearMap` fibre (`0` `Matrix`/`Field`):** `{by_stage[3]}`",
        f"- **`T4` Coordinate `Matrix` / `[Field]` realization:** `{by_stage[4]}`",
        f"- **`T5` Archimedean `QOU/Transcendental/` realisation (`ℝ`/`ℂ`/analysis):** `{trans_count}`",
        "",
        "## 2. `QOU/PreTranscription/` Hard Boundary Zone Verification",
        "",
        "| Module | Zone ceiling | Measured stage | Verdict |",
        "|---|---:|---:|---|",
    ]
    for rel, info in sorted(results.items()):
        if not rel.startswith(PRE_PREFIX):
            continue
        zmax = expected_zone_max(rel)
        zstr = f"`<= T{zmax}`" if zmax is not None else "`n/a`"
        ok = "PASS" if (zmax is None or info["stage"] <= zmax) else "FAIL"
        lines.append(f"| `{rel}` | {zstr} | `T{info['stage']}` | {ok} |")

    lines += [
        "",
        "## 3. Stage Distribution by `QOU/<Domain>/` Subdirectory",
        "",
        "| Domain | `T0` | `T1` | `T2` | `T3` | `T4` | Total (`T0..T4`) |",
        "|---|---:|---:|---:|---:|---:|---:|",
    ]
    for dom, row in sorted(by_dir.items(), key=lambda kv: (-sum(kv[1].values()), kv[0])):
        tot = sum(row.values())
        lines.append(
            f"| `{dom}` | {row[0]} | {row[1]} | {row[2]} | {row[3]} | {row[4]} | {tot} |"
        )

    # Top T3 -> T2 uplift candidates (<= 4 T3 hits, 0 T4 hits), grouped across domains
    t3_cands = [
        (rel, info)
        for rel, info in results.items()
        if info["stage"] == 3 and 1 <= info["t3_hits"] <= 4
    ]
    t3_cands.sort(key=lambda kv: (kv[1]["t3_hits"], kv[0]))

    # Top T4 -> T2/T3 uplift candidates (<= 3 T4 hits)
    t4_cands = [
        (rel, info)
        for rel, info in results.items()
        if info["stage"] == 4 and 1 <= info["t4_hits"] <= 3
    ]
    t4_cands.sort(key=lambda kv: (kv[1]["t4_hits"], kv[1]["t3_hits"], kv[0]))

    lines += [
        "",
        "## 4. Priority `T3 -> T2` Pre-Fibre Uplift Candidates for `qou-pt02` (`1..4` `T3` tokens, `0` `Matrix`/`Field`)",
        "",
        f"Total low-touch `T3 -> T2` candidates (`<= 4` module/linear-map tokens): `{len(t3_cands)}`.",
        "",
        "| Module | `T3` hits | Sample `T3` tokens | Target uplift |",
        "|---|---:|---|---|",
    ]
    for rel, info in t3_cands[:40]:
        toks = ", ".join(f"`{t}`" for t in info["sample_t3"]) or "`Module`"
        lines.append(
            f"| `{rel}` | {info['t3_hits']} | {toks} | `[Preadditive D] [Linear R D]` or `[Ring E] [Algebra R E]` (`T2`) |"
        )

    lines += [
        "",
        "## 5. Priority `T4 -> T2/T3` Coordinate-Removal Candidates for `qou-pt02` (`1..3` `T4` tokens)",
        "",
        f"Total low-touch `T4 -> T2/T3` candidates (`<= 3` matrix/field tokens): `{len(t4_cands)}`.",
        "",
        "| Module | `T4` hits | `T3` hits | Sample `T4` tokens | Target uplift |",
        "|---|---:|---:|---|---|",
    ]
    for rel, info in t4_cands[:40]:
        toks = ", ".join(f"`{t}`" for t in info["sample_t4"]) or "`Matrix`"
        tgt = "`T2` (`[CommRing R]`)" if info["t3_hits"] == 0 else "`T3` (`R-Mod`)"
        lines.append(f"| `{rel}` | {info['t4_hits']} | {info['t3_hits']} | {toks} | {tgt} |")

    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"wrote {path}: {total_non_trans} T0..T4 modules + {trans_count} T5 modules")


SELFTEST_FIXTURES = [
    (
        "import Mathlib.CategoryTheory.Monoidal.Braided.Basic\n"
        "/-- Matrix CommRing ModuleCat [Field K] in docstring ignored -/\n"
        "theorem pure_t0 {C : Type*} [Category C] (X : C) : 𝟙 X = 𝟙 X := rfl\n",
        0,
    ),
    (
        "def q (S : Setoid α) (x : α) : Quotient S := Quotient.mk S x\n",
        1,
    ),
    (
        "import Mathlib.Tactic.Module\n"
        "theorem ring_id {R : Type*} [CommRing R] (x : R) : x + 0 = x := add_zero x\n",
        2,
    ),
    (
        "theorem mod_id {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M] (m : M) : m = m := rfl\n",
        3,
    ),
    (
        "def mat2 {R : Type*} [CommRing R] : Matrix (Fin 2) (Fin 2) R := 1\n",
        4,
    ),
    (
        "theorem fld {K : Type*} [Field K] (x : K) : x = x := rfl\n",
        4,
    ),
]


def selftest() -> int:
    bad = 0
    for idx, (src, want) in enumerate(SELFTEST_FIXTURES):
        got = classify_code(src)["stage"]
        if got != want:
            bad += 1
            print(f"FAIL fixture {idx}: got T{got}, want T{want}")
    zbad = zone_violations({
        "QOU/PreTranscription/T0RingFree.lean": {"stage": 0},
        "QOU/PreTranscription/T1ObservableQuotient.lean": {"stage": 1},
        "QOU/PreTranscription/T2BraidedPreFibre.lean": {"stage": 2},
        "QOU/PreTranscription/T0Leaky.lean": {"stage": 2},
    })
    if zbad != [("QOU/PreTranscription/T0Leaky.lean", 0, 2)]:
        bad += 1
        print(f"FAIL zone_violations: {zbad}")
    print(f"selftest: {len(SELFTEST_FIXTURES) + 1 - bad}/{len(SELFTEST_FIXTURES) + 1} passed")
    return 1 if bad else 0


def main() -> int:
    args = sys.argv[1:]
    if "--selftest" in args:
        return selftest()

    results, trans_count = scan_all()
    if "--triage" in args:
        tpath = Path(args[args.index("--triage") + 1])
        if not tpath.is_absolute():
            tpath = ROOT / tpath
        write_triage(tpath, results, trans_count)

    if "--write" in args:
        if BASELINE.exists() and "--force" not in args:
            print(f"refusing to overwrite {BASELINE.relative_to(ROOT)} without --force (use --shrink)")
            return 2
        files = {
            rel: {"stage": info["stage"]}
            for rel, info in sorted(results.items())
            if info["stage"] >= 3
        }
        BASELINE.parent.mkdir(parents=True, exist_ok=True)
        BASELINE.write_text(
            json.dumps({"schema": SCHEMA, "files": files}, indent=1, ensure_ascii=False) + "\n",
            encoding="utf-8",
        )
        print(f"wrote {BASELINE.relative_to(ROOT)}: {len(files)} T3..T4 post-transcription modules tracked")
        return 0

    if "--shrink" in args:
        if not BASELINE.exists():
            print(f"missing {BASELINE.relative_to(ROOT)}; run --write first")
            return 2
        data = json.loads(BASELINE.read_text(encoding="utf-8"))
        base = data.get("files", {})
        new_files = {}
        lowered = 0
        for rel, entry in sorted(base.items()):
            bstage = entry["stage"] if isinstance(entry, dict) else int(entry)
            if rel not in results:
                lowered += 1
                continue
            cur = results[rel]["stage"]
            kept = min(bstage, cur)
            if kept < bstage:
                lowered += 1
            if kept >= 3:
                new_files[rel] = {"stage": kept}
        BASELINE.write_text(
            json.dumps({"schema": SCHEMA, "files": new_files}, indent=1, ensure_ascii=False) + "\n",
            encoding="utf-8",
        )
        print(f"shrunk {BASELINE.relative_to(ROOT)}: lowered/removed {lowered}, remaining {len(new_files)}")
        return 0

    if "--check" in args:
        if not BASELINE.exists():
            print(f"missing {BASELINE.relative_to(ROOT)}")
            return 2
        base_raw = json.loads(BASELINE.read_text(encoding="utf-8")).get("files", {})
        base = {
            k: (v["stage"] if isinstance(v, dict) else int(v))
            for k, v in base_raw.items()
        }
        zbad = zone_violations(results)
        for rel, zmax, got in zbad:
            print(f"NEW  {rel}  pre-transcription-zone: expected <= T{zmax}, got T{got}")
        new_post = []
        for rel, info in sorted(results.items()):
            cur = info["stage"]
            if cur >= 3 and rel not in base:
                new_post.append((rel, cur))
                print(f"NEW  {rel}  post-transcription: T{cur}")
        grew = []
        drained = []
        for rel, bstage in sorted(base.items()):
            if rel not in results:
                drained.append((rel, bstage, 0))
                continue
            cur = results[rel]["stage"]
            if cur > bstage:
                grew.append((rel, bstage, cur))
            elif cur < bstage:
                drained.append((rel, bstage, cur))
        for rel, bstage, cur in grew:
            print(f"GREW  {rel}  stage: {bstage} -> {cur}")
        for rel, bstage, cur in drained:
            print(f"DRAINED  {rel}  stage: {bstage} -> {cur}  (run --shrink)")
        counts = {s: sum(1 for v in results.values() if v["stage"] == s) for s in range(5)}
        print(
            f"pre-transcription: T0={counts[0]} T1={counts[1]} T2={counts[2]} "
            f"T3={counts[3]} T4={counts[4]} T5={trans_count}; "
            f"zone violations {len(zbad)}, new {len(new_post)}, grew {len(grew)}, drained {len(drained)}"
        )
        return 1 if (zbad or new_post or grew) else 0

    counts = {s: sum(1 for v in results.values() if v["stage"] == s) for s in range(5)}
    print(f"QOU modules: {len(results)} T0..T4 + {trans_count} T5 (Transcendental)")
    for s in range(5):
        print(f"  {STAGE_NAMES[s]}: {counts[s]}")
    zbad = zone_violations(results)
    print(f"  QOU/PreTranscription/ zone violations: {len(zbad)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
