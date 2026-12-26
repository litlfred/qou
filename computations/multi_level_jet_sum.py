"""

CLASS-A acknowledged-anchor banner (per Workplan-0b, applies to
hardcoded CODATA-precision literals in this file as well — see
`docs/audits/2026-05-18-workplan-0b-m-n-substrate-derivation.md`).
The numeric mass / Q-value constants used here are validation-chain
anchors pending substrate derivation; until that lands, treat them
as CAL-3-ish acknowledged inputs, NOT independent calibrations.
The compute-integration-watcher I9 audit therefore classifies this
script as `ok_acknowledged_anchor` rather than as a registry-bypass
violation.
"""
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

#!/usr/bin/env python3
"""
Multi-level jet sum (STUB + single-level implementation).

Computes the mass tower summed across jet levels:

    𝔪(ρ) = Σ_{n=0}^{N} 𝔪^{(n)}(ρ)

where 𝔪^{(n)} is the per-level quadratic form from
rem:mass-endomorphism-jet-tower:

    𝔪^{(n)} = |Π V̂_i^{(n)}| + Σ Φ_q(|V̂_i^{(n)}|)
            + z² Σ_{i<j} Φ_q(|V̂_i^{(n)} V̂_j^{(n)}|)   (all pairs)

Two modes:

(a) generator-indexed (current): V̂_i^{(n)} is the
    atom_per_generator_volumes output at the braid on 3A strands
    (single level n=0 for now).  This is what tower_binding_full
    computes.

(b) SYT-cell-indexed (stub): V̂_k^{JM,(n)} via Jucys–Murphy
    eigenvalues at jet level n, summed over SYTs
    (rem:mass-tower-syt-cells).  Not yet implemented — requires
    jet-level propagation of V̂.

For now, this module implements the flat single-level sum and
a placeholder multi-level iterator that delegates to a
user-supplied per-level V̂ builder.  The implementation of
actually DIFFERENT V̂ at different jet levels is a separate
refactor (requires jet-lifted Hecke machinery).
"""
import sys
import json
from pathlib import Path
from datetime import datetime, timezone

import mpmath as mp

sys.path.insert(0, str(Path(__file__).parent))
import _path_bridge  # noqa: F401, E402 — substrate path bridge (codata_constants)
from _precision import fmt, set_compute_dps  # noqa: E402

set_compute_dps()

from codata_constants import (  # noqa: E402
    AME_B_HE3_MEV_VALIDATION,
    AME_B_HE4_MEV_VALIDATION,
    M_P_MEV_VALIDATION,  # full-precision m_p for E_0 anchor
)
from hecke_core import atom_per_generator_volumes  # noqa: E402
from q_parameter import Q_MP  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402

q0 = Q_MP
qi0 = mp.mpf(1) / q0
z_mark = q0 ** 3 / (q0 ** 2 + 1)  # Convention D Markov parameter z = q^3/(q^2+1)


_PHI_Q_CACHE: dict[tuple[int, str], mp.mpf] = {}


def Phi_q(z_val, max_k=2000):
    """Non-perturbative quantum dilogarithm Φ_q(z) = ∏_{k≥1} (1 - q⁻ᵏ z)⁻¹ (mpmath)."""
    z_mp = mp.mpf(z_val)
    key = (mp.mp.prec, mp.nstr(z_mp, mp.mp.dps + 5))
    cached = _PHI_Q_CACHE.get(key)
    if cached is not None:
        return cached
    tiny = mp.mpf(10) ** (-(mp.mp.dps + 5))
    pole_tol = mp.mpf(10) ** (-(mp.mp.dps + 20))
    product = mp.mpf(1)
    qi_pow = qi0
    for _ in range(max_k):
        term = qi_pow * z_mp
        factor = mp.mpf(1) - term
        if abs(factor) < pole_tol:
            _PHI_Q_CACHE[key] = mp.inf
            return mp.inf
        product /= factor
        if abs(term) < tiny:
            break
        qi_pow *= qi0
    _PHI_Q_CACHE[key] = product
    return product


