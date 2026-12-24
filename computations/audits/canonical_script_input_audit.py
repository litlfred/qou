#!/usr/bin/env python3
"""Audit canonical compute scripts for alignment with calibration-inputs.md.

Per folio/quantum-observable-universe/braids-and-knots/calibration-inputs.md
the canonical 3-input scheme is:

  1. m_μ/m_e = 206.768   → fixes q_0 (substrate)
  2. m_e = 0.511 MeV     → leptonic mass scale
  3. Q_β(n) = 0.7823 MeV → hadronic energy scale E_0

  m_n = m_p + Q_β        (Hecke engine)
  m_p: derived via Skein pair formula (Skein resolution of Borromean
       braid is OPEN; currently calibrated)
  μ_u, μ_d: derived from Skein resolution tree.

Post-#696 (D3 wiring of `prop:flavor-dressed-mass-from-aether-split`):
the n − p splitting itself is now substrate-pure — μ_d − μ_u is
derived from q_0 + M_N via the Skein lift, with CODATA m_n − m_p
serving only as a validation target.  Scripts that import the
substrate-splitting witness (`flavor-dressed-mass-from-substrate-split.witness.json`)
are classified as `3-input-canonical-with-substrate-splitting`
rather than as 4-input over-counts, even when they still reference
CODATA `M_N_MEV` (since M_N remains a CLASS-A acknowledged-stub
anchor pending Workplan-0b).

Anything that uses BOTH m_p AND m_n from CODATA over-counts the
hadronic input UNLESS it also imports the substrate-splitting witness
(in which case the m_p + m_n usage is for the M_N anchor only).

Audit each Python script under computations/ and
classify by which inputs it uses. Emits canonical-script-input-audit
witness with per-script row.
"""
from __future__ import annotations
def _save_silent_witness(_wb, extra=None):
    """Write a descriptive/exploratory witness without a vacuous allPassed claim (qou-srvu)."""
    import json as _json
    from qou_substrate.witness import (
        _check_raw_float64,
        _witness_builder_json_default,
        atomic_write_json,
    )
    _out_path = _wb._output_dir / f"{_wb.name}.witness.json"
    _payload = _wb.build()
    if extra:
        _payload.update(extra)
    if _out_path.exists():
        try:
            _existing = _json.loads(_out_path.read_text(encoding="utf-8"))
            for _k, _v in _existing.items():
                if _k.startswith("q0") and _k not in _payload:
                    _payload[_k] = _v
        except Exception:
            pass
    if not _payload.get("assertions"):
        _payload.pop("allPassed", None)
        _payload.pop("assertions", None)
    _check_raw_float64(_payload, _out_path.name)
    return atomic_write_json(_out_path, _payload, default=_witness_builder_json_default)



# Path bridge (subdirectory refactor — Phase 2, 2026-06-02).
# Keeps flat-namespace imports (`from witness_base import …`)
# working from the cluster subdirectory. The bridge module
# also puts every other cluster subdir on sys.path so cross-
# cluster bare-name imports resolve. Idempotent.
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parent.parent))
import _path_bridge as _bridge  # noqa: E402, F401
del _sys, _Path, _bridge

import ast
import json
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from _source_normalise import code_only, identifiers_only
from witness_base import WitnessBuilder

HERE = Path(__file__).parent

# Symbols exported by `q_parameter` / `qou_substrate.constants` that are NOT
# q₀ or q₀-derived quantities (knot volumes, mass ratios, CODATA masses).
# Importing ONLY these from `q_parameter` (e.g. `from q_parameter import MASS_RATIO_MU_E`
# in `knot-volumes.py`) does not make the script a q₀ consumer (bean qou-5li4).
NON_Q0_QPARAM_SYMBOLS = frozenset({
    "VOL_FIGURE_EIGHT", "VOL_FIGURE_EIGHT_50_STR", "VOL_FIGURE_EIGHT_ERR",
    "VOL_4_1", "vol_4_1_at",
    "CATALAN_G", "VOL_BORROMEAN", "vol_borromean_at",
    "MASS_RATIO_MU_E", "MASS_RATIO_MU_E_ERR", "MASS_RATIO_MU_E_STR", "MASS_RATIO_MU_E_ERR_STR",
    "MASS_RATIO_P_E", "MASS_RATIO_P_E_ERR", "MASS_RATIO_P_E_STR", "MASS_RATIO_P_E_ERR_STR",
    "M_E_MEV", "M_E_MEV_ERR", "M_P_MEV", "M_P_MEV_ERR",
    "M_N_MEV", "M_N_MEV_ERR", "Q_NEUTRON_MEV", "Q_NEUTRON_MEV_ERR",
})

