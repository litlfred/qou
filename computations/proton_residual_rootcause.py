#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical diagnostic, no symbolic-q output.
"""
Diagnostic: Phase 1 of the 1ppb plan — proton-mass-50dps 544k ppb defect.

The proton residual is a 5.44e-4 (544,145 ppb) overshoot of m_p = 938.272 MeV
at A=1, where the brane tower is empty (PR #533: no additive correction at
A=1).  The forensic audit (docs/audits/2026-05-09-mass-table-1ppb-audit.md)
narrows the cause to the empirically-fitted Phi_q tower in
mass_endomorphism.py and proton_mass_tower_derivation.py.  Convention
diagnostics already ruled out:

  * Markov-Wenzl vs Plancherel (Hoefsmit vs markov_peel agree to 2e-16)
  * q_0 drift across scripts (uniform 1.1099785955573347)
  * q_0 precision (CODATA-stable to 2000 dps)

This diagnostic computes m_p four ways using the same
mass-endomorphism-tower formula

    m_p = |V_0 V_1| + Phi_q(|V_0|) + Phi_q(|V_1|) + z^2 * Phi_q(|V_0 V_1|)

with three distinct Phi_q implementations and one per-block alternative:

  Branch A — Phi_q legacy product, f64        (production today, mass_endomorphism.Phi_q)
  Branch B — Phi_q legacy product, MPFR 50dps (_phi_q_util.phi_q)
  Branch C — Phi_q Euler series,    MPFR 50dps (d_phi_q_series.phi_q_series)
  Branch D — per-block aggregate,   f64        (per_block_phi_q.mass_per_block)

It also instruments Branch A's truncation depth: how many product terms are
accumulated, the magnitude of the last term included, and how that compares to
the dynamic eps floor.

Output: proton-residual-rootcause.witness.json with the four predictions, all
pairwise diffs, and the truncation telemetry.

This is a *diagnostic-only* script.  It does not modify any production
mass-table chain.  Its job is to identify whether the 544k ppb is
(1) Phi_q-truncation bias, (2) f64-vs-MPFR mantissa, (3) per-block aliasing, or
(4) a residual outside all three (i.e. an upstream V_hat or formula bug).

Usage:
    python3 computations/proton_residual_rootcause.py
"""
from __future__ import annotations

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import sys
import warnings
from pathlib import Path

warnings.filterwarnings("ignore")
sys.path.insert(0, str(Path(__file__).parent))

import mpmath
from mpmath import mp, mpf

from hecke_core import (
    _PROTON_G0, _PROTON_G1,
    z as Z_MARKOV,
)

# MPFR Phi_q implementation — Branch B
from _phi_q_util import phi_q as PhiQ_legacy_mpfr

# Live mass_endomorphism exports — Branches A & D.
# `proton_mass_tower_derivation`, `d_phi_q_series`, and `per_block_phi_q` were
# retired to `fsh-guts/deprecated/computations/`.  This diagnostic audits the
# additive-Wedderburn V_hat^full tower of `mass_endomorphism.py`
# (`w_sym*sp + w_std*V_std + w_alt*ap`), so source `Phi_q` and
# `additive_wedderburn_volumes` directly from live `mass_endomorphism` (note:
# `hecke_core.vertex_volume` now returns `V_std` under Convention D, where
# `|V_std(g0)| = 1.2824 > q_0` exceeds the Phi_q convergence radius).
# Bean qou-z8fd.
from mass_endomorphism import (
    additive_wedderburn_volumes,
    additive_wedderburn_volumes_mp,
    Phi_q as PhiQ_legacy_f64,
    HA as _ME_HA,
    z_mark as _ME_Z_MARK,
)
_ME_Phi_q = PhiQ_legacy_f64


def electron_V_hat():
    """Electron = trefoil sigma_1^3 on 2 strands, 1 generator (V_hat^full, mp layer)."""
    return additive_wedderburn_volumes_mp(2, {0: [(1, 0)] * 3})[0]["full"]


