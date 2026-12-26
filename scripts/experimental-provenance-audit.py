#!/usr/bin/env python3
"""Experimental target citation & provenance audit (Owner Ruling #23).

Owner Ruling #23 (2026-12-25):
  "Comparison against external experimental data sources is OK.
   Need citation and provenance on values."

This deterministic audit scans all `computations/{standard_model,nuclear}/*.witness.json`
and `*_probe.py` files to verify:
  1. Experimental comparison targets / benchmarks cite authoritative published
     experimental datasets (CODATA 2022, PDG 2024, AME2020, NUBASE2020, NuFIT 6.0,
     Planck 2018, FLAG 2024, HFLAV 2024, LIGO/Virgo, NICER, CREMA, MuCap, PIBETA,
     Super-Kamiokande, COHERENT, Borexino, T2K/NOvA, NIST, PrimEx, LEP/SLD, DESI,
     Hoferichter/KNT19/WP20, SGPR/Hardy-Towner, ENSDF/Angeli-Marinova, etc.).
  2. Witnesses isolate experimental benchmarks in explicit `comparison_boundary*`
     provenance blocks (gold standard: `comparison_boundary_experimental`).
  3. Any legacy witnesses or probes that perform experimental comparisons without
     structured `comparison_boundary*` blocks or without explicit dataset citations
     are enumerated cleanly for systematic backfill to 100% provenance coverage.

Usage:
  python3 scripts/experimental-provenance-audit.py --check
  python3 scripts/experimental-provenance-audit.py --check --strict
  python3 scripts/experimental-provenance-audit.py --json
  python3 scripts/experimental-provenance-audit.py --self-test
"""
from __future__ import annotations

import argparse
import json
import re
import sys
import tempfile
from pathlib import Path
from typing import Any

ROOT = Path(__file__).resolve().parent.parent
SCAN_DIRS = ("computations/standard_model", "computations/nuclear")