# Markers we look for in each script
MARKERS = {
    "M_E_MEV":     re.compile(r"\bM_E_MEV\b"),
    "M_P_MEV":     re.compile(r"\bM_P_MEV\b"),
    "M_N_MEV":     re.compile(r"\bM_N_MEV\b"),
    "Q_NEUTRON":   re.compile(r"\bQ_NEUTRON_MEV\b|\bQ_BETA\b|\bQ_beta\b"),
    "Q_TRITIUM":   re.compile(r"\bQ_TRITIUM_MEV\b"),
    "Q_C14":       re.compile(r"\bQ_C14_MEV\b"),
    "Vol_hyp":     re.compile(r"\bVol\(.*\)|\bvol_hyp\b|\bVOL_BORROMEAN\b|\bVOL_FIGURE_EIGHT\b|\bVOL_THREE_TWIST\b"),
    "q_parameter": re.compile(r"from q_parameter import|from\s+q_parameter\s+import"),
    "experimental_constants": re.compile(r"from experimental_constants import|from\s+experimental_constants\s+import"),
    "MASS_RATIO_MU_E": re.compile(r"\bMASS_RATIO_MU_E\b|\bMU_OVER_E\b"),
    "calibration_skein_pair": re.compile(r"skein.pair|S_uu|S_ud|S_dd|μ_u|μ_d|mu_u|mu_d"),
    # PR #696 D3: scripts that consume the substrate-splitting
    # witness no longer need CODATA m_n − m_p as a hadronic input.
    "substrate_splitting_witness": re.compile(
        r"flavor-dressed-mass-from-substrate-split\.witness\.json"
        r"|probe_flavor_dressed_mass_split"
        r"|prop:flavor-dressed-mass-from-aether-split"
    ),
}


_COMMENT_RX = re.compile(r"(?m)^\s*#.*$")


def _strip_comments(text: str) -> str:
    """Remove Python `#` comment lines (per Copilot #733: comment-only
    references to a marker name must not trigger the marker — e.g.
    `paper_six_term_isotope_sweep.py` mentions
    `flavor-dressed-mass-from-substrate-split.witness.json` in a
    comment explaining it is NOT consumed)."""
    return _COMMENT_RX.sub("", text)