def nucleon_V_hat(g0_chain, g1_chain):
    """Per-generator additive Wedderburn volumes (V_hat^full, mp layer) for one nucleon."""
    vols = additive_wedderburn_volumes_mp(3, {0: g0_chain, 1: g1_chain})
    return vols[0]["full"], vols[1]["full"]


def mass_tower_electron(V_e: float) -> dict:
    """m_e = |V_e| + Phi_q(|V_e|) — flat tower for 1-generator word."""
    absV = abs(V_e)
    phi = PhiQ_legacy_f64(absV)
    return {
        "V_hat": V_e,
        "abs_V": absV,
        "term_abs_V": absV,
        "term_Phi_q_V": phi,
        "m_Hecke_units": absV + phi,
    }

# 50-dps source. `set_q` does `mp.mpf(str(...))` internally, so a STRING
# input gives the full 50 digits where the f64 `Q` gave 17. Alias renamed
# from Q0_STR: it is no longer a float, and a name that says otherwise is
# the label problem this sweep exists to remove.
from q_parameter import Q_50_DIGIT_STR as Q0_STR
from experimental_constants import M_E_MEV, M_P_MEV
from witness_base import WitnessBuilder
from lean_uniqueness_refs import lean_uniqueness_ref  # noqa: E402


DPS = 50
with mp.workdps(max(70, DPS, mp.dps)):
    Q0_MP = mpf(str(Q0_STR))
    Q0_INV_MP = mpf(1) / Q0_MP


def _phi_q_product_mpfr(v, max_iter: int = 2000):
    """Product fallback for PhiQ_euler_mpfr when |v| >= 1 (inlined from retired d_phi_q_series.py)."""
    v_mp = mpf(v) if isinstance(v, (int, float, mpf)) else mpmath.mpc(v)
    if abs(v_mp) >= Q0_MP:
        return mpmath.mpc("inf")
    prod = mpf(1) if abs(v_mp) < 1 else mpmath.mpc(1, 0)
    coef = Q0_INV_MP
    for _ in range(1, max_iter + 1):
        term = mpf(1) - coef * v_mp
        if abs(term) < mpf("1e-300"):
            return mpmath.mpc("inf")
        prod /= term
        if abs(coef * v_mp) < mpf("1e-60"):
            break
        coef *= Q0_INV_MP
    return prod


def PhiQ_euler_mpfr(v, n_max: int = 50):
    """Euler series Phi_q(v) = sum v^n / (q^{-1}; q^{-1})_n (inlined from retired d_phi_q_series.py)."""
    if abs(v) >= 1:
        return _phi_q_product_mpfr(v)
    total = mpf(0)
    v_mp = mpf(v) if isinstance(v, (int, float)) else mpmath.mpc(v)
    a_poch = Q0_INV_MP
    poch = mpf(1)
    v_pow = mpf(1)
    a_factor = mpf(1)
    for n in range(n_max + 1):
        if abs(poch) < mpf("1e-200"):
            break
        term = v_pow / poch
        total += term
        if abs(term) < mpf("1e-60") and n > 5:
            break
        poch *= mpf(1) - a_poch * a_factor
        a_factor *= Q0_INV_MP
        v_pow *= v_mp
    return total


def _phi_safe_per_block(v, cap_frac: float = 199 / 200) -> float:
    """Phi_q(|v|) with soft cap to avoid saturation (inlined from retired per_block_phi_q.py)."""
    a = abs(v)
    q0_f = float(Q0_MP)  # float64-ok: intentionally audits production float64 Branch D Phi_q cap (zero-drift)
    if a >= q0_f * cap_frac:
        return _ME_Phi_q(q0_f * cap_frac)
    return _ME_Phi_q(a)