# Authoritative published experimental & metrology dataset patterns (case-insensitive).
# Patterns are wrapped once in outer (?<![A-Za-z0-9]) / (?![A-Za-z0-9]) boundaries so
# snake_case JSON keys (`CODATA2022_rE_p_fm`, `pdg2024_r2E_n_fm2`, `planck_2018_omega_b_h2`,
# `nufit60_dm31`) match cleanly without repeating lookbehinds across alternation branches.
AUTHORITATIVE_DATASETS: dict[str, tuple[str, ...]] = {
    "CODATA": (r"CODATA(?:[\s\-_]*(?:2022|2018|2014))?",),
    "PDG": (r"PDG(?:[\s\-_]*(?:2024|2022|2020|2018))?", r"Particle\s+Data\s+Group"),
    "AME2020": (r"AME[\s\-_]*2020", r"AME[\s\-_]*2016", r"Atomic\s+Mass\s+Evaluation"),
    "NUBASE2020": (r"NUBASE(?:[\s\-_]*2020)?",),
    "NuFIT": (r"NuFIT(?:[\s\-_]*(?:6\.?0|5\.?[0-9]))?",),
    "Planck/CMB": (
        r"Planck[\s\-_]*(?:2018|2015|2013)",
        r"COBE[\s/\-_]*FIRAS",
        r"FIRAS",
        r"BICEP[\s/\-_]*Keck",
        r"ACT[\s/\-_]*SPT",
        r"WMAP",
    ),
    "FLAG": (r"FLAG[\s\-_]*(?:2024|2021|2019)",),
    "HFLAV": (r"HFLAV(?:[\s\-_]*(?:2024|2023|2022))?",),
    "LIGO/Virgo/KAGRA": (
        r"LIGO",
        r"Virgo",
        r"LVK",
        r"GW(?:150914|170817|190521|190814)",
    ),
    "NICER": (r"NICER", r"PSR[\s_]+J(?:0030|0740|1614|0348|0737)"),
    "CREMA/PRad": (r"CREMA", r"PRad", r"muonic[\s_]+hydrogen"),
    "MuCap/MuLan/g-2": (
        r"MuCap",
        r"MuLan",
        r"Fermilab[\s_]+(?:Muon[\s_]+)?g[\-\s_]*2",
        r"BNL[\s_]+E821",
    ),
    "PIBETA/PEN/PiENu": (r"PIBETA", r"PiENu", r"PEN"),
    "Super-K/Neutrino": (
        r"Super[\-\s_]*Kamiokande",
        r"Super[\-\s_]*K",
        r"KamLAND",
        r"JUNO",
        r"SNO",
        r"IceCube",
        r"KATRIN",
        r"GERDA",
        r"EXO[\-\s_]*200",
    ),
    "COHERENT": (r"COHERENT",),
    "Borexino": (r"Borexino",),
    "T2K/NOvA/Reactor": (
        r"T2K",
        r"NOvA",
        r"Daya[\s_]+Bay",
        r"RENO",
        r"Double[\s_]+Chooz",
    ),
    "NIST/Metrology": (
        r"NIST",
        r"PTB",
        r"JILA",
        r"LKB",
        r"SI[\s\-_]*2019",
        r"BIPM",
    ),
    "PrimEx/Collider": (
        r"PrimEx(?:[\-\s_]*II)?",
        r"KLOE",
        r"BESIII",
        r"CMD[\-\s_]*3",
        r"BaBar",
        r"Belle(?:[\s_]*II)?",
        r"LHCb",
        r"NA62",
        r"KOTO",
        r"ATLAS",
        r"CMS",
        r"ALICE",
        r"CLEO",
        r"Qweak",
        r"JLab",
        r"MAMI",
    ),
    "LEP/SLD/Tevatron": (
        r"LEP(?:[\-\s_]*[12])?",
        r"SLD",
        r"Tevatron",
        r"CDF",
    ),
    "DESI/Cosmology": (
        r"DESI",
        r"SDSS",
        r"SH0ES",
        r"Pantheon",
    ),
    "Dispersive/HVP": (
        r"Hoferichter",
        r"KNT19",
        r"DHMZ",
        r"WP20",
        r"BMW",
    ),
    "SGPR/Hardy-Towner": (
        r"SGPR",
        r"Hardy[\s\-&_]+Towner",
        r"Towner[\s\-&_]+Hardy",
        r"HT2020",
        r"Cirigliano",
    ),
    "Nuclear/ENSDF": (
        r"ENSDF",
        r"NNDC",
        r"IAEA",
        r"RIPL[\-\s_]*3",
        r"EXFOR",
        r"Angeli[\s\-&_]+Marinova",
        r"PREX[\-\s_]*2",
        r"CREX",
        r"RIKEN",
        r"ISOLDE",
        r"FRIB",
        r"RCNP",
        r"GSI",
        r"TRIUMF",
        r"Nagara",
        r"FINUDA",
        r"J[\-\s_]*PARC",
        r"Raman[\s_]*2001",
        r"Tamii",
        r"Berman[\s\-&_]+Fultz",
        r"Bonetti",
        r"Rose[\s\-&_]+Jones",
        r"Tanihata",
    ),
    "GR/Astro": (
        r"Hulse[\-\s_]*Taylor",
        r"Double[\s_]+Pulsar",
        r"Cassini",
        r"MICROSCOPE",
        r"Eot[\-\s_]*Wash",
        r"Eöt[\-\s_]*Wash",
        r"NANOGrav",
        r"EHT",
        r"LLR",
        r"Sunyaev[\-\s_]*Zel'?dovich",
        r"IAU[\s\-_]*2015",
    ),
    "Peer-Reviewed/Metrology": (
        r"Fan[\s_]*2023",
        r"Penning[\s_]+trap",
        r"Shoenberg",
        r"Tinkham",
        r"(?:Nature|Science|RMP|PRL|PRC|PRD|ApJ|MNRAS|EPJA|NPA|PLB|ADNDT)\s+\d+",
        r"Phys\.?\s*Rev\.?\s*(?:Lett\.?|[A-E])?\s*\d+",
        r"Preston\s+1898",
    ),
}