# ── Triaged false-positives for the 4-input over-count (bean j1hg) ──
# The 4-input-mp-and-mn scheme fires on any script referencing BOTH
# M_P_MEV and M_N_MEV. A 2026-06-22 per-script triage
# (docs/audits/2026-06-22-overcount-3input-triage.md) found that 34 of
# the 57 hits are NOT a hadronic over-count: 7 are the registry sources
# that DEFINE the masses, and 27 use M_N only as a validation/comparison
# reference (error %, ratio, print, output dict) — never as an input to a
# mass/binding prediction. Only the remaining 23 (M_N inside a
# Z·m_p + N·m_n constituent sum) are genuine three-calibration candidates.
# A script may also self-exclude with a `# noqa: over-count-3-input`
# comment (rename-robust). Genuine candidates are left flagged.
OVER_COUNT_MN_NOT_INPUT = {
    'alpha_blend_tower.py',
    'alpha_high_precision.py',
    'atom_mass_derived.py',
    'beta-decay-energy-scale.py',
    'bw_chirality_isotopes.py',
    'cal4_disguise_hunt.py',
    'catalan_binding.py',
    'codata_2022_source.py',
    'codata_constants.py',
    'codata_masses.py',
    'codata_reconciliation.py',
    'compound_binding_via_differences.py',
    'd_from_scratch.py',
    'entanglement_orders.py',
    'experimental_constants.py',
    'flavor_split_xq_refinement.py',
    'gap_a4_He3_residual_probe.py',
    'hecke_characters.py',
    'hecke_core.py',
    'inverse-markov-qvalues.py',
    'iterative_lp_dual_levels.py',
    'mass_formula_6term.py',
    'mn_flavor_split_h3_plancherel.py',
    'mn_flavor_split_h4_plancherel.py',
    'mn_flavor_split_plancherel_channel.py',
    'mn_standard_channel_correction.py',
    'neutron_error_diagnostic.py',
    'path_b_habiro_mass_probe.py',
    'qbeta_h4_em_normalization_probe.py',
    'qbeta_h4_sign_block_exact.py',
    'qbeta_h4_sign_block_proof_search.py',
    'reeb_rotation_pn_test.py',
    'sigma_shell_from_beta_chain.py',
    # bean j1hg final drain — 12 regex false-positives (vestigial M_N_MEV import
    # or comparison-only); full per-script evidence in
    # docs/audits/2026-06-30-j1hg-overcount-final-drain.md. Kept grouped (shared
    # provenance) with one-line rationale rather than alpha-interleaved.
    'atomic_mass_via_rho_k.py',          # vestigial import; computes via derived m_n
    'channel_product_mass.py',           # vestigial import; uses m_n_derived_3input (L105/124/184)
    'hecke_core_legacy.py',              # vestigial import
    'iterative_lp_dual_h6_deuteron.py',  # vestigial import
    'per_knot_density_per_block_wiring.py',  # M_N_MEV = CODATA comparison ref only (L126/144)
    'rho_k_h3a_co_casimir.py',           # vestigial import
    'rho_k_h3a_crystal.py',              # vestigial import
    'rho_k_h3a_lp_dual.py',              # vestigial import
    'rho_k_h3a_refinement.py',           # vestigial import
    'rho_k_h3a_wenzl_bridge.py',         # vestigial import
    'unified-mass-molecular.py',         # vestigial import
    'vol_density_per_block_wiring.py',   # vestigial import
}


def _imports_q0_from_q_parameter(src: str, ident_code: str) -> bool:
    """True when `src` imports a q₀-bearing symbol from `q_parameter`.

    `from q_parameter import MASS_RATIO_MU_E` imports only the CODATA ratio
    (already tracked by `MASS_RATIO_MU_E`), not q₀ (bean qou-5li4).
    """
    try:
        tree = ast.parse(src)
    except (SyntaxError, ValueError):
        return bool(MARKERS["q_parameter"].search(ident_code))
    imported: set[str] = set()
    bare_import = False
    for node in ast.walk(tree):
        if isinstance(node, ast.ImportFrom) and node.module and node.module.endswith("q_parameter"):
            for a in node.names:
                imported.add(a.name)
        elif isinstance(node, ast.Import):
            for a in node.names:
                if a.name.endswith("q_parameter"):
                    bare_import = True
    if bare_import:
        return True
    if not imported:
        return False
    return not (imported <= NON_Q0_QPARAM_SYMBOLS)