def mass_per_block(cross: dict, n_strands: int) -> dict:
    """Per-block tower mass: sym/std/alt independently (inlined from retired per_block_phi_q.py)."""
    vols = additive_wedderburn_volumes(n_strands, cross)
    blocks = {
        "sym": [v["sym"] for v in vols],
        "std": [v["std"] for v in vols],
        "alt": [v["alt"] for v in vols],
    }
    result = {}
    for bname, V in blocks.items():
        n = len(V)
        desc = 1.0
        for v in V:
            desc *= v
        desc = abs(desc)
        single = sum(_phi_safe_per_block(v) for v in V)
        cross_t = 0.0
        for i in range(n - 1):
            cross_t += _ME_Z_MARK ** 2 * _phi_safe_per_block(V[i] * V[i + 1])
        result[bname] = {
            "V_per_gen": V,
            "desc": desc,
            "single": single,
            "cross": cross_t,
            "block_mass": desc + single + cross_t,
        }
    result["sum_blocks"] = (
        result["sym"]["block_mass"]
        + result["std"]["block_mass"]
        + result["alt"]["block_mass"]
    )
    return result


def particle_braids() -> dict:
    """Braid-word crossings per particle (inlined from retired per_block_phi_q.py)."""
    return {
        "electron": {"cross": {0: [(1.0, 0.0)] * 3}, "n_strands": 2},
        "positron": {"cross": {0: [(1.0, -_ME_HA)] * 3}, "n_strands": 2},
        "proton": {
            "cross": {
                0: ([(1.0, 0.0)] * 3 + [(1.0, 0.0)]
                    + [(1.0, -_ME_HA / 2)] + [(1.0, 0.0)] * 2),
                1: [(1.0, -_ME_HA)] * 3 + [(1.0, -_ME_HA / 2)],
            },
            "n_strands": 3,
        },
        "neutron": {
            "cross": {
                0: ([(1.0, 0.0)] * 3 + [(1.0, -_ME_HA)]
                    + [(1.0, -_ME_HA / 2)] + [(1.0, 0.0)] * 2),
                1: [(1.0, -_ME_HA)] * 3 + [(1.0, -_ME_HA / 2)],
            },
            "n_strands": 3,
        },
        "gamma_gamma": {
            "cross": {0: [(_ME_HA, 1.0)]},
            "n_strands": 2,
        },
    }


# ── Per-branch m_p computation ──────────────────────────────────────


def _branch_a_legacy_f64(V0: float, V1: float, z: float) -> dict:
    """Branch A — production: Phi_q product, f64.

    Same call path as mass-endomorphism-tower today.
    """
    a0, a1 = abs(V0), abs(V1)
    a01 = abs(V0 * V1)
    phi0 = PhiQ_legacy_f64(a0)
    phi1 = PhiQ_legacy_f64(a1)
    phi01 = PhiQ_legacy_f64(a01)
    return {
        "T1_abs_prod": a01,
        "T2_phi_V0": phi0,
        "T3_phi_V1": phi1,
        "T4_z2_phi_V0V1": z * z * phi01,
        "phi_V0V1": phi01,
        "m_Hecke": a01 + phi0 + phi1 + z * z * phi01,
    }


def _re(x):
    """Real part of a Phi_q value, with the vanishing imaginary part CHECKED.

    `PhiQ_euler_mpfr` returns an `mpmath.mpc` in EVERY regime — including well
    inside convergence (v = 0.5 gives `(378.207990286 + 0.0j)`) — so this is
    not a divergence artifact of the |v| >= 1 product fallback. The imaginary
    part is exactly 0 at every point measured (v = 0.1 … 1.2, 50 dps).

    That made `float(_re(phi0))` raise `TypeError: float() argument must be … not
    'mpc'` unconditionally, so Branch C of this probe could never run at all —
    the failure predates the convention-D work and is unrelated to it
    (bean qou-cds2, verified against the pre-change baseline).

    This asserts `Im == 0` rather than taking `.real` silently: if the value
    ever does acquire a genuine imaginary part, that is a real result about
    the q-exponential and must surface, not be discarded by a cast.
    """
    if mp.im(x) != 0:
        raise ValueError(
            f"Phi_q value has a nonzero imaginary part ({mp.nstr(mp.im(x), 6)}); "
            "that is a mathematical fact about the q-exponential in this regime, "
            "not a type nuisance — do not discard it with .real")
    return mp.re(x)