def mass_per_level(vols, *, include_all_pairs: bool = True):
    """Per-level quadratic mass term.

    vols: list of dicts with key 'full' — V̂_i at this jet level.
    include_all_pairs: True for all (i<j); False for |i−j|=1 only
    (prop's adjacent-only form).
    """
    n = len(vols)
    desc = mp.mpf(1)
    for v in vols:
        desc *= mp.mpf(v["full"])
    desc = abs(desc)
    single = mp.fsum(Phi_q(v["full"]) for v in vols)
    cross_terms = []
    z2 = z_mark ** 2
    if include_all_pairs:
        for i in range(n):
            vi = mp.mpf(vols[i]["full"])
            for j in range(i + 1, n):
                cross_terms.append(z2 * Phi_q(abs(vi * mp.mpf(vols[j]["full"]))))
    else:
        for i in range(n - 1):
            cross_terms.append(
                z2 * Phi_q(abs(mp.mpf(vols[i]["full"]) * mp.mpf(vols[i + 1]["full"])))
            )
    cross = mp.fsum(cross_terms) if cross_terms else mp.mpf(0)
    return desc, single, cross, desc + single + cross


def tower_sum(per_level_vols, *, include_all_pairs: bool = True):
    """Sum over jet levels: Σ_n 𝔪^{(n)}.

    per_level_vols: list (indexed by jet level n) of per-generator
    V̂ lists at that level.  If only one level is given, returns the
    single-level mass.
    """
    total = mp.mpf(0)
    level_totals = []
    for n, vols in enumerate(per_level_vols):
        _, _, _, m_n = mass_per_level(vols, include_all_pairs=include_all_pairs)
        total += m_n
        level_totals.append({"level": n, "m_n": m_n, "n_gens": len(vols)})
    return total, level_totals


# ── Single-level binding via multi-level interface ──
# Uses tower_binding_full's atom_per_generator_volumes as the ONLY
# level; a genuine multi-level version would require per-level
# V̂-lifting that isn't implemented yet.

def get_ilp_ground(Z, N):
    p = Path(__file__).parent / "confinement-level-walk.witness.json"
    if not p.exists():
        return {"m_pp": 1, "m_pn": 1, "m_nn": 1}
    w = json.loads(p.read_text())
    atoms = w.get("levels", {}).get("3", {}).get("atoms", {})
    for _k, d in atoms.items():
        if d.get("Z") == Z and d.get("N") == N and not d.get("unstable"):
            return d["ground_state"]
    return {"m_pp": 1, "m_pn": 1, "m_nn": 1}


# Proton-tower calibration: m_proton_tower / m_proton_MeV, so that
# E_0_PROTON_TOWER_MEV · m_proton_tower_cat = 938.272 MeV.  Used by
# the H_3-per-generator tower path (tower_binding_full) as its
# per-cat-unit MeV conversion.  Distinct from the β-decay calibration
# E_0_BETA_DECAY_MEV = 0.78233356 MeV used by the canonical Markov-trace
# path — which path applies depends on which tower is being summed.
_M_PROTON_TOWER_CAT = mp.mpf("1178995.5254")  # from mass_endomorphism.py witness
_M_P_MEV = mp.mpf(str(M_P_MEV_VALIDATION))
E_0_PROTON_TOWER_MEV = _M_P_MEV / _M_PROTON_TOWER_CAT


def binding_flat_all_pairs(Z, N, E_0=E_0_PROTON_TOWER_MEV):
    """Flat single-level binding with all-pairs cross-term.

    Prop-compliant EXCEPT that |i−j|≥2 pairs are INCLUDED (against
    claim 1 of ident:mass-endomorphism-tower, which asserts adjacent
    only).  Matches the jet-brane reformulation
    (rem:mass-endomorphism-jet-tower) at a single jet level.

    ``E_0`` defaults to the proton-tower calibration
    (E_0_PROTON_TOWER_MEV) since this path uses the H_3-per-generator
    V̂ built via atom_per_generator_volumes — same convention as
    tower_binding_full.  The β-decay calibration (0.78233356 MeV) applies
    to the canonical Markov-trace path, not this tower.
    """
    gs = get_ilp_ground(Z, N)
    va = atom_per_generator_volumes(
        Z, N, include_inter=True,
        m_pp=gs["m_pp"], m_pn=gs["m_pn"], m_nn=gs["m_nn"])
    vf = atom_per_generator_volumes(Z, N, include_inter=False)
    total_a, _ = tower_sum([va], include_all_pairs=True)
    total_f, _ = tower_sum([vf], include_all_pairs=True)
    return E_0 * (total_f - total_a)


