#!/usr/bin/env python3
"""External-formula, published-fit & external-input strangler ratchet (F22–F30).

Strangulation milestone guard (owner 2026-12-25):
  - Comparing a QOU prediction against external experimental metrology
    (CODATA 2022, PDG 2024, AME2020, NuFIT, Planck 2018, FLAG 2024, LIGO/NICER)
    on the observed target side is always permitted (with citation & provenance).
  - Pulling in outside-literature continuum formulas, published empirical/universal
    fits, or external numerical inputs INSIDE a prediction (F22–F30) is strangler
    debt. The frozen baseline `docs/audits/external-formula-baseline.json` only
    drains downward as each F22–F30 dependency is derived from QOU.

Usage:
  python3 scripts/external-formula-ratchet.py --check
  python3 scripts/external-formula-ratchet.py --write      # regenerate/shrink baseline
  python3 scripts/external-formula-ratchet.py --self-test  # negative-control tests
"""
from __future__ import annotations

import argparse
import json
import re
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
BASELINE_REL = "docs/audits/external-formula-baseline.json"
SCAN_DIRS = ("computations/standard_model", "computations/nuclear")

# Exact F22–F30 external-formula / published-fit / external-input signatures.
# NOTE: Pure experimental comparison targets (*_exp, *_ref) are allowed; these
# patterns track probes that import or evaluate outside formulas, published fits,
# or external numerical inputs inside the model prediction itself.
F_RULES: dict[str, tuple[str, ...]] = {
    "F22": (
        r"\bACFW(?:_|\b)",
        r"Awramik",
        r"Delta_alpha_had5_PDG",
        r"Delta_alpha_had5_KNT19",
        r"delta_alpha_had_mtau",
        r"Delta_alpha_had\w*\s*=\s*0\.0276",
        r"da_had5\s*=\s*(?:flint\.)?arb\(\"0\.0276",
        r'COMPARISON_BOUNDARY_EXPERIMENTAL\["Delta_alpha_had5"\]',
        r"Delta_alpha_had5_MZ_boundary",
    ),
    "F23": (
        r"f_D_FLAG",
        r"f_Bs_FLAG",
        r"F_B_flag",
        r"F_D_flag",
        r"chiQCD",
        r"\bCT18\b",
        r"\bNNPDF\b",
        r"\bCLN\b",
        r"Buras",
        r"Misiak",
        r"sigma_s\s*=",
    ),
    "F24": (
        r"Baym-Pethick",
        r"\bBPS\b",
        r"Negele-Vautherin",
        r"Chan-Sham-Leung",
        r"Andersson-Kokkotas",
        r"Bauswein",
        r"Yagi-Yunes",
        r"Rezzolla-Takami",
    ),
    "F25": (
        r"\bSGPR\b",
        r"DELTA_R_V_(?:SGPR|CIRIGLIANO|MA2024)",
        r"ext_(?:sgpr|seng|cirigliano|ma2024|marciano_sirlin)",
        r"\b(?:Delta_R_V|DELTA_R_V|drv_sgpr|drv_ext|delta_rv_ext)\w*\s*=\s*(?:(?:flint\.)?arb|mp\.mpf)?\(?\"?0\.024(?:67|26|39)",
        r"delta_NS",
        r"dNS_ht",
        r"dC_sm\s*=",
        r"delta_C_SMSW",
        r"M_0nu",
    ),
    "F26": (
        r"G_N_CODATA",
        r"G_N_SI\s*=",
        r"GM_sun",
    ),
    "F27": (
        r"T_CMB\s*=",
        r"Bryan-Norman",
        r"Hu-Sugiyama",
        r"Omega_b_h2",
        r"Omega_m_h2",
        r"H_0_Planck",
    ),
    "F28": (
        r"1\.045e-15",
        r"r_Z_m\s*=",
        r"mu_p_codata_nm",
        r"mu_p_CODATA",
    ),
    "F29": (
        r"Stefan-Boltzmann",
        r"Josephson",
        r"QuantumHall",
        r"Abrikosov",
        r"Dulong-Petit",
        r"Euler-Heisenberg",
        r"casimir_force",
        r"Bekenstein",
        r"\bKSS\b",
        r"Landauer",
        r"Margolus-Levitin",
        r"Kompaneets",
        r"Peebles",
        r"Weinberg-Tomozawa",
        r"Gasser-Leutwyler",
        r"\bDGMLY\b",
        r"Witten-Veneziano",
        r"Di Vecchia",
        r"\bKSRF\b",
        r"Van Royen",
        r"Becchi-Morpurgo",
        r"Jezabek-Kuhn",
        r"Marciano-Sirlin",
        r"Berman-Sirlin",
        r"van Ritbergen",
        r"Peters-Mathews",
        r"Starobinsky",
        r"LandauLevels",
        r"Aharonov-Bohm",
        r"Lane-Emden",
        r"Chandrasekhar",
        r"Eddington",
        r"Gounaris-Sakurai",
        r"Grossman-Nir",
        r"Martin-de Rafael",
        r"Lee-Quigg-Thacker",
        r"Callan-Gross",
        r"Crewther",
    ),
    "F30": (
        r"Q_alpha_AME",
        r"M_pi_PDG",
        r"M_K_PDG",
        r"M_B_PDG",
        r"M_D_PDG",
        r"M_rho_PDG",
        r"M_Z_PDG",
        r"M_W_PDG",
    ),
}