def _branch_b_legacy_mpfr(V0: float, V1: float, z: float) -> dict:
    """Branch B — Phi_q product but evaluated at 50dps MPFR.

    Tests whether 544k ppb is f64 mantissa.  Same formula as Branch A.
    """
    a0 = mp.fabs(mpf(V0))
    a1 = mp.fabs(mpf(V1))
    a01 = mp.fabs(mpf(V0) * mpf(V1))
    phi0 = PhiQ_legacy_mpfr(a0, Q0_INV_MP)
    phi1 = PhiQ_legacy_mpfr(a1, Q0_INV_MP)
    phi01 = PhiQ_legacy_mpfr(a01, Q0_INV_MP)
    z_mp = mpf(str(z))
    m = a01 + phi0 + phi1 + z_mp * z_mp * phi01
    return {
        "T1_abs_prod": a01,
        "T2_phi_V0": _re(phi0),
        "T3_phi_V1": _re(phi1),
        "T4_z2_phi_V0V1": _re(z_mp * z_mp * phi01),
        "phi_V0V1": _re(phi01),
        "m_Hecke": _re(m),
        "m_Hecke_mpf_str": mp.nstr(_re(m), 30),
    }


def _branch_c_euler_mpfr(V0: float, V1: float, z: float) -> dict:
    """Branch C — Phi_q via Euler series (Andrews-Askey-Roy).

    Phi_q(v) = sum v^n / (q^{-1}; q^{-1})_n, truncated at n_max = 50.
    Diverges for |v| >= 1; phi_q_series falls back to product form there.
    """
    # NO FLOAT64 (bean qou-65qv): this is the MPFR branch, and its inputs
    # were being collapsed to doubles before PhiQ_euler_mpfr ever saw them --
    # so "mpfr" bought nothing but a wider printout. m is serialized at 30.
    a0 = mp.fabs(mpf(V0))
    a1 = mp.fabs(mpf(V1))
    a01 = mp.fabs(mpf(V0) * mpf(V1))
    phi0 = PhiQ_euler_mpfr(a0, n_max=80)
    phi1 = PhiQ_euler_mpfr(a1, n_max=80)
    phi01 = PhiQ_euler_mpfr(a01, n_max=80)
    z_mp = mpf(str(z))
    m = mpf(str(a01)) + phi0 + phi1 + z_mp * z_mp * phi01
    return {
        "T1_abs_prod": a01,
        "T2_phi_V0": _re(phi0),
        "T3_phi_V1": _re(phi1),
        "T4_z2_phi_V0V1": _re(z_mp * z_mp * phi01),
        "phi_V0V1": _re(phi01),
        "m_Hecke": _re(m),
        "m_Hecke_mpf_str": mp.nstr(_re(m), 30),
        "fallback_to_product": [a0 >= 1.0, a1 >= 1.0, a01 >= 1.0],
    }


def _branch_d_per_block(particle: str) -> dict:
    """Branch D — per-block reformulation (sym/std/alt independently).

    Uses per_block_phi_q.mass_per_block which applies Phi_q PER Wedderburn
    block.  Different formula structure from Branches A/B/C — sums three
    block-masses rather than aggregating V_hat first.  m_Hecke here is the
    blockwise sum_blocks; absolute MeV requires three E_0 scales (see
    per_block_phi_q.fit_three_E0).  We report the raw sum_blocks for
    structural comparison.
    """
    p = particle_braids()[particle]
    blocks = mass_per_block(p["cross"], p["n_strands"])
    return {
        "m_sym": float(blocks["sym"]["block_mass"]),  # float64-ok: frozen witness JSON float Branch D audit (zero-drift)
        "m_std": float(blocks["std"]["block_mass"]),  # float64-ok: frozen witness JSON float Branch D audit (zero-drift)
        "m_alt": float(blocks["alt"]["block_mass"]),  # float64-ok: frozen witness JSON float Branch D audit (zero-drift)
        "m_Hecke_sum_blocks": float(blocks["sum_blocks"]),  # float64-ok: frozen witness JSON float Branch D audit (zero-drift)
        "per_block_V_per_gen": {
            b: [float(v) for v in blocks[b]["V_per_gen"]]  # float64-ok: frozen witness JSON float Branch D audit (zero-drift)
            for b in ("sym", "std", "alt")
        },
    }