def _classify_source(text: str, script_name: str) -> dict | None:
    """Classify Python source text by which canonical inputs it uses."""
    if "import" not in text and "def " not in text:
        return None  # data file, skip
    # Strip comments and docstrings for filename markers; strip ALL strings
    # as well for identifier markers so prose mentioning `Q_beta` or `M_P_MEV`
    # does not trigger a calibration-discipline classification (bean qou-5li4).
    code = code_only(text)
    ident_code = identifiers_only(text)
    found: dict[str, bool] = {}
    for key, rx in MARKERS.items():
        if key == "q_parameter":
            found[key] = _imports_q0_from_q_parameter(text, ident_code)
        elif key == "substrate_splitting_witness":
            found[key] = bool(rx.search(code))
        else:
            found[key] = bool(rx.search(ident_code))
    # Determine alignment status
    uses_m_p = found["M_P_MEV"]
    uses_m_n = found["M_N_MEV"]
    uses_q_beta = found["Q_NEUTRON"]
    uses_vol_hyp = found["Vol_hyp"]
    uses_canonical_q0 = found["q_parameter"]
    uses_canonical_consts = found["experimental_constants"]
    uses_substrate_split = found["substrate_splitting_witness"]
    # PR #696 D3: substrate-splitting recognition trumps the
    # 4-input over-count classification (m_p + m_n usage is for the
    # M_N anchor, not as independent calibration inputs).
    if uses_substrate_split and uses_m_p and uses_m_n:
        scheme = (
            "3-input-canonical-with-substrate-splitting "
            "(m_n − m_p derived from prop:flavor-dressed-mass-from-aether-split; "
            "m_p + m_n used only for M_N anchor — CLASS-A pending Workplan-0b)"
        )
    elif uses_substrate_split and (uses_m_p or uses_m_n):
        scheme = (
            "3-input-canonical-with-substrate-splitting-partial "
            "(consumes substrate-splitting witness; single nucleon-mass "
            "anchor for M_N — CLASS-A pending Workplan-0b)"
        )
    elif uses_substrate_split:
        # Per Gemini #733: a pure-substrate consumer (no CODATA
        # nucleon mass) is the post-Workplan-0b target form; counted
        # in the substrate-splitting summary statistic.
        scheme = (
            "3-input-canonical-with-substrate-splitting-pure "
            "(consumes substrate-splitting witness; no CODATA nucleon "
            "masses — post-Workplan-0b target form)"
        )
    elif uses_m_p and uses_m_n:
        # Two hadronic inputs — over-count if Q_β not also used.
        # Triaged false-positives (registry sources + m_n-as-comparison)
        # are reclassified out of the over-count (bean j1hg, 2026-06-22).
        if script_name in OVER_COUNT_MN_NOT_INPUT or "over-count-3-input" in text:
            scheme = (
                "m_n-not-an-input (registry-source or m_n comparison-only; "
                "triaged 2026-06-22, not a 4th calibration input)"
            )
        else:
            scheme = "4-input-mp-and-mn (over-counts hadronic if Q_β implicit)"
    elif uses_m_p and uses_q_beta:
        scheme = "3-input-canonical (m_p + Q_β; per calibration-inputs.md)"
    elif uses_m_n and uses_q_beta:
        scheme = "3-input-alt (m_n + Q_β)"
    elif uses_m_p and not uses_m_n:
        scheme = "m_p-only (no Q_β; m_n derivation TBD)"
    elif uses_m_n and not uses_m_p:
        scheme = "m_n-only (no Q_β; m_p derivation TBD)"
    elif uses_q_beta:
        scheme = "Q_β-only-hadronic"
    elif uses_vol_hyp:
        scheme = "vol-hyp-fitted (uses hyperbolic volume; FITTED under option B)"
    else:
        scheme = "no-hadronic-input (substrate-only or pure dimensionless)"
    return {
        "script":     script_name,
        "found":      found,
        "scheme":     scheme,
        "uses_canonical_q0_source":     uses_canonical_q0,
        "uses_canonical_consts_source": uses_canonical_consts,
    }


def classify_script(path: Path) -> dict | None:
    """Read script and tally which canonical inputs it uses."""
    try:
        text = path.read_text(encoding="utf-8")
    except (OSError, UnicodeDecodeError):
        return None
    return _classify_source(text, path.name)


def _selftest() -> int:
    """Verify non-q0 imports from q_parameter and prose Q_beta mentions do not false-fire."""
    fails: list[str] = []

    kv = classify_script(HERE.parent / "knot-volumes.py")
    if kv is None or kv["uses_canonical_q0_source"]:
        fails.append("knot-volumes.py (imports only MASS_RATIO_MU_E) was credited as q0 consumer")
    if kv is not None and not kv["found"]["MASS_RATIO_MU_E"]:
        fails.append("knot-volumes.py lost MASS_RATIO_MU_E marker")

    prose_qb = _classify_source(
        '"""Docstring discussing Q_beta and M_P_MEV."""\n'
        'import os\n'
        'DESC = "Evaluates Q_beta without reading Q_NEUTRON_MEV"\n',
        "synthetic_prose.py",
    )
    if prose_qb is None or prose_qb["found"]["Q_NEUTRON"] or prose_qb["scheme"] == "Q_β-only-hadronic":
        fails.append("prose-only Q_beta triggered Q_β-only-hadronic scheme")

    code_qb = _classify_source(
        "from experimental_constants import Q_NEUTRON_MEV\nx = Q_NEUTRON_MEV\n",
        "synthetic_code.py",
    )
    if code_qb is None or code_qb["scheme"] != "Q_β-only-hadronic":
        fails.append("real Q_NEUTRON_MEV usage did not classify as Q_β-only-hadronic")

    for f in fails:
        print(f"  FAIL  {f}")
    print("self-test:", "PASS" if not fails else f"FAIL ({len(fails)})")
    return 1 if fails else 0