if __name__ == "__main__":
    ATOMS = [
        ("D",    1, 1,  mp.mpf(str(_NI.AME2020_B_H2_MEV))),
        ("T",    1, 2,  mp.mpf(str(_NI.AME2020_B_H3_MEV))),
        ("3He",  2, 1,  mp.mpf(str(AME_B_HE3_MEV_VALIDATION))),
        ("4He",  2, 2,  mp.mpf(str(AME_B_HE4_MEV_VALIDATION))),
        ("6Li",  3, 3,  mp.mpf("32.0")),
        ("9Be",  4, 5,  mp.mpf(str(_NI.AME2020_B_Be9_MEV))),
        ("10B",  5, 5,  mp.mpf(str(_NI.AME2020_B_B10_MEV))),
        ("12C",  6, 6,  mp.mpf(str(_NI.AME2020_B_C12_MEV))),
        ("14N",  7, 7,  mp.mpf(str(_NI.AME2020_B_N14_MEV))),
        ("16O",  8, 8,  mp.mpf(str(_NI.AME2020_B_O16_MEV))),
    ]
    print("=" * 100)
    print("MULTI-LEVEL JET SUM — flat single-level, all-pairs quadratic")
    print(f"q₀ = {mp.nstr(q0, 7)}, z² = {mp.nstr(z_mark**2, 5)}")
    print("Jet-level multi-level summation is STUBBED — single level only.")
    print("=" * 100)

    results = []
    print(f"  {'Atom':>6} {'A':>3} {'B_AME':>8} {'B_pred':>10} {'|Δm/m|%':>10}")
    print("  " + "-" * 50)
    for name, Z, N, B_AME in ATOMS:
        A = Z + N
        B = binding_flat_all_pairs(Z, N)
        dm = abs(B - B_AME) / (A * _M_P_MEV) * 100
        print(f"  {name:>6} {A:>3} {mp.nstr(B_AME, 8):>8} {mp.nstr(B, 10):>10} {mp.nstr(dm, 6):>9}%")
        results.append({
            "atom": name, "Z": Z, "N": N, "A": A,
            "B_AME_MeV": mp.nstr(B_AME, 20),
            "B_pred_MeV": fmt(B, 25),
            "delta_m_over_m_pct": fmt(dm, 25),
        })

    stable = [r for r in results if r["A"] >= 6]
    if stable:
        errs = [mp.mpf(r["delta_m_over_m_pct"]) for r in stable]
        print(f"\nStable A≥6 mean |Δm/m|% = {mp.nstr(mp.fsum(errs)/len(errs), 6)}%")

    witness = {
        "computation": "multi-level-jet-sum",
        "description": (
            "Multi-level jet sum of mass tower — CURRENT IMPL is a "
            "single-level flat sum with all-pairs quadratic term "
            "(matching rem:mass-endomorphism-jet-tower's single-"
            "level form).  A genuine multi-level version requires "
            "jet-lifted V̂ at each level n; per-level lift not yet "
            "implemented.  This module is a stub that documents the "
            "interface and provides the single-level flat sum for "
            "callers migrating from tower_binding_full."
        ),
        "timestamp": datetime.now(timezone.utc).isoformat(),
        "parameters": {"q0": fmt(q0, 50), "z_markov_sq": fmt(z_mark**2, 50),
                        "include_all_pairs": True,
                        "multi_level_implemented": False},
        "results": results,
    }
    out = Path(__file__).parent / "multi-level-jet-sum.witness.json"
    # Provenance stamp (bean qou-4un2): this producer writes its
    # witness directly, so nothing else records which script made
    # it -- and a re-run of an unstamped producer DELETES the
    # scriptFile a downstream pass had added. resolve and stamp the q0 anchor.
    import os as _os  # noqa: E402 -- provenance stamp
    from qou_substrate.witness import WitnessBuilder as _WB
    witness.setdefault("scriptFile", _os.path.basename(__file__))
    _WB.stamp_staleness_metadata(
        witness, script_path=__file__, engine="mpmath", q0_anchor=None)
    atomic_write_json(out, witness, indent=2)
    print(f"\nWitness: {out}")