# Compile per-dataset regexes with a single outer boundary and strip long numeric literals
# (e.g. 85-dps decimal payloads) before scanning so the full 522-file corpus runs in <1s.
_LONG_NUM_RE = re.compile(r"[+-]?\d+\.\d{8,}(?:[eE][+-]?\d+)?")
COMPILED_DATASETS: dict[str, re.Pattern[str]] = {
    name: re.compile(
        r"(?<![A-Za-z0-9])(?:" + "|".join(pats) + r")(?![A-Za-z0-9])",
        re.IGNORECASE,
    )
    for name, pats in AUTHORITATIVE_DATASETS.items()
}

# Explicit witness JSON keys recognized as structured experimental comparison boundary blocks.
BOUNDARY_KEY_RE = re.compile(
    r"^(?:comparison_boundary(?:_[a-z0-9_]+)?|empirical_comparison_boundary|"
    r"comparison_with_pdg(?:_[a-z0-9_]+)?|anti_fit_and_boundary_declaration|"
    r"experimental_comparison(?:_[a-z0-9_]+)?|experimental_targets(?:_[a-z0-9_]+)?|"
    r"comparison_checks_not_gating)$",
    re.IGNORECASE,
)

# Heuristics indicating a witness or probe compares against experimental data.
EXP_COMPARISON_SIGNAL_RE = re.compile(
    r"(?:_exp\b|_obs\b|_meas\b|_pdg\b|_codata\b|_ame\b|_nufit\b|_planck\b|"
    r"\bexperimental\b|\bobserved\b|\bmeasured\b|\bemp(?:irical)?\b|"
    r"_sigma\b|\bsigma_pull\b|_rel_pct\b|\bppm_err\b|\berr_ppm\b|\bexpt\b)",
    re.IGNORECASE,
)

PROBE_BOUNDARY_RE = re.compile(
    r"(?:comparison_boundary|COMPARISON_BOUNDARY|empirical_comparison_boundary|"
    r"anti_fit_and_boundary_declaration)",
)


def detect_datasets(text: str) -> list[str]:
    """Return sorted list of authoritative dataset families cited in text."""
    compact = _LONG_NUM_RE.sub("0", text)
    if len(compact) > 40_000:
        compact = "\n".join(dict.fromkeys(line.strip() for line in compact.splitlines()))
    return sorted(name for name, pat in COMPILED_DATASETS.items() if pat.search(compact))


def _find_boundary_blocks(obj: Any, prefix: str = "") -> list[tuple[str, Any]]:
    """Recursively locate explicit comparison_boundary* dict blocks in witness JSON."""
    found: list[tuple[str, Any]] = []
    if isinstance(obj, dict):
        for k, v in obj.items():
            path = f"{prefix}.{k}" if prefix else k
            if BOUNDARY_KEY_RE.match(k) and isinstance(v, (dict, list)):
                found.append((path, v))
            elif isinstance(v, dict):
                found.extend(_find_boundary_blocks(v, path))
    return found


def audit_witness_file(path: Path, root: Path) -> dict[str, Any]:
    rel = path.relative_to(root).as_posix()
    raw_text = path.read_text(encoding="utf-8", errors="ignore")
    try:
        obj = json.loads(raw_text)
    except json.JSONDecodeError as exc:
        return {
            "path": rel,
            "domain": "nuclear" if "/nuclear/" in rel else "standard_model",
            "tier": "malformed_json",
            "error": str(exc),
            "boundary_keys": [],
            "boundary_datasets": [],
            "all_datasets": [],
            "has_exp_comparison_signal": False,
        }

    data = obj.get("data") if isinstance(obj.get("data"), dict) else obj
    boundary_blocks = _find_boundary_blocks(data)
    boundary_keys = [k for k, _ in boundary_blocks]
    boundary_text = json.dumps([v for _, v in boundary_blocks], ensure_ascii=False)
    boundary_datasets = detect_datasets(boundary_text) if boundary_blocks else []
    all_datasets = detect_datasets(raw_text)
    has_exp_signal = bool(EXP_COMPARISON_SIGNAL_RE.search(raw_text))

    if boundary_blocks:
        if boundary_datasets or all_datasets:
            tier = "structured_boundary_cited"
        else:
            tier = "structured_boundary_uncited"
    elif all_datasets:
        tier = "prose_cited_no_boundary_block"
    elif has_exp_signal:
        tier = "uncited_experimental_comparison"
    else:
        tier = "pure_algebraic_internal"

    return {
        "path": rel,
        "domain": "nuclear" if "/nuclear/" in rel else "standard_model",
        "tier": tier,
        "boundary_keys": boundary_keys,
        "boundary_datasets": boundary_datasets,
        "all_datasets": all_datasets,
        "has_exp_comparison_signal": has_exp_signal,
    }