COMPILED = {fid: [re.compile(p) for p in pats] for fid, pats in F_RULES.items()}
# Case-insensitive twins: reported by --case-report only (warn), never gating.
COMPILED_CI = {fid: [re.compile(p, re.IGNORECASE) for p in pats] for fid, pats in F_RULES.items()}

# Rename guard. For every baselined (file, tag) the baseline records the numeric
# literals (>= 4 significant digits) on the lines that matched the tag. A tag that
# disappears from a file while one of its recorded literals is still in that file
# is a rename, not a drain: --check fails on it and --write refuses to drop it.
_NUM_RE = re.compile(r"(?<![\w.])(\d+\.\d+(?:[eE][-+]?\d+)?|\d+[eE][-+]?\d+)")


def _sig_digits(lit: str) -> int:
    mant = re.split(r"[eE]", lit)[0].replace(".", "").lstrip("0")
    return len(mant)


def tag_fingerprints(txt: str, fid: str) -> list[str]:
    lits: set[str] = set()
    for line in txt.splitlines():
        if any(r.search(line) for r in COMPILED[fid]):
            for m in _NUM_RE.finditer(line):
                if _sig_digits(m.group(1)) >= 4:
                    lits.add(m.group(1))
    return sorted(lits)


def _file_text(root: Path, rel: str) -> str:
    p = root / rel
    return p.read_text(encoding="utf-8", errors="ignore") if p.is_file() else ""


def renamed_tags(root: Path, base_fp: dict[str, dict[str, list[str]]],
                 cur: dict[str, list[str]]) -> list[str]:
    out: list[str] = []
    for rel, tags in sorted(base_fp.items()):
        txt = _file_text(root, rel)
        if not txt:
            continue
        for tag, lits in sorted(tags.items()):
            if tag in cur.get(rel, []):
                continue
            still = [x for x in lits if re.search(r"(?<![\w.])" + re.escape(x) + r"(?![\w])", txt)]
            if still:
                out.append(f"RENAMED {rel} {tag} (tag gone but value {', '.join(still[:3])} still present)")
    return out

_F29_LEAN_REF_RE = re.compile(
    r"\bQOU[./](StandardModel|Nuclear)[./](QOUSubstrate[A-Za-z0-9_]+)(?:\.lean)?\b"
)
_F29_WITNESS_REF_RE = re.compile(r"\b(qou-substrate-[a-z0-9-]+\.witness\.json)\b")
_LEAN_IMPORT_RE = re.compile(r"^\s*import\s+(QOU\.(?:StandardModel|Nuclear)\.QOUSubstrate[A-Za-z0-9_]+)\s*$", re.M)
_LEAN_BAD_TOKEN_RE = re.compile(r"\b(?:sorry|admit)\b")
_LEAN_CUSTOM_AXIOM_RE = re.compile(r"^\s*(?:private\s+|protected\s+)?axiom\b", re.M)


def _strip_lean_comments(src: str) -> str:
    """Strip Lean 4 nested /- ... -/ block comments and -- line comments."""
    out: list[str] = []
    i = 0
    n = len(src)
    depth = 0
    while i < n:
        if depth == 0:
            if src[i : i + 2] == "/-":
                depth = 1
                i += 2
                continue
            if src[i : i + 2] == "--":
                nl = src.find("\n", i)
                if nl == -1:
                    break
                out.append("\n")
                i = nl + 1
                continue
            out.append(src[i])
            i += 1
        else:
            if src[i : i + 2] == "/-":
                depth += 1
                i += 2
            elif src[i : i + 2] == "-/":
                depth -= 1
                i += 2
            else:
                if src[i] == "\n":
                    out.append("\n")
                i += 1
    return "".join(out)