def main():
    if "--self-test" in sys.argv or "--selftest" in sys.argv:
        raise SystemExit(_selftest())
    rows = []
    # Scan the compute tree (computations/), not just audits/ (reorg
    # scan-root fix). Skip _deprecated and the audits/ dir itself.
    for py in sorted((HERE.parent).rglob("*.py")):
        if ("_deprecated" in py.parts or "fsh-guts" in py.parts) or HERE.name in py.parts:
            continue
        if py.name.startswith("_"):
            continue
        result = classify_script(py)
        if result is None:
            continue
        rows.append(result)

    # Bucket by scheme
    buckets = {}
    for r in rows:
        buckets.setdefault(r["scheme"], []).append(r["script"])

    # Print summary
    print("=" * 80)
    print(f"Canonical-compute input audit  ({len(rows)} scripts)")
    print("=" * 80)
    for scheme, scripts in sorted(buckets.items(), key=lambda x: -len(x[1])):
        print(f"\n  {scheme}  ({len(scripts)} scripts)")
        for s in scripts[:8]:
            print(f"    {s}")
        if len(scripts) > 8:
            print(f"    … and {len(scripts) - 8} more")
    print()

    # Build summary statistics
    total = len(rows)
    by_scheme = {scheme: len(scripts) for scheme, scripts in buckets.items()}
    canonical_3input = sum(
        n for s, n in by_scheme.items()
        if "3-input-canonical" in s
        or "3-input-alt" in s
        or "Q_β-only-hadronic" in s
    )
    substrate_splitting = sum(
        n for s, n in by_scheme.items()
        if "with-substrate-splitting" in s
    )
    over_counts = sum(
        n for s, n in by_scheme.items() if "over-counts" in s
    )
    fitted = sum(
        n for s, n in by_scheme.items() if "FITTED" in s or "vol-hyp" in s.lower()
    )

    print(f"Summary:")
    print(f"  Aligned with calibration-inputs.md (3-input canonical): {canonical_3input} / {total} ({100*canonical_3input/total:.1f}%)")
    print(f"    of which use substrate-splitting (PR #696 D3):        {substrate_splitting} / {total} ({100*substrate_splitting/total:.1f}%)")
    print(f"  Uses both m_p AND m_n (over-count hadronic):           {over_counts} / {total} ({100*over_counts/total:.1f}%)")
    print(f"  Uses Vol_hyp (fitted under option B):                  {fitted} / {total} ({100*fitted/total:.1f}%)")
    print(f"  Other (no-hadronic / substrate-only):                  {total - canonical_3input - over_counts - fitted} / {total}")

    # Build witness
    w = (
        WitnessBuilder("canonical-script-input-audit", engine="python")
        .set_description(
            "Audit of every Python computation script under "
            "computations/ for alignment with the "
            "paper's 3-input canonical scheme (calibration-inputs.md): "
            "q_0 from m_μ/m_e, m_e, and Q_β(n). Flags scripts that "
            "use both m_p AND m_n from CODATA (over-counts hadronic "
            "input), use Vol_hyp (fitted under option B), or omit "
            "canonical input modules entirely."
        )
        .set_content_block("calibration-inputs.md")
        .add_parameter("total_scripts_audited", total)
        .add_data("by_scheme", by_scheme)
        .add_data("rows", rows)
        .add_data("canonical_3input_count", canonical_3input)
        .add_data("substrate_splitting_count", substrate_splitting)
        .add_data("over_count_count", over_counts)
        .add_data("vol_hyp_fitted_count", fitted)
        .add_caveat(
            "Heuristic detection by import + regex. False positives possible "
            "for scripts that comment out CODATA constants or use them only "
            "for comparison rather than derivation."
        )
        .add_caveat(
            "Per calibration-inputs.md: m_n = m_p + Q_β (Hecke engine). "
            "Scripts using both m_p and m_n from CODATA are using 4 "
            "hadronic inputs where 3 suffice."
        )
    )
    out_path = _save_silent_witness(w)
    print(f"\nWitness: {out_path.name}")


if __name__ == "__main__":
    main()