def audit_probe_file(path: Path, root: Path) -> dict[str, Any]:
    rel = path.relative_to(root).as_posix()
    txt = path.read_text(encoding="utf-8", errors="ignore")
    has_boundary = bool(PROBE_BOUNDARY_RE.search(txt))
    datasets = detect_datasets(txt)
    has_exp_signal = bool(EXP_COMPARISON_SIGNAL_RE.search(txt))

    if has_boundary and datasets:
        tier = "structured_boundary_cited"
    elif has_boundary and not datasets:
        tier = "structured_boundary_uncited"
    elif datasets:
        tier = "prose_cited_no_boundary_block"
    elif has_exp_signal:
        tier = "uncited_experimental_comparison"
    else:
        tier = "pure_algebraic_internal"

    return {
        "path": rel,
        "domain": "nuclear" if "/nuclear/" in rel else "standard_model",
        "tier": tier,
        "has_boundary_block": has_boundary,
        "datasets": datasets,
        "has_exp_comparison_signal": has_exp_signal,
    }


def scan_tree(root: Path) -> dict[str, Any]:
    witness_records: list[dict[str, Any]] = []
    probe_records: list[dict[str, Any]] = []

    for rel_dir in SCAN_DIRS:
        d = root / rel_dir
        if not d.is_dir():
            continue
        for wf in sorted(d.glob("*.witness.json")):
            witness_records.append(audit_witness_file(wf, root))
        for pf in sorted(d.glob("*_probe.py")):
            probe_records.append(audit_probe_file(pf, root))

    def _summarize(recs: list[dict[str, Any]], dataset_field: str) -> dict[str, Any]:
        tier_counts: dict[str, int] = {}
        domain_tiers: dict[str, dict[str, int]] = {"standard_model": {}, "nuclear": {}}
        dataset_counts: dict[str, int] = {}
        for r in recs:
            t = r["tier"]
            dom = r["domain"]
            tier_counts[t] = tier_counts.get(t, 0) + 1
            domain_tiers[dom][t] = domain_tiers[dom].get(t, 0) + 1
            for ds in r.get(dataset_field, []):
                dataset_counts[ds] = dataset_counts.get(ds, 0) + 1
        return {
            "total": len(recs),
            "tier_counts": dict(sorted(tier_counts.items())),
            "by_domain": {
                dom: dict(sorted(cnts.items())) for dom, cnts in domain_tiers.items()
            },
            "dataset_citation_counts": dict(
                sorted(dataset_counts.items(), key=lambda kv: (-kv[1], kv[0]))
            ),
        }

    return {
        "schema": "qou-experimental-provenance-audit/v1",
        "owner_ruling": "#23 (2026-12-25): Comparison against external experimental data sources is OK; need citation and provenance on values.",
        "witness_summary": _summarize(witness_records, "all_datasets"),
        "probe_summary": _summarize(probe_records, "datasets"),
        "witnesses": witness_records,
        "probes": probe_records,
    }