def _has_raw_json_float(obj: object) -> bool:
    if isinstance(obj, float):
        return True
    if isinstance(obj, dict):
        return any(_has_raw_json_float(v) for v in obj.values())
    if isinstance(obj, list):
        return any(_has_raw_json_float(v) for v in obj)
    return False


def _load_qou_substrate_imports(root: Path) -> set[str]:
    qou_lean = root / "folio" / "quantum-observable-universe" / "lean" / "QOU.lean"
    if not qou_lean.is_file():
        return set()
    return set(_LEAN_IMPORT_RE.findall(qou_lean.read_text(encoding="utf-8", errors="ignore")))


def _verify_f29_substrate_bridge(
    root: Path,
    probe_txt: str,
    qou_imports: set[str],
    lean_cache: dict[tuple[str, str], bool],
    witness_cache: dict[str, bool],
) -> bool:
    """Verify F29 discharge strictly via sorry-free, axiom-free Lean 4 module(s) in QOU.lean
    plus passing, 0-float companion qou-substrate-*.witness.json certificate(s)."""
    lean_refs = sorted(set(_F29_LEAN_REF_RE.findall(probe_txt)))
    witness_refs = sorted(set(_F29_WITNESS_REF_RE.findall(probe_txt)))
    if not lean_refs or not witness_refs:
        return False

    for subdir, mod_name in lean_refs:
        key = (subdir, mod_name)
        if key not in lean_cache:
            fq = f"QOU.{subdir}.{mod_name}"
            lean_path = root / "folio" / "quantum-observable-universe" / "lean" / "QOU" / subdir / f"{mod_name}.lean"
            ok = False
            if fq in qou_imports and lean_path.is_file():
                stripped = _strip_lean_comments(lean_path.read_text(encoding="utf-8", errors="ignore"))
                ok = (not _LEAN_BAD_TOKEN_RE.search(stripped)) and (not _LEAN_CUSTOM_AXIOM_RE.search(stripped))
            lean_cache[key] = ok
        if not lean_cache[key]:
            return False

    for wname in witness_refs:
        if wname not in witness_cache:
            ok = False
            for rel_dir in SCAN_DIRS:
                wpath = root / rel_dir / wname
                if wpath.is_file():
                    try:
                        obj = json.loads(wpath.read_text(encoding="utf-8"))
                        ok = (obj.get("allPassed") is True) and (not _has_raw_json_float(obj))
                    except Exception:
                        ok = False
                    break
            witness_cache[wname] = ok
        if not witness_cache[wname]:
            return False

    return True


def scan_tree(root: Path) -> dict[str, list[str]]:
    findings: dict[str, list[str]] = {}
    qou_imports = _load_qou_substrate_imports(root)
    lean_cache: dict[tuple[str, str], bool] = {}
    witness_cache: dict[str, bool] = {}
    for rel_dir in SCAN_DIRS:
        d = root / rel_dir
        if not d.is_dir():
            continue
        for p in sorted(d.glob("*_probe.py")):
            txt = p.read_text(encoding="utf-8", errors="ignore")
            hits = [fid for fid, regs in COMPILED.items() if any(r.search(txt) for r in regs)]
            if "F29" in hits and _verify_f29_substrate_bridge(root, txt, qou_imports, lean_cache, witness_cache):
                hits = [h for h in hits if h != "F29"]
            if hits:
                findings[p.relative_to(root).as_posix()] = hits
    return findings


def load_baseline(root: Path) -> dict[str, list[str]]:
    bp = root / BASELINE_REL
    if not bp.is_file():
        return {}
    obj = json.loads(bp.read_text(encoding="utf-8"))
    return {k: list(v) for k, v in obj.get("files", {}).items()}


def load_fingerprints(root: Path) -> dict[str, dict[str, list[str]]]:
    bp = root / BASELINE_REL
    if not bp.is_file():
        return {}
    obj = json.loads(bp.read_text(encoding="utf-8"))
    return {k: {t: list(v) for t, v in d.items()} for k, d in obj.get("fingerprints", {}).items()}


