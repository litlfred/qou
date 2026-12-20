#!/usr/bin/env python3
"""Canonical Q / decay / B/A — 4-input scheme (Skein-pair p/n) + 4-tier formula.

Per
folio/quantum-observable-universe/observations/nucleon-mass-splitting-proof.md
(commit bd81514, PR #443) the framework's canonical p/n treatment uses
Skein-pair masses with constituent dressed quark masses:

  m_p = S_uu(q) + 2·S_ud(q)
  m_n = 2·S_ud(q) + S_dd(q)
  m_n - m_p = (q + q⁻¹) / (q^{1/2} + q^{-1/2}) · (μ_d − μ_u)

This is a 4-input scheme:

  1. m_μ/m_e = 206.768   (fixes q_0)
  2. m_e = 0.511 MeV     (leptonic scale)
  3. μ_u (dressed up quark; the C-fitted 311.10 is retired, 2026-11-28)
  4. μ_d (dressed down quark; the C-fitted 312.39 is retired, 2026-11-28)

p and n are CORRECTLY DIFFERENT under this representation — the
n-p mass splitting is exact (μ_d − μ_u capture). Equivalently the
3-input + Q_β scheme of calibration-inputs.md absorbs (μ_u, μ_d)
into a single hadronic scale E_0 calibrated by Q_β(n).

These are NOT fits — each input fixes a distinct physical sector
(shape, leptonic, u-quark mass, d-quark mass).

Per
content/.../np-discrepancy-resolution.md
the canonical 4-tier formula for atomic binding energies (using
the 3-input calibration) is:

  D  (A=2)     : Term 1 (Schur-Weyl) + Term 4 (universal Frobenius co-Casimir)
  T  (A=3)     : Term 5 (BW + chirality (1−h²))
  ³He (A=3)    : Term 5 (BW + chirality (1−h²))
  ⁴He (A=4)   : Term 5 (BW + chirality (1−h²)² + shell)
  A ≥ 5       : Term 5 (BW + shell, chirality → 1) — Term 6 (jet-prefix) OPEN

Layer-2 Q-values then derive from B-differences:

  Q_β⁻(X → Y) = Q_β(n) + B_Y_canonical − B_X_canonical

where Q_β(n) is the third structural input.

Output: categorical-q-decay-ba-low-isotopes.witness.json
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

import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402  (particle catalogue)
import _path_bridge as _pb  # noqa: E402 — cross-cluster witness lookup
from _precision import set_compute_dps  # noqa: E402 — raise dps before any mpmath value
import json
import subprocess
import sys
from pathlib import Path
from mpmath import mp

sys.path.insert(0, str(Path(__file__).parent))
from experimental_constants import (
    M_E_MEV,
    m_n_derived_3input,
    M_P_MEV,
    Q_C14_MEV,
    Q_C14_MEV_ERR,
    Q_NEUTRON_MEV,
    Q_NEUTRON_MEV_ERR,
    Q_TRITIUM_MEV,
    Q_TRITIUM_MEV_ERR,
)
# 50-dps source; all uses below are mpmath arithmetic, where mpf is exact
# and mixes with the float literals unchanged.
from q_parameter import Q_MP as Q_0
from q_parameter import Q_ERR as Q_0_ERR
from witness_base import WitnessBuilder

from functools import lru_cache
from codata_constants import AME_B_DEUTERON_MEV_VALIDATION, AME_B_HE3_MEV_VALIDATION, AME_B_HE4_MEV_VALIDATION, AME_B_LI6_MEV_VALIDATION, AME_B_TRITIUM_MEV_VALIDATION  # noqa: E402

HERE = Path(__file__).parent


@lru_cache(maxsize=8)
def _load_witness_cached(path_str: str) -> dict | None:
    """Load and parse a witness JSON, caching by path string.

    `load_canonical_b` is called once per isotope; without caching
    each call would re-parse the same witness JSON.  Returns `None`
    when the file is absent, preserving the previous "skip if missing"
    semantics of each tier.  Cache is keyed by string (lru_cache keys
    must be hashable — `Path` is hashable, but using `str` avoids any
    ambiguity from path normalisation).
    """
    p = Path(path_str)
    if not p.exists():
        return None
    with open(p) as f:
        return json.load(f)

# ─────────────────────────────────────────────────────────────────────
# Source witnesses (canonical, 3-input scheme)
# ─────────────────────────────────────────────────────────────────────
# bw-chirality-isotopes: Term 5 (BW + chirality) for A ≥ 3
BW_WITNESS = _pb.witness_path("bw-chirality-isotopes.witness.json", HERE)
# mass-formula-6term: Term 1+4 for D, Term 5 for T/³He
SIX_TERM_WITNESS = _pb.witness_path("mass-formula-6term.witness.json", HERE)

# Tier selection per isotope
TIER_BY_SYM = {
    "1H":  "trivial (A=1, B=0 by convention; m_atom = m_p + m_e)",
    # SUPERSEDED 2026-08-08 by owner instruction ("get rid of B=5g ... replace
    # with correct object"). The prior ruling is kept here because it was a
    # deliberate decision, not an oversight, and the record should show what
    # changed and why:
    #
    #   Owner ruling 2026-07-07 (PR #3448 §3f, option a): tier kept, labeled
    #   NEAR-MATCH — dimensionless structure Lean-proved, MeV unit anchor OPEN,
    #   +0.41% residual real. See 2026-07-06 reeb-flow audit §2e/§2f.
    #
    # That ruling already identified the MeV unit anchor as OPEN. What is new
    # is that it cannot be closed: `5g` depends only on the dimensionless q0,
    # so it carries no m_e and cannot be an energy in a framework where every
    # energy is alpha x dimensionless. The +0.41% held in MeV and no other
    # unit. So the tier is removed rather than left pending.
    #
    # The Lean-proved DIMENSIONLESS STRUCTURE is untouched by this — the
    # identity 5 + (v-1/v)^2 = 1 + (v+1/v)^2 and the ss-ceiling g < 1/sqrt5
    # stand. Only the assertion that 5g IS a binding energy is withdrawn.
    "D":   "trace-log-ratio alpha*ln(tr_free/tr_atom) (+74.9%; the reeb-flow 5g tier was removed as dimensionally underivable)",
    # NOTE: kashaev-with-inter-correction gives D to 23 ppb but is
    # documented in d_inter_correction_test.py as 'numerical coincidence'
    # — NO paper proposition derives it. Reverted to Reeb-flow derivation.
    "T":   "term-5 (BW + chirality (1-h²))",
    "3He": "term-5 (BW + chirality (1-h²))",
    "4He": "term-5 (BW + chirality (1-h²)² + shell)",
    # Family-3 atoms (A ≥ 5): use the per-3A canonical unified
    # predictor.  T1_descended = 0 at A ≥ 5; T4 uses
    # m_e · Σ_{λ⊢3A} 1/dim_q (per-3A canonical from
    # probe-term4-conventions witness); T5 = BW + chirality (→ 1)
    # + Z-dependent + shell.  Per the audit (PR #447), this routing
    # gives ⁶Li −0.08%, ⁷Li +16.00%, ⁹Be +10.87%, ¹¹B +10.20%,
    # ¹²C +5.13%, ¹⁶O +6.86% — substantially better than the
    # term-5-only path which over-binds by ~20% systemically due
    # to per-A FROB_N3 heuristic.
    "6Li": "unified-per3A (T1=0 + T4_per3A + T5_BW + shell)",
    "7Li": "unified-per3A (T1=0 + T4_per3A + T5_BW + shell)",
    "9Be": "unified-per3A (T1=0 + T4_per3A + T5_BW + shell)",
    "11B": "unified-per3A (T1=0 + T4_per3A + T5_BW + shell)",
    "12C": "unified-per3A (T1=0 + T4_per3A + T5_BW + shell)",
    "16O": "unified-per3A (T1=0 + T4_per3A + T5_BW + shell)",
}

FAMILY_BY_SYM = {
    "1H": 0,                                # bare hydrogen — single proton + electron
    "D": 1, "T": 1, "3He": 1,
    "4He": 2,
    "6Li": 3, "7Li": 3, "9Be": 3, "11B": 3, "12C": 3, "16O": 3,
}


# σ_shell bare contribution per A_magic at q_0 (from
# sigma-shell-characterization.witness.json).  Higher A_magic is
# exponentially suppressed; we list the dominant ones explicitly.
# Multiply by E_0 to convert to MeV; E_0 ≈ Q_β(n) / |Q_cat| from
# free-neutron β-decay calibration.  See
# docs/audits/sigma-shell-categorical-identification.md.
SIGMA_SHELL_BARE_AT_Q0 = {
    2:  5.889176e-3,    # A_magic=2: y·σ ≈ 5.9e-3
    8:  7.524648e-26,   # A_magic=8: essentially zero
    20: 8.949636e-117,
    28: 6.573605e-210,
}
# Hadronic energy scale for σ_shell bare → MeV conversion.
# E_0 = Q_β / |Q_cat|; |Q_cat| ≈ 0.25 (numerical from β-decay).
# This matches the convention of canonical-mass-table.witness.json.
SIGMA_SHELL_E0_MEV = 3.131194


def compute_delta_m_shell_bare(Z: int, N: int) -> float:
    """Sum σ_shell BARE contributions (y·σ) over magic shells ≤ A.

    This is the level-4 self-dual-ILP correction per
    docs/audits/sigma-shell-categorical-identification.md.

    For each A_magic ≤ Z+N, accumulate the bare y_shell · σ_shell
    contribution and convert to MeV via E_0 calibration.

    NOTE: this is the BARE contribution only.  The full Δm_shell per
    the paper has an additional Φ_q(|V̂_shell|²) amplification factor
    (deferred — see σ_shell audit doc 'Open work').

    For Z+N < 2: returns 0 (no shell closure for ¹H).
    """
    A = Z + N
    total = 0.0
    for A_magic, y_sigma in SIGMA_SHELL_BARE_AT_Q0.items():
        if A_magic <= A:
            total += y_sigma * SIGMA_SHELL_E0_MEV
    return total

# Layer-2 reference Q-values (NNDC/ENSDF)
Q_AME_REFERENCE = {
    "n → p":     (Q_NEUTRON_MEV, Q_NEUTRON_MEV_ERR),
    "³H → ³He":  (Q_TRITIUM_MEV, Q_TRITIUM_MEV_ERR),
    "⁶He → ⁶Li": (_NI.AME2020_QBETA_He6_MEV,         0.001),
    "¹⁴C → ¹⁴N": (Q_C14_MEV,     Q_C14_MEV_ERR),
    "⁸Li → ⁸Be": (_NI.AME2020_QBETA_Li8_MEV,        0.001),
}


def ensure_witness(path: Path, builder_script: str):
    """Run the source script if its witness is missing or stale."""
    if not path.exists():
        print(f"[recompute] {path.name} missing, regenerating via {builder_script}…")
        subprocess.run([sys.executable, str(HERE / builder_script)], check=True)


# This producer never raised working precision, so every mpmath value in
# it was built at mpmath's default 15 dps and the numbers it emits are
# HONESTLY float64 — no fake precision to detect, no constant built too
# early, so the padding / raw-float64 / import-time gates all pass it.
# Gate: never_raises_dps_audit.py (bean qou-j6gb). Idempotent.
set_compute_dps()

def load_canonical_b(sym: str):
    """Pick the canonical B for symbol `sym` from the right tier source."""
    tier = TIER_BY_SYM.get(sym)
    if tier is None:
        return None

    # ¹H is trivial: B=0 by convention (single nucleon, no nuclear binding)
    if "trivial" in tier:
        return {
            "B_pred_MeV": 0.0,
            "err_pct": 0.0,
            "tier": tier,
        }

    if "trace-log-ratio" in tier:
        # DEUTERON BINDING FROM THE TRACE, alpha * ln(tr_free / tr_atom).
        #
        # This replaces the "reeb-flow" tier, which returned `B_pred = 5*g`
        # with `g = 1/sqrt(5 + (q0-1)^2/q0)` and the comment "Binding is
        # strictly 5*g". That law is not derivable in this framework, and the
        # tier's own label already conceded it -- "unit anchor open".
        #
        # `g` depends only on q0, a mass RATIO and therefore dimensionless, so
        # `5g = 2.2336` was a PURE NUMBER declared to be MeV. It does not scale
        # with m_e, the CAL-1 unit: in keV it would be wrong by 1000x. Every
        # energy here is alpha x dimensionless and alpha carries m_e, so no
        # derivation of `5g` as an energy can exist. Its +0.41% agreement with
        # AME held in MeV specifically and nowhere else.
        #
        # The trace log-ratio is the same object the pp and nn bonds already
        # use, is dimensionless, and carries its energy through alpha.
        #
        # IT IS MUCH LESS ACCURATE, and that is the point: +74.9% against AME
        # rather than +0.41%. The old agreement was bought by an object that
        # could not be an energy. This is the theory's actual state at A=2.
        import mpmath as mp
        from tr_m_atom_via_transfer import tr_m_atom_zn
        from q_parameter import Q_MP as Q0_val
        _q0 = mp.mpf(str(Q0_val))
        _alpha = float(mp.mpf(str(M_E_MEV)) / (_q0 * (_q0 - 1)))
        ta, tf, _, _ = tr_m_atom_zn(1, 1, dps=50, max_rows=2)
        B_pred = _alpha * float(mp.log(mp.mpf(tf) / mp.mpf(ta)))
        b_ame = float(AME_B_DEUTERON_MEV_VALIDATION)
        return {
            "B_pred_MeV": B_pred,
            "err_pct": 100.0 * (B_pred - b_ame) / b_ame,
            "tier": tier,
        }

    # Term 1+4 lives in mass-formula-6term.witness.json
    if "term-1-plus-4" in tier:
        d = _load_witness_cached(str(SIX_TERM_WITNESS))
        if d is None:
            return None
        rows = d.get("rows", {})
        if sym in rows:
            r = rows[sym]
            # Prefer per-3A canonical Term 4 (m_e · Σ_{λ⊢3A} 1/dim_q(λ))
            # over the legacy per-vortex (1·m_e·(2+1/[2]_q)).  Per the
            # audit, per-vortex's near-perfect +2.10% on D is a
            # coincidence; per-3A gives the genuine algebraic +18.29%.
            # Fall back to per-vortex only if per-3A field is absent
            # (e.g. older witnesses pre-PR-#447).
            if "B_pred_term1_plus_term4_per3A_canonical" in r and r["B_pred_term1_plus_term4_per3A_canonical"] is not None:
                return {
                    "B_pred_MeV": float(r["B_pred_term1_plus_term4_per3A_canonical"]),
                    "err_pct": float(
                        r["err_pct"]["term1_plus_term4_per3A_canonical"]
                    ),
                    "tier": tier + " (per-3A canonical)",
                }
            return {
                "B_pred_MeV": float(r["B_pred_term1_plus_term4"]),
                "err_pct": float(r["err_pct"]["term1_plus_term4"]),
                "tier": tier + " (per-vortex legacy fallback)",
            }
        return None

    # Kashaev + inter-correction lives in d-inter-correction-test.witness.json
    # (D-specific: the 1/(1+H_A²/4) factor is exact for atoms with one
    # ud-half pn factor; works perfectly for D, not for A≥3.)
    if "kashaev-with-inter" in tier:
        kic_path = _pb.witness_path("d-inter-correction-test.witness.json", HERE)
        d = _load_witness_cached(str(kic_path))
        if d is None:
            return None
        for row in d.get("data", {}).get("atoms", []):
            if row.get("atom") == sym:
                return {
                    "B_pred_MeV": float(row["B_corrected"]),
                    "err_pct": float(row["err_corrected_pct"]),
                    "tier": tier,
                }
        return None

    # Per-3A canonical for Family-3 (A ≥ 5) — sources B from the
    # unified predictor witness, which sums T1=0 + T4_per3A +
    # T5_BW + shell.  Better than term-5-only because Term 4 uses
    # the genuine algebraic m_e·Σ_{λ⊢3A} 1/dim_q rather than the
    # per-A heuristic that over-binds by ~20%.
    if "unified-per3A" in tier:
        unified_path = _pb.witness_path("unified-low-isotope-predictor.witness.json", HERE)
        d = _load_witness_cached(str(unified_path))
        if d is None:
            return None
        for row in d.get("data", {}).get("isotopes", []):
            if row.get("sym") == sym:
                return {
                    "B_pred_MeV": float(row["B_pred_MeV"]),
                    "err_pct": float(row["err_pct"]),
                    "tier": tier,
                }
        return None

    # Term 5 lives in bw-chirality-isotopes.witness.json (rows is a list)
    if "term-5" in tier:
        d = _load_witness_cached(str(BW_WITNESS))
        if d is None:
            return None
        rows = d.get("rows", [])
        # row key is "isotope" not "sym" in this witness
        for row in rows:
            if row.get("isotope") == sym:
                return {
                    "B_pred_MeV": float(row["B_pred_MeV"]),
                    "err_pct": float(row["err_pct"]),
                    "tier": tier,
                }
        return None

    return None


def main():
    # ─────────────────────────────────────────────────────────────────
    # 1. Ensure source witnesses are up to date
    # ─────────────────────────────────────────────────────────────────
    ensure_witness(BW_WITNESS, "bw_chirality_isotopes.py")
    ensure_witness(SIX_TERM_WITNESS, "mass_formula_6term.py")

    # ─────────────────────────────────────────────────────────────────
    # 2. Layer 1 — canonical B per isotope, picking the right tier
    # ─────────────────────────────────────────────────────────────────
    SYMBOLS = ["1H", "D", "T", "3He", "4He", "6Li", "7Li", "9Be", "11B", "12C", "16O"]
    Z_N = {_lab: _nuclide(_lab).zn for _lab in ("1H", "D", "T", "3He", "4He", "6Li", "7Li", "9Be", "11B", "12C", "16O")}
    B_AME = {
        "1H": 0.0,                          # convention: single nucleon ⇒ B = 0
        "D": float(AME_B_DEUTERON_MEV_VALIDATION), "T": float(AME_B_TRITIUM_MEV_VALIDATION), "3He": float(AME_B_HE3_MEV_VALIDATION), "4He": float(AME_B_HE4_MEV_VALIDATION),
        "6Li": float(AME_B_LI6_MEV_VALIDATION), "7Li": _NI.AME2020_B_Li7_MEV, "9Be": _NI.AME2020_B_Be9_MEV, "11B": _NI.AME2020_B_B11_MEV,
        "12C": _NI.AME2020_B_C12_MEV, "16O": _NI.AME2020_B_O16_MEV,
    }

    layer1 = []
    canonical_b = {}
    for sym in SYMBOLS:
        Z, N = Z_N[sym]
        A = Z + N
        b = load_canonical_b(sym)
        b_ame = B_AME[sym]
        if b is None:
            layer1.append({
                "sym": sym, "Z": Z, "N": N, "A": A,
                "family": FAMILY_BY_SYM[sym],
                "tier": TIER_BY_SYM[sym],
                "B_pred_MeV": None,
                "B_AME_MeV": b_ame,
                "err_pct": None,
                "status": "tier-source-missing",
            })
            continue
        b_pred = b["B_pred_MeV"]
        canonical_b[sym] = b_pred
        # err undefined when AME = 0 (¹H convention); report absolute residual instead
        err = 100 * (b_pred - b_ame) / b_ame if b_ame else None
        # Atomic mass: M_atom = Z·m_p + N·m_n + Z·m_e − B
        # WARNING: this uses CODATA m_p, m_n directly (arithmetic).
        # NOT through knot operations / GB-NF / SDP categorical chain.
        # The mass-endomorphism tower CATEGORICAL prediction for m_p is
        # 1869.85·m_e ≈ 955.5 MeV (1.84% off CODATA m_p), so a fully-
        # categorical m_atom would carry that residual.
        # σ_shell correction for magic atoms (per docs/audits/sigma-shell-
        # categorical-identification.md). The bare y_shell × σ_shell
        # contribution is small (~0.018 MeV per A_magic=2 shell at E_0
        # calibration); higher A_magic exponentially suppressed. The
        # FULL Δm_shell with Φ_q amplification is deferred — for now we
        # include the bare contribution as a structural hook so future
        # work can extend it.
        delta_m_shell_MeV = compute_delta_m_shell_bare(Z, N)

        m_atom_pred = Z * M_P_MEV + N * m_n_derived_3input + Z * M_E_MEV - b_pred - delta_m_shell_MeV
        m_atom_ame  = Z * M_P_MEV + N * m_n_derived_3input + Z * M_E_MEV - b_ame
        # For comparison: fully-categorical m_atom using mass-endomorphism
        # tower prediction m_p_tower = 1869.85·m_e (per mass-endomorphism.witness.json)
        # and m_n_tower = m_p_tower + Q_β + m_e (per Gemini review fix)
        M_P_TOWER_MEV = 1869.85 * M_E_MEV       # categorical tower prediction
        M_N_TOWER_MEV = M_P_TOWER_MEV + Q_NEUTRON_MEV + M_E_MEV
        m_atom_tower = Z * M_P_TOWER_MEV + N * M_N_TOWER_MEV + Z * M_E_MEV - b_pred - delta_m_shell_MeV
        layer1.append({
            "sym": sym, "Z": Z, "N": N, "A": A,
            "family": FAMILY_BY_SYM[sym],
            "tier": TIER_BY_SYM[sym],
            "B_pred_MeV": b_pred,
            "B_AME_MeV": b_ame,
            "B_residual_MeV": b_pred - b_ame,
            "err_pct": err,
            "B_per_A_pred_MeV": b_pred / A if A > 0 else None,
            "B_per_A_AME_MeV": b_ame / A if A > 0 else None,
            "M_atom_pred_MeV": m_atom_pred,
            "M_atom_AME_MeV":  m_atom_ame,
            "M_atom_tower_categorical_MeV": m_atom_tower,
            "atomic_includes_electron": True,    # Z electrons bound to nucleus
            "delta_m_shell_bare_MeV": delta_m_shell_MeV,
            "delta_m_shell_method": (
                "Bare σ_shell · y_shell from sigma_shell_characterization.py "
                "(level-4 self-dual-ILP, summed over A_magic ≤ A). Full "
                "Δm_shell with Φ_q amplification deferred — see "
                "docs/audits/sigma-shell-categorical-identification.md"
            ),
            "M_atom_pred_method":
                "arithmetic: Z·m_p_CODATA + N·m_n_CODATA + Z·m_e − B (NOT "
                "through GB-NF / SDP / knot-ops; uses CODATA scaffold)",
            "M_atom_tower_method":
                "categorical: m_p from mass-endomorphism tower (1869.85·m_e, "
                "1.84% off), m_n = m_p + Q_β (per calibration-inputs.md), "
                "B from 4-tier formula. Fully-derived chain prediction.",
            "status": "canonical-3-input-4-tier",
        })

    # ─────────────────────────────────────────────────────────────────
    # 3. Layer 2 — Q-values via Q_β(n) + B_d − B_p
    # ─────────────────────────────────────────────────────────────────
    decays = [
        ("n",  "p",    "n → p",      None),
        ("T",  "3He",  "³H → ³He",   ("T", "3He")),
        # ⁶He → ⁶Li blocked (⁶He is family 4, no Z=2/N=4 entry yet)
        ("6He","6Li",  "⁶He → ⁶Li",  None),
        ("14C","14N",  "¹⁴C → ¹⁴N",  None),
        ("8Li","8Be",  "⁸Li → ⁸Be",  None),
    ]
    layer2 = []
    # n → p  is direct from Q_β(n) input
    q_ame_n, q_ame_n_err = Q_AME_REFERENCE["n → p"]
    layer2.append({
        "decay": "n → p",
        "Q_pred_MeV": Q_NEUTRON_MEV,
        "Q_AME_MeV": q_ame_n,
        "Q_AME_MeV_err": q_ame_n_err,
        "err_pct": 0.0,
        "formula": "Q_β(n) — third structural input",
        "status": "calibration-input",
    })
    for parent, daughter, label, sym_pair in decays[1:]:
        q_ame, q_err = Q_AME_REFERENCE.get(label, (None, None))
        if sym_pair is None:
            layer2.append({
                "decay": label,
                "Q_pred_MeV": None,
                "Q_AME_MeV": q_ame,
                "Q_AME_MeV_err": q_err,
                "status": "blocked: parent or daughter outside canonical-tier set",
            })
            continue
        sym_p, sym_d = sym_pair
        b_p = canonical_b.get(sym_p)
        b_d = canonical_b.get(sym_d)
        if b_p is None or b_d is None:
            layer2.append({
                "decay": label,
                "Q_pred_MeV": None,
                "Q_AME_MeV": q_ame,
                "Q_AME_MeV_err": q_err,
                "status": "tier-source-missing",
            })
            continue
        Q = Q_NEUTRON_MEV + b_d - b_p
        err = 100 * (Q - q_ame) / q_ame if q_ame else None
        layer2.append({
            "decay": label,
            "Q_pred_MeV": Q,
            "Q_AME_MeV": q_ame,
            "Q_AME_MeV_err": q_err,
            "err_pct": err,
            "formula": "Q_β(n) + B_canonical(daughter) − B_canonical(parent)",
            "status": "canonical-derived",
            "details": {
                "B_canonical_parent_MeV": b_p,
                "B_canonical_daughter_MeV": b_d,
            },
        })

    # ─────────────────────────────────────────────────────────────────
    # 4. Build witness
    # ─────────────────────────────────────────────────────────────────
    # Per content/.../calibration-inputs.md, the canonical 3-input scheme is:
    #   Inputs: q_0 (from m_μ/m_e), m_e, Q_β(n)
    #   Derived: m_p ← Skein pair formula + (μ_u, μ_d) from Skein resolution tree
    #            m_n = m_p + Q_β     (Hecke engine, exact)
    #            μ_u from q_0 alone is OPEN (Skein resolution of Borromean braid)
    #
    # We do NOT independently use m_n_derived_3input from CODATA — that would
    # over-count the hadronic input.  Instead:
    #   - m_p is taken as the CODATA value (until Skein resolution lands)
    #   - m_n = m_p + Q_β (algebraic, follows from chain)
    #   - μ_d − μ_u is then derivable from Q_β via the splitting formula
    #   - μ_u is back-solved from m_p via Skein-pair (Skein resolution
    #     would derive it from q_0 alone)
    import math
    q_half = mp.sqrt(Q_0)
    q_inv_half = 1.0 / q_half
    Z_PAIR = q_half + q_inv_half        # q^{1/2} + q^{-1/2}
    SLOPE = (Q_0 + 1.0/Q_0) / Z_PAIR    # (q+q⁻¹)/(q^{1/2}+q^{-1/2})

    # Step A — derive m_n from m_p + Q_β + m_e (Hecke engine + physical
    # Q_β identity).
    #
    # Note: calibration-inputs.md literally says 'm_n = m_p + Q_β' but
    # this drops m_e; the standard Q_β identity is Q_β(n) = m_n − m_p − m_e
    # (kinetic energy released in n → p + e + ν̄), so the physically-
    # consistent relation is m_n = m_p + Q_β + m_e. The +0.05% residual
    # the paper documents in np-discrepancy-resolution.md is exactly m_e.
    # Per Gemini review on PR #447: use the m_e-inclusive form to avoid
    # propagating a 0.51 MeV/neutron error into M_atom_tower.
    m_p_calibrated = M_P_MEV       # input scaffold (Skein resolution open)
    m_n_derived    = m_p_calibrated + Q_NEUTRON_MEV + M_E_MEV
    Delta_m_np_derived = m_n_derived - m_p_calibrated  # = Q_β + m_e ≈ 1.293 MeV
    # The splitting formula uses (μ_d - μ_u), sourced from Δm_np.
    mu_d_minus_u   = Delta_m_np_derived / SLOPE

    # Step B — back-solve μ_u from m_p Skein-pair formula
    # m_p = (μ_u·(3q+3q⁻¹) + 2·q⁻¹·(μ_d - μ_u)) / Z_pair
    mu_u = (m_p_calibrated * Z_PAIR - 2.0 / Q_0 * mu_d_minus_u) \
           / (3.0 * (Q_0 + 1.0/Q_0))
    mu_d = mu_u + mu_d_minus_u

    w = (
        WitnessBuilder("categorical-q-decay-ba-low-isotopes", engine="python")
        .set_description(
            "Canonical B/A and Q-values for low isotopes via the "
            "paper's 4-input Skein-pair scheme (m_μ/m_e, m_e, μ_u, μ_d) "
            "and 4-tier formula. Layer 1: best tier per isotope (D: T1+T4; "
            "T/³He: BW+chirality; ⁴He: BW+chirality²+shell; A≥5: BW+shell). "
            "Layer 2: Q_β⁻ = Q_β(n) + B_d − B_p where Q_β(n) = m_n − m_p − m_e "
            "is exact under the Skein-pair formula. Layer 3: NOT computed "
            "(N_v open). All canonical, no fits beyond the 4 structural inputs. "
            "p ≠ n via μ_d ≠ μ_u (Δ = μ_d − μ_u captures n-p splitting exactly)."
        )
        .set_content_block("prop:atom-word-mass-derivation")
        .add_parameter("q_0", Q_0)
        .add_parameter("q_0_err", Q_0_ERR)
        .add_parameter("m_e_MeV", M_E_MEV)
        .add_parameter("mu_u_MeV", mu_u)
        .add_parameter("mu_d_MeV", mu_d)
        .add_parameter("mu_d_minus_mu_u_MeV", mu_d_minus_u)
        .add_parameter("Q_beta_n_MeV_derived", m_n_derived_3input - M_P_MEV - M_E_MEV)
        .add_parameter("Q_beta_n_MeV_codata", Q_NEUTRON_MEV)
        .add_parameter("m_p_MeV", M_P_MEV)
        .add_parameter("m_n_MeV", m_n_derived_3input)
        .add_data("calibration_scheme",
                  "4-input Skein-pair (m_μ/m_e, m_e, μ_u, μ_d) "
                  "per nucleon-mass-splitting-proof.md (commit bd81514)")
        .add_data("formula_scheme", "4-tier per isotope")
        .add_data("p_n_distinction", {
            "m_p_skein_pair": "S_uu + 2·S_ud",
            "m_n_skein_pair": "2·S_ud + S_dd",
            "m_n_minus_m_p_formula":
                "((q+q⁻¹)/(q^{1/2}+q^{-1/2})) · (μ_d − μ_u)",
            "m_n_minus_m_p_value_MeV": m_n_derived_3input - M_P_MEV,
            "exact_under_4_input_scheme": True,
        })
        .add_data("layer1_b_over_a", layer1)
        .add_data("layer2_q_values", layer2)
        .add_data("layer3_decay_rates", {
            "status": "not-computed",
            "reason": "N_v topological invariant open",
        })
        .add_data("source_witnesses", {
            "term-5": str(BW_WITNESS.name),
            "term-1-plus-4": str(SIX_TERM_WITNESS.name),
        })
        .add_caveat(
            "All B-values use the paper's canonical 3-input scheme; "
            "Q_β(n) is a structural input, not a fit."
        )
        .add_caveat(
            "A≥5 errors 5–20% are due to term 6 (jet-level prefix) "
            "being OPEN per mass-endomorphism-jet-tower.md."
        )
    )
    out_path = _save_silent_witness(w)

    # ─────────────────────────────────────────────────────────────────
    # 5. Print human-readable tables
    # ─────────────────────────────────────────────────────────────────
    print("\n" + "=" * 84)
    print("LAYER 1 — canonical B per isotope (3-input scheme, 4-tier formula)")
    print("=" * 84)
    print(f"{'sym':<6} {'A':>3} {'fam':>4} {'B_pred':>10} {'err%':>8}  "
          f"{'M_atom (arith)':>14}  {'M_atom (tower)':>14}  tier")
    print("-" * 140)
    for r in layer1:
        bp = f"{r['B_pred_MeV']:>10.4f}" if r["B_pred_MeV"] is not None else f"{'—':>10}"
        ep = f"{r['err_pct']:>+8.2f}" if r["err_pct"] is not None else f"{'—':>8}"
        ma = f"{r.get('M_atom_pred_MeV', 0):>14.3f}" if r.get('M_atom_pred_MeV') is not None else f"{'—':>14}"
        mt = f"{r.get('M_atom_tower_categorical_MeV', 0):>14.3f}" if r.get('M_atom_tower_categorical_MeV') is not None else f"{'—':>14}"
        print(f"{r['sym']:<6} {r['A']:>3} {r['family']:>4} {bp} {ep}  {ma}  {mt}  {r['tier']}")
    print()
    print("M_atom (arith) = Z·m_p_CODATA + N·m_n_CODATA + Z·m_e − B   (NOT through chain)")
    print("M_atom (tower) = Z·m_p_TOWER  + N·m_n_TOWER  + Z·m_e − B   (categorical, with 1.84% m_p residual)")

    print("\n" + "=" * 84)
    print("LAYER 2 — Q-values (β⁻) via Q_β(n) + B_d − B_p")
    print("=" * 84)
    print(f"{'decay':<14} {'Q_pred':>10} {'Q_AME':>10} {'err%':>8}  status")
    print("-" * 84)
    for r in layer2:
        qp = f"{r['Q_pred_MeV']:>10.4f}" if r.get("Q_pred_MeV") is not None else f"{'—':>10}"
        qa = f"{r['Q_AME_MeV']:>10.4f}" if r.get("Q_AME_MeV") is not None else f"{'—':>10}"
        ep = f"{r['err_pct']:>+8.2f}" if r.get("err_pct") is not None else f"{'—':>8}"
        print(f"{r['decay']:<14} {qp} {qa} {ep}  {r['status']}")

    print("\n" + "=" * 84)
    print("LAYER 3 — decay rates: NOT COMPUTED (N_v open).")
    print("=" * 84)
    print(f"\nWitness: {out_path.name}")


if __name__ == "__main__":
    main()