def check_report(report: dict[str, Any], strict: bool = False) -> tuple[int, list[str]]:
    ws = report["witness_summary"]
    ps = report["probe_summary"]
    wt = ws["tier_counts"]
    pt = ps["tier_counts"]

    w_struct_cited = wt.get("structured_boundary_cited", 0)
    w_struct_uncited = wt.get("structured_boundary_uncited", 0)
    w_prose_only = wt.get("prose_cited_no_boundary_block", 0)
    w_uncited_exp = wt.get("uncited_experimental_comparison", 0)
    w_pure = wt.get("pure_algebraic_internal", 0)
    w_malformed = wt.get("malformed_json", 0)

    p_struct_cited = pt.get("structured_boundary_cited", 0)
    p_struct_uncited = pt.get("structured_boundary_uncited", 0)
    p_prose_only = pt.get("prose_cited_no_boundary_block", 0)
    p_uncited_exp = pt.get("uncited_experimental_comparison", 0)
    p_pure = pt.get("pure_algebraic_internal", 0)

    w_cited_total = w_struct_cited + w_prose_only
    p_cited_total = p_struct_cited + p_prose_only

    lines = [
        f"experimental-provenance-audit (Owner Ruling #23):",
        f"  Witnesses ({ws['total']} total): "
        f"structured_boundary_cited={w_struct_cited}, "
        f"prose_cited_no_boundary={w_prose_only}, "
        f"structured_boundary_uncited={w_struct_uncited}, "
        f"uncited_experimental_comparison={w_uncited_exp}, "
        f"pure_algebraic_internal={w_pure}"
        + (f", malformed={w_malformed}" if w_malformed else ""),
        f"  Probes    ({ps['total']} total): "
        f"structured_boundary_cited={p_struct_cited}, "
        f"prose_cited_no_boundary={p_prose_only}, "
        f"structured_boundary_uncited={p_struct_uncited}, "
        f"uncited_experimental_comparison={p_uncited_exp}, "
        f"pure_algebraic_internal={p_pure}",
        f"  Authoritative citation coverage (excl. pure algebraic): "
        f"witnesses={w_cited_total}/{ws['total'] - w_pure}, "
        f"probes={p_cited_total}/{ps['total'] - p_pure}",
    ]

    bad_w = [
        r["path"]
        for r in report["witnesses"]
        if r["tier"] in ("uncited_experimental_comparison", "structured_boundary_uncited", "malformed_json")
    ]
    bad_p = [
        r["path"]
        for r in report["probes"]
        if r["tier"] in ("uncited_experimental_comparison", "structured_boundary_uncited")
    ]

    if bad_w:
        lines.append(f"  Priority witness backfill ({len(bad_w)}):")
        for p in bad_w[:25]:
            lines.append(f"    - {p}")
        if len(bad_w) > 25:
            lines.append(f"    ... and {len(bad_w) - 25} more")

    if strict and (bad_w or bad_p):
        lines.append(
            f"FAIL (--strict): {len(bad_w)} witness(es) and {len(bad_p)} probe(s) lack authoritative experimental citation provenance."
        )
        return 1, lines

    if w_malformed:
        lines.append(f"FAIL: {w_malformed} malformed witness JSON file(s).")
        return 1, lines

    lines.append("PASS experimental-provenance-audit")
    return 0, lines