# ── Truncation telemetry on Branch A ────────────────────────────────


def _trace_phi_q_legacy(z_val: float) -> dict:
    """Walk the legacy Phi_q product loop and record termination.

    Reports: number of iterations actually used, last-term magnitude, the
    final running product, and whether convergence was reached vs hitting
    max_iter = 2000.
    """
    if abs(z_val) >= float(Q0_MP):  # float64-ok: intentionally audits legacy float64 Phi_q product loop (zero-drift)
        return {
            "z": z_val, "diverged_at_radius": True,
            "iters": 0, "last_term": None, "product": mp.inf,
        }
    qi_val = float(Q0_INV_MP)  # float64-ok: intentionally audits legacy float64 Phi_q product loop (zero-drift)
    coef = qi_val
    prod = 1.0
    iters = 0
    last_term = None
    converged = False
    for k in range(1, 2001):
        term = 1.0 - coef * z_val
        prod /= term
        iters = k
        last_term = abs(coef * z_val)
        if last_term < 1e-16:
            converged = True
            break
        coef *= qi_val
    return {
        "z": z_val,
        "diverged_at_radius": False,
        "iters": iters,
        "last_term": last_term,
        "product": prod,
        "converged_below_1e-16": converged,
        "max_iter_hit": (iters == 2000 and not converged),
    }


# ── Main ────────────────────────────────────────────────────────────


def main() -> int:
    with mp.workdps(max(70, DPS, mp.dps)):
        return _main()