def write_baseline(root: Path, findings: dict[str, list[str]]) -> None:
    counts: dict[str, int] = {}
    for tags in findings.values():
        for t in tags:
            counts[t] = counts.get(t, 0) + 1
    payload = {
        "schema": "qou-external-formula-ratchet/v1",
        "description": (
            "Drain-only strangler baseline for F22-F30 external formulas, published fits, "
            "and external numerical inputs inside computations/{standard_model,nuclear}/*_probe.py. "
            "Experimental comparison targets with citation/provenance are permitted; this baseline "
            "only shrinks as F22-F30 items are derived from QOU."
        ),
        "total_files": len(findings),
        "total_tag_hits": sum(len(v) for v in findings.values()),
        "counts_by_f_id": dict(sorted(counts.items())),
        "files": dict(sorted(findings.items())),
        "fingerprints": {
            rel: {t: tag_fingerprints(_file_text(root, rel), t) for t in tags}
            for rel, tags in sorted(findings.items())
        },
    }
    bp = root / BASELINE_REL
    bp.parent.mkdir(parents=True, exist_ok=True)
    bp.write_text(json.dumps(payload, indent=2) + "\n", encoding="utf-8")


def check_tree(root: Path) -> tuple[int, list[str]]:
    base = load_baseline(root)
    cur = scan_tree(root)
    bad: list[str] = []
    for rel, tags in sorted(cur.items()):
        if rel not in base:
            bad.append(f"NEW {rel} {','.join(tags)} (0 -> {len(tags)})")
        else:
            extra = [t for t in tags if t not in base[rel]]
            if extra:
                bad.append(
                    f"GREW {rel} +{','.join(extra)} ({len(base[rel])} -> {len(tags)})"
                )
    bad.extend(renamed_tags(root, load_fingerprints(root), cur))
    drained = sum(len(v) for v in base.values()) - sum(len(v) for v in cur.values())
    if bad:
        return 1, bad
    msg = (
        f"PASS external-formula-ratchet: {len(cur)} files / {sum(len(v) for v in cur.values())} F22-F30 tag-hits "
        f"<= baseline {len(base)} files / {sum(len(v) for v in base.values())} tag-hits "
        f"(net drained: {drained})"
    )
    return 0, [msg]