def run_selftest() -> int:
    with tempfile.TemporaryDirectory() as td_raw:
        td = Path(td_raw)
        sm = td / "computations" / "standard_model"
        nuc = td / "computations" / "nuclear"
        sm.mkdir(parents=True)
        nuc.mkdir(parents=True)

        # 1. Gold standard: structured boundary + authoritative citation
        (sm / "gold.witness.json").write_text(
            json.dumps({
                "allPassed": True,
                "data": {
                    "comparison_boundary_experimental": {
                        "CODATA2022_alpha_inv": "137.035999177(21)",
                        "PDG2024_m_Z_GeV": "91.1880(20)",
                    }
                },
            }),
            encoding="utf-8",
        )
        (sm / "gold_probe.py").write_text(
            'COMPARISON_BOUNDARY = {"source": "CODATA 2022 & PDG 2024"}\n',
            encoding="utf-8",
        )

        # 2. Prose cited without structured boundary block
        (nuc / "prose.witness.json").write_text(
            json.dumps({
                "allPassed": True,
                "description": "Comparison against AME2020 and NUBASE2020 binding energies.",
                "data": {"rms_kev": "12.3"},
            }),
            encoding="utf-8",
        )
        (nuc / "prose_probe.py").write_text(
            '"""Compare against AME2020 binding energies."""\n',
            encoding="utf-8",
        )

        # 3. Pure algebraic internal witness (no experimental comparison)
        (sm / "algebraic.witness.json").write_text(
            json.dumps({"allPassed": True, "data": {"polynomial_defect": "0"}}),
            encoding="utf-8",
        )
        (sm / "algebraic_probe.py").write_text("x = 1 + 2\n", encoding="utf-8")

        rep = scan_tree(td)
        code, lines = check_report(rep, strict=True)
        if code != 0:
            print("SELFTEST FAIL: clean/cited fixture failed --strict:", lines, file=sys.stderr)
            return 1

        wt = rep["witness_summary"]["tier_counts"]
        if (
            wt.get("structured_boundary_cited") != 1
            or wt.get("prose_cited_no_boundary_block") != 1
            or wt.get("pure_algebraic_internal") != 1
        ):
            print("SELFTEST FAIL: unexpected tier counts:", wt, file=sys.stderr)
            return 1

        # 4. Negative control A: uncited experimental comparison must fail --strict
        (sm / "uncited.witness.json").write_text(
            json.dumps({
                "allPassed": True,
                "data": {"m_p_exp": "938.272", "rel_err_sigma": "0.12"},
            }),
            encoding="utf-8",
        )
        rep2 = scan_tree(td)
        code2, _ = check_report(rep2, strict=True)
        if code2 == 0 or rep2["witness_summary"]["tier_counts"].get("uncited_experimental_comparison") != 1:
            print("SELFTEST FAIL: uncited experimental comparison was not caught", file=sys.stderr)
            return 1
        (sm / "uncited.witness.json").unlink()

        # 5. Negative control B: structured boundary block with NO authoritative dataset citation must fail --strict
        (sm / "uncited_boundary.witness.json").write_text(
            json.dumps({
                "allPassed": True,
                "data": {"comparison_boundary_experimental": {"val": "1.234"}},
            }),
            encoding="utf-8",
        )
        rep3 = scan_tree(td)
        code3, _ = check_report(rep3, strict=True)
        if code3 == 0 or rep3["witness_summary"]["tier_counts"].get("structured_boundary_uncited") != 1:
            print("SELFTEST FAIL: uncited structured boundary was not caught", file=sys.stderr)
            return 1
        (sm / "uncited_boundary.witness.json").unlink()

        # 6. Negative control C: uncited experimental probe must fail --strict
        (sm / "uncited_probe.py").write_text("m_p_exp = 938\nsigma_pull = 0.2\n", encoding="utf-8")
        rep4 = scan_tree(td)
        code4, _ = check_report(rep4, strict=True)
        if code4 == 0 or rep4["probe_summary"]["tier_counts"].get("uncited_experimental_comparison") != 1:
            print("SELFTEST FAIL: uncited experimental probe was not caught", file=sys.stderr)
            return 1

    print("PASS experimental-provenance-audit --self-test (6/6 assertions)")
    return 0


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(
        description="Audit experimental target citations and provenance across QOU witnesses and probes."
    )
    mode = ap.add_mutually_exclusive_group(required=True)
    mode.add_argument("--check", action="store_true", help="Run provenance audit summary across SM & nuclear trees")
    mode.add_argument("--json", action="store_true", help="Emit full machine-readable JSON audit report")
    mode.add_argument("--self-test", action="store_true", help="Run built-in positive & negative control self-tests")
    ap.add_argument(
        "--strict",
        action="store_true",
        help="With --check, exit non-zero if any witness/probe has uncited experimental comparisons",
    )
    args = ap.parse_args(argv)

    if args.self_test:
        return run_selftest()

    report = scan_tree(ROOT)
    if args.json:
        print(json.dumps(report, indent=2))
        return 0

    code, lines = check_report(report, strict=args.strict)
    for line in lines:
        print(line)
    return code


if __name__ == "__main__":
    raise SystemExit(main())