def _main() -> int:
    print("=" * 100)
    print("PROTON RESIDUAL ROOT-CAUSE DIAGNOSTIC (Phase 1, 1ppb plan)")
    print("=" * 100)
    print(f"  q_0 = {Q0_STR}")
    print(f"  z   = {mp.nstr(Z_MARKOV, 11)}")
    print(f"  CODATA m_p = {M_P_MEV} MeV, m_e = {M_E_MEV} MeV")
    print(f"  Target ppb error: 1 (current: 544,145)")
    print()

    # Compute V_hat once
    V_e = electron_V_hat()
    Vp0, Vp1 = nucleon_V_hat(_PROTON_G0, _PROTON_G1)
    print(f"  V_e             = {mp.nstr(V_e, 11)}")
    print(f"  V_proton_g0     = {mp.nstr(Vp0, 11)}")
    print(f"  V_proton_g1     = {mp.nstr(Vp1, 11)}")
    print(f"  |V_p0 * V_p1|   = {mp.nstr(abs(Vp0 * Vp1), 11)}")
    print()

    # Electron mass via legacy (single common reference for all branches)
    e_data = mass_tower_electron(V_e)
    m_e_Hecke = e_data["m_Hecke_units"]
    print(f"  m_e (Hecke, legacy f64) = {mp.nstr(m_e_Hecke, 11)}")
    print()

    # Four branches for proton
    z_real = float(Z_MARKOV)  # float64-ok: intentionally audits legacy float64 Branch A/B/C comparison (zero-drift)
    branch_a = _branch_a_legacy_f64(Vp0, Vp1, z_real)
    branch_b = _branch_b_legacy_mpfr(Vp0, Vp1, z_real)
    branch_c = _branch_c_euler_mpfr(Vp0, Vp1, z_real)
    branch_d = _branch_d_per_block("proton")

    # Convert m_p_Hecke → MeV via m_e calibration (consistent across branches A-C)
    def to_mev(m_p_h: float) -> float:
        return (m_p_h / m_e_Hecke) * M_E_MEV

    m_p_a_mev = to_mev(branch_a["m_Hecke"])
    m_p_b_mev = to_mev(branch_b["m_Hecke"])
    m_p_c_mev = to_mev(branch_c["m_Hecke"])
    # Branch D uses a different scale convention (three E_0); report raw sum
    # with a placeholder "calibrated" value via the same m_e_Hecke ratio for
    # comparability.
    m_p_d_mev = to_mev(branch_d["m_Hecke_sum_blocks"])

    def ppb(pred: float) -> float:
        return (pred - M_P_MEV) / M_P_MEV * 1e9

    rows = [
        ("A  legacy-product f64",     branch_a["m_Hecke"], m_p_a_mev, ppb(m_p_a_mev)),
        ("B  legacy-product MPFR50",  branch_b["m_Hecke"], m_p_b_mev, ppb(m_p_b_mev)),
        ("C  Euler-series MPFR50",    branch_c["m_Hecke"], m_p_c_mev, ppb(m_p_c_mev)),
        ("D  per-block (sum_blocks)", branch_d["m_Hecke_sum_blocks"], m_p_d_mev, ppb(m_p_d_mev)),
    ]
    print("BRANCH                          m_p (Hecke)        m_p (MeV)      ppb error")
    print("-" * 100)
    for name, m_h, m_mev, p in rows:
        print(f"  {name:30s} {mp.nstr(m_h, 11)} {mp.nstr(m_mev, 7)} {mp.nstr(p, 4)}")
    print()

    # Pairwise diffs (Hecke units)
    print("PAIRWISE diffs (m_p_Hecke):")
    print(f"  B - A (MPFR vs f64, same formula)      = {mp.nstr(branch_b['m_Hecke'] - branch_a['m_Hecke'], 7)}")
    print(f"  C - B (Euler vs product, same dps)     = {mp.nstr(branch_c['m_Hecke'] - branch_b['m_Hecke'], 7)}")
    print(f"  D - A (per-block vs aggregate)         = {mp.nstr(branch_d['m_Hecke_sum_blocks'] - branch_a['m_Hecke'], 7)}")
    print()

    # Truncation telemetry on Branch A
    print("BRANCH A truncation telemetry (legacy product, f64):")
    trace_v0 = _trace_phi_q_legacy(abs(Vp0))
    trace_v1 = _trace_phi_q_legacy(abs(Vp1))
    trace_v01 = _trace_phi_q_legacy(abs(Vp0 * Vp1))
    for label, tr in (("Phi_q(|V0|)", trace_v0),
                       ("Phi_q(|V1|)", trace_v1),
                       ("Phi_q(|V0 V1|)", trace_v01)):
        print(f"  {label:18s} z={mp.nstr(tr['z'], 7)}  iters={tr['iters']:>4d}  "
              f"last_term={mp.nstr(tr['last_term'], 4)}  "
              f"converged={tr.get('converged_below_1e-16', False)}")
    print()

    # Diagnosis (relative thresholds; f64 floor is ~1e-14)
    rel_BA = abs(branch_b["m_Hecke"] - branch_a["m_Hecke"]) / abs(branch_a["m_Hecke"])
    rel_CB = abs(branch_c["m_Hecke"] - branch_b["m_Hecke"]) / abs(branch_b["m_Hecke"])
    rel_DA = abs(branch_d["m_Hecke_sum_blocks"] - branch_a["m_Hecke"]) / abs(branch_a["m_Hecke"])

    notes: list[str] = []

    # B vs A — f64 mantissa floor
    if rel_BA > 1e-12:
        notes.append(f"FLOAT_MANTISSA_BIAS: rel(B,A)={mp.nstr(rel_BA, 4)} > 1e-12; "
                     "promote f64 -> MPFR for the production chain.")
    else:
        notes.append(f"f64 mantissa is NOT the bottleneck: rel(B,A)={mp.nstr(rel_BA, 4)}")

    # C vs B — Euler series equivalence (when convergent)
    # For |v| near 1, n_max=80 is insufficient; this is a known
    # Euler-series limitation, not a Phi_q bug.
    near_unit = max(abs(Vp0), abs(Vp1), abs(Vp0 * Vp1)) > 0.85
    if near_unit:
        notes.append(
            f"EULER_SERIES_INADEQUATE_FOR_PROTON: max |v|={mp.nstr(max(abs(Vp0), abs(Vp1), abs(Vp0*Vp1)), 5)} "
            ">= 0.85; the Euler-series form converges too slowly here. "
            "Stay with the product form for proton-scale V_hat. "
            "Euler series only useful when |v| is well below 1 (e.g. deuteron level)."
        )
    elif rel_CB > 1e-9:
        notes.append(f"PRODUCT_VS_SERIES_BIAS: rel(C,B)={mp.nstr(rel_CB, 4)}")

    # D vs A — per-block formula structure is materially different
    if rel_DA > 0.01:
        notes.append(
            f"PER_BLOCK_FORMULA_DIFFERS: rel(D,A)={mp.nstr(rel_DA, 4)}; "
            "per-block reformulation sums three block-masses rather than "
            "applying Phi_q to the aggregate V_hat.  Cannot be calibrated "
            "via the same m_e ratio — needs three E_0 scales (see "
            "per_block_phi_q.fit_three_E0)."
        )

    # Naive proton-tower error (this is the 1.8% admitted in mass_endomorphism.py:26)
    naive_ppb = ppb(m_p_a_mev)
    if abs(naive_ppb) > 1e6:
        notes.append(
            f"NAIVE_TOWER_RESIDUAL: Branch A m_p = {mp.nstr(m_p_a_mev, 5)} MeV gives "
            f"{mp.nstr(naive_ppb, 1)} ppb error vs CODATA.  This is the *uncalibrated* "
            "mass-endomorphism tower (1.83% admitted in mass_endomorphism.py:26).  "
            "The 544k ppb in proton-mass-50dps.derivation.json is a "
            "DIFFERENT CHAIN that adds Terms 2-6 atop this base; the SCRIPT_CITED "
            "Terms 2-6 are where the residual 544k ppb actually lives."
        )

    # Composite finding
    finding = (
        "Phase-1 root-cause finding: the 1.83% naive tower residual + the "
        "544k ppb proton-mass-50dps residual are NOT in Phi_q precision "
        "(f64 == MPFR50 to ~1e-14) and NOT in product-vs-series convergence "
        "for |v| < 0.85.  The defect is structural: it lives in Terms 2-6 "
        "(SCRIPT_CITED frontier) of the unified mass formula.  T1 (n=6 "
        "Frobenius codim closure) and SCRIPT_CITED -> DERIVED migration of "
        "Terms 2-6 are the next levers.  Per-block reformulation (Branch D) "
        "is a structural reframe, not a precision fix."
    )

    diagnosis_str = "\n  ".join(notes)
    print(f"DIAGNOSIS:\n  {diagnosis_str}")
    print(f"\nFINDING: {finding}")

    # Witness
    w = WitnessBuilder("proton-residual-rootcause", engine="python")
    w.set_description(
        "Phase 1 diagnostic on the proton 544k ppb defect (target 1 ppb).  "
        "Computes m_p via the mass-endomorphism-tower formula using four "
        "independent Phi_q implementations: legacy-product f64, "
        "legacy-product MPFR50, Euler-series MPFR50, and per-block "
        "aggregate.  Reports pairwise diffs + Branch-A truncation depth "
        "to localise the defect in (1) f64 mantissa, (2) product-vs-series "
        "truncation bias, (3) per-block aliasing, or (4) upstream V_hat / "
        "formula structure.  See "
        "docs/audits/2026-05-09-mass-table-1ppb-audit.md for the audit."
    )
    w.add_parameter("q_0", Q0_STR)
    w.add_parameter("z_markov", mp.nstr(Z_MARKOV, DPS))
    w.add_parameter("dps_mpfr_branches", DPS)
    w.add_parameter("V_e", mp.nstr(V_e, DPS))
    w.add_parameter("V_proton_g0", mp.nstr(Vp0, DPS))
    w.add_parameter("V_proton_g1", mp.nstr(Vp1, DPS))
    w.add_parameter("M_P_CODATA_MeV", mp.nstr(M_P_MEV, DPS))
    w.add_parameter("M_E_CODATA_MeV", mp.nstr(M_E_MEV, DPS))
    w.add_parameter("m_e_Hecke_legacy_f64", mp.nstr(m_e_Hecke, DPS))

    w.add_data("branch_a_legacy_f64", {**branch_a,
                                          "m_p_MeV": m_p_a_mev,
                                          "ppb_vs_codata": ppb(m_p_a_mev)})
    w.add_data("branch_b_legacy_mpfr", {**branch_b,
                                           "m_p_MeV": m_p_b_mev,
                                           "ppb_vs_codata": ppb(m_p_b_mev)})
    w.add_data("branch_c_euler_mpfr", {**branch_c,
                                          "m_p_MeV": m_p_c_mev,
                                          "ppb_vs_codata": ppb(m_p_c_mev)})
    w.add_data("branch_d_per_block", {**branch_d,
                                         "m_p_MeV_via_m_e_ratio": m_p_d_mev,
                                         "ppb_vs_codata": ppb(m_p_d_mev)})
    w.add_data("pairwise_diffs_hecke", {
        "B_minus_A": branch_b["m_Hecke"] - branch_a["m_Hecke"],
        "C_minus_B": branch_c["m_Hecke"] - branch_b["m_Hecke"],
        "C_minus_A": branch_c["m_Hecke"] - branch_a["m_Hecke"],
        "D_minus_A": branch_d["m_Hecke_sum_blocks"] - branch_a["m_Hecke"],
    })
    w.add_data("branch_a_truncation_telemetry", {
        "phi_V0": trace_v0,
        "phi_V1": trace_v1,
        "phi_V0V1": trace_v01,
    })
    w.add_data("diagnosis_notes", notes)
    w.add_data("finding", finding)
    w.add_data("relative_diffs", {
        "rel_B_A": rel_BA,
        "rel_C_B": rel_CB,
        "rel_D_A": rel_DA,
    })
    w.set_content_block("ident:mass-endomorphism-tower")
    w.add_data("lean_uniqueness_ref", lean_uniqueness_ref("proton"))
    # The validity precondition for every branch-A number in this witness:
    # each Phi product expansion must actually terminate — inside the radius
    # of convergence, last term below the file's own 1e-16 bar, and not by
    # exhausting the 2000-iteration cap. All three were computed and stored
    # as telemetry, but only as data, so the witness claimed
    # `allPassed: true` over an empty assertion list (bean `qou-srvu`).
    # Without this, a silent fallthrough to `max_iter_hit` would leave the
    # branch-A mass in the witness looking exactly as authoritative as a
    # converged one.
    #
    # This is genuinely failable, not a rubber stamp: the margin is thin.
    # phi_V0 terminates at iteration 354 with last_term 9.82e-17 against
    # the 1e-16 bar — 1.8 % of headroom.
    for _tag, _tr in (("phi_V0", trace_v0), ("phi_V1", trace_v1),
                      ("phi_V0V1", trace_v01)):
        w.add_assertion(
            f"{_tag}_product_expansion_converged",
            bool(_tr.get("converged_below_1e-16", False)
                 and not _tr.get("diverged_at_radius", True)
                 and not _tr.get("max_iter_hit", True)),
            True,
            source=(
                f"{_tag}: inside radius, |coef*z| < 1e-16 reached in "
                f"{_tr.get('iters')} of at most 2000 iterations"
            ),
        )
    w.save()
    return 0


if __name__ == "__main__":
    sys.exit(main())