def run_selftest() -> int:
    with tempfile.TemporaryDirectory() as td_raw:
        td = Path(td_raw)
        sm = td / "computations" / "standard_model"
        sm.mkdir(parents=True)
        (sm / "pure_qou_probe.py").write_text("x = 1 + 2\n", encoding="utf-8")
        (sm / "hybrid_probe.py").write_text("G_N_CODATA = 6.67430e-11\n", encoding="utf-8")
        write_baseline(td, scan_tree(td))

        # 1. Clean passes
        code, lines = check_tree(td)
        if code != 0:
            print("SELFTEST FAIL: clean fixture failed:", lines, file=sys.stderr)
            return 1

        # 2. New external formula file fails
        (sm / "new_ext_probe.py").write_text("val = ACFW_mw(1)\n", encoding="utf-8")
        code, lines = check_tree(td)
        if code == 0 or not any(l.startswith("NEW ") for l in lines):
            print("SELFTEST FAIL: new external-formula file was not caught", file=sys.stderr)
            return 1
        (sm / "new_ext_probe.py").unlink()

        # 3. Growing existing file fails
        (sm / "hybrid_probe.py").write_text(
            "G_N_CODATA = 6.67430e-11\nDelta_alpha_had = 0.02768\n", encoding="utf-8"
        )
        code, lines = check_tree(td)
        if code == 0 or not any(l.startswith("GREW ") for l in lines):
            print("SELFTEST FAIL: grown F22-F30 file was not caught", file=sys.stderr)
            return 1

        # 3b. A pure rename (same value, new name) is not a drain
        (sm / "hybrid_probe.py").write_text("G_N_CODATA = 6.67430e-11\n", encoding="utf-8")
        write_baseline(td, scan_tree(td))
        (sm / "hybrid_probe.py").write_text("g_newton_ref = 6.67430e-11\n", encoding="utf-8")
        code, lines = check_tree(td)
        if code == 0 or not any(l.startswith("RENAMED ") for l in lines):
            print("SELFTEST FAIL: rename G_N_CODATA -> g_newton_ref was counted as a drain", file=sys.stderr)
            return 1

        # 4. Draining existing file passes
        (sm / "hybrid_probe.py").write_text("# pure QOU G_N\n", encoding="utf-8")
        code, lines = check_tree(td)
        if code != 0:
            print("SELFTEST FAIL: drained file failed:", lines, file=sys.stderr)
            return 1

        # 5. F25 negative control (blocks external SGPR / 0.02467 / delta_NS) & pure-QOU pass
        (sm / "f25_ext_probe.py").write_text('Delta_R_V = "0.02467"\n', encoding="utf-8")
        code, lines = check_tree(td)
        if code == 0 or not any("F25" in l for l in lines):
            print("SELFTEST FAIL: external F25 Delta_R_V=0.02467 was not caught", file=sys.stderr)
            return 1
        (sm / "f25_ext_probe.py").write_text('delta_rv = ew["Delta_R_V_qou_85dps"]\n', encoding="utf-8")
        code, lines = check_tree(td)
        if code != 0:
            print("SELFTEST FAIL: pure-QOU Delta_R_V_qou_85dps was false-flagged:", lines, file=sys.stderr)
            return 1
        (sm / "f25_ext_probe.py").unlink()

        # 6. F29 machine-checked Lean+witness controls:
        # 6a. Non-existent Lean/witness ref MUST still be flagged F29
        (sm / "f29_test_probe.py").write_text(
            '# Stefan-Boltzmann via QOU.StandardModel.QOUSubstrateFakeBridge and qou-substrate-fake.witness.json\n',
            encoding="utf-8",
        )
        code, lines = check_tree(td)
        if code == 0 or not any("F29" in l for l in lines):
            print("SELFTEST FAIL: F29 fake Lean/witness ref was not caught", file=sys.stderr)
            return 1

        # 6b. Lean module containing `sorry` MUST still be flagged F29
        lean_sm = td / "folio" / "quantum-observable-universe" / "lean" / "QOU" / "StandardModel"
        lean_sm.mkdir(parents=True)
        (td / "folio" / "quantum-observable-universe" / "lean" / "QOU.lean").write_text(
            "import QOU.StandardModel.QOUSubstrateFakeBridge\n", encoding="utf-8"
        )
        (lean_sm / "QOUSubstrateFakeBridge.lean").write_text("theorem bad : True := by sorry\n", encoding="utf-8")
        (sm / "qou-substrate-fake.witness.json").write_text('{"allPassed": true}\n', encoding="utf-8")
        code, lines = check_tree(td)
        if code == 0 or not any("F29" in l for l in lines):
            print("SELFTEST FAIL: F29 sorry-contaminated Lean module was not caught", file=sys.stderr)
            return 1

        # 6c. Sorry-free, axiom-free, QOU.lean-imported Lean module + passing 0-float witness PASSES
        (lean_sm / "QOUSubstrateFakeBridge.lean").write_text("theorem good : True := trivial\n", encoding="utf-8")
        code, lines = check_tree(td)
        if code != 0:
            print("SELFTEST FAIL: verified F29 Lean+witness discharge was false-flagged:", lines, file=sys.stderr)
            return 1
        (sm / "f29_test_probe.py").unlink()

    print(
        "SELFTEST PASS: external-formula-ratchet verified "
        "(clean, NEW block, GREW block, rename block, drain pass, F25 check, F29 fake/sorry/verified controls)."
    )
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description="Drain-only F22-F30 external-formula strangler ratchet.")
    ap.add_argument("--check", action="store_true", help="Fail if any file adds or grows F22-F30 tags")
    ap.add_argument("--write", action="store_true", help="Write/shrink docs/audits/external-formula-baseline.json")
    ap.add_argument("--self-test", action="store_true", help="Run negative-control self-tests")
    ap.add_argument("--admit", metavar="REASON", help="Allow --write to grow the baseline or drop a renamed tag (owner card)")
    ap.add_argument("--case-report", action="store_true",
                    help="Warn only: list files the rules would also match case-insensitively")
    args = ap.parse_args()

    if args.self_test:
        return run_selftest()
    if args.case_report:
        global COMPILED
        cs = scan_tree(ROOT)
        COMPILED, saved = COMPILED_CI, COMPILED
        ci = scan_tree(ROOT)
        COMPILED = saved
        extra = {k: [t for t in v if t not in cs.get(k, [])] for k, v in ci.items()}
        extra = {k: v for k, v in extra.items() if v}
        for k, v in sorted(extra.items()):
            print(f"CASE {k} {','.join(v)}")
        print(f"case-report (warn only): {len(extra)} files match only case-insensitively")
        return 0
    if args.write:
        findings = scan_tree(ROOT)
        if not args.admit:
            code, lines = check_tree(ROOT)
            if code:
                for ln in lines:
                    print(ln, file=sys.stderr)
                print("refusing --write: growth or rename needs --admit REASON (owner card)", file=sys.stderr)
                return 1
        write_baseline(ROOT, findings)
        print(
            f"wrote {BASELINE_REL} ({len(findings)} files, "
            f"{sum(len(v) for v in findings.values())} F22-F30 tag-hits)"
        )
        return 0
    if args.check:
        code, lines = check_tree(ROOT)
        for ln in lines:
            print(ln, file=sys.stderr if code else sys.stdout)
        return code
    ap.error("specify --check, --write, or --self-test")
    return 2


if __name__ == "__main__":
    sys.exit(main())
