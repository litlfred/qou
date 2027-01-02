#!/usr/bin/env python3
"""
per_generator_V_hat_general.py — Plancherel-weighted Wedderburn V̂_i
for ARBITRARY H_n braid words.

Generalises `mass_at_3A_proper.per_generator_V_hat_3A` (atomic-only)
to any n_strands. This closes the compute-infrastructure gap
identified in `docs/audits/2026-05-25-t6-f-ell-derivation-attempt.md`:
the framework had per-generator V̂_i for atomic braids only, blocking
F_ℓ derivation for individual leptons.

Per `conj:per-braid-mass-tower`:
  V̂_i = Σ_{λ ⊢ n}  w_λ · χ_λ(W_i) / d_λ
  w_λ = d_q(λ)² / [n]_q!     (Plancherel)

This is the same formula as per_generator_V_hat_3A; the only change
is to accept arbitrary `n_strands` and `word` (without atomic-braid
construction). Plancherel-weighted character sum constrains
|V̂_i| ≤ q_0 (within Li_2^q convergence radius).

Apply to canonical lepton braids:
  electron = σ_1³ in H_2 (T(2,3) trefoil)
  muon = (σ_1 σ_2⁻¹)² in H_3 (4_1 figure-eight)
  tau = σ_1⁷ in H_2 (T(2,7) septafoil)

Computes proper V̂_i, then applies the canonical Li_2^q per-braid
mass tower to test F_ℓ derivation.
"""

from __future__ import annotations

from decimal import Decimal as _Dec
import mpmath as _mp_fmt
def _df(x):
    return _Dec(_mp_fmt.nstr(_mp_fmt.mpf(str(x)), 18))


import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import atomic_write_json  # noqa: E402
import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
from codata_2022_source import M_MU_OVER_M_E  # noqa: E402
from q_parameter import q_at  # noqa: E402
import json
import sys
from datetime import datetime, timezone
from pathlib import Path

import numpy as np  # float64-ok: numpy matrix trace / frozen witness JSON float field
import mpmath as mp
from _li_2_q_util import li_2_q as _li_2_q_cert  # noqa: E402 — certified Li_2^q (sums to working precision)

# Reuse Plancherel + seminormal infrastructure from mass_at_3A_proper
from mass_at_3A_proper import (
    Q0_PROTON,
    partitions_of, dim_q, qfac, _cached_seminormal,
)
from q_parameter import Q as Q0_FLOAT
from _precision import set_compute_dps  # noqa: E402


def per_generator_V_hat_general(
    n_strands: int,
    word: list[tuple[float, float, int]],
    *,
    weight_scheme: str = "plancherel",
    verbose: bool = False,
) -> list[dict]:
    """Per-generator V̂_i for arbitrary H_n braid word.

    Args:
        n_strands: number of strands n (≥ 2)
        word: list of (c, d, gen_idx) triples; each represents a
              factor (c·σ_{gen_idx} + d·1) at generator position gen_idx
        weight_scheme: "plancherel" (d_q(λ)² / [n]_q!)
        verbose: print V̂_i values

    Returns:
        list of dicts {"full": V̂_i (float), "gen_word": list of (c,d)}
        of length n_strands - 1
    """
    if n_strands < 2:
        return []
    n_gens = n_strands - 1

    # Group word by generator
    word_by_gen: list[list[tuple[float, float]]] = [[] for _ in range(n_gens)]
    for (c, d, g) in word:
        if 0 <= g < n_gens:
            word_by_gen[g].append((float(c), float(d)))  # float64-ok: numpy matrix trace / frozen witness JSON float field

    # Pin the anchor EXPLICITLY. `qfac`/`dim_q` default to the module-level q of
    # `hecke_characters`, which imports the SHIM's Q — rebound to muon whenever
    # the entry-point stem is manifest-listed. That is what made this function's
    # output a function of its CALLER: xi_ell_phi_q_probe and
    # t6_tau_h5_embedding_probe both derive their own q inline from the muon
    # ratio, never touch the manifest, and still moved 36 / 15 fields under an
    # anchor flip. The Plancherel weights below were the carrier. Bean qou-wee5.
    nfac = qfac(n_strands, Q0_PROTON)
    V_hat = [0.0] * n_gens

    # Plancherel weights
    weight_table: list[tuple[tuple[int, ...], float]] = []
    if weight_scheme == "plancherel":
        for shape in partitions_of(n_strands):
            dq = dim_q(shape, Q0_PROTON)
            weight_table.append((shape, (dq * dq) / nfac))
    else:
        raise ValueError(f"unknown weight_scheme: {weight_scheme}")

    # Character sum per Wedderburn block
    for (shape, w_lam) in weight_table:
        sigmas, dim, _syts = _cached_seminormal(shape, Q0_PROTON)
        if dim == 0:
            continue
        I_lam = np.eye(dim)
        for i in range(n_gens):
            w_i_steps = word_by_gen[i]
            if not w_i_steps:
                # Empty word at gen i → trace = dim → contrib = w_lam
                V_hat[i] += w_lam
                continue
            if i >= len(sigmas):
                continue
            M = I_lam
            for (c, d) in w_i_steps:
                M = M @ (c * sigmas[i] + d * I_lam)
            tr = float(np.trace(M))  # float64-ok: numpy matrix trace / frozen witness JSON float field
            V_hat[i] += w_lam * tr / dim

    out = []
    for i, V in enumerate(V_hat):
        out.append({"full": V, "gen_word": list(word_by_gen[i])})
    if verbose:
        print(f"  per-gen V̂ (H_{n_strands} Wedderburn, Plancherel):")
        for i, d in enumerate(out):
            print(f"    gen {i}: V̂ = {d['full']:+.6f}  word = {d['gen_word']}")
    return out


def li2q_mpmath(z_arg: mp.mpf, q: mp.mpf, max_terms: int = 500) -> mp.mpf:
    """Symmetric q-dilogarithm Li_2^q(z) at high precision."""
    # Was a local loop stopping at |t| < 1e-55; now the certified series.
    return _li_2_q_cert(z_arg, q)


def per_braid_mass_li2q(V_hats: list[float], q: mp.mpf, z: mp.mpf) -> dict:
    """Apply canonical Li_2^q per-braid mass tower (descended-dropped per
    canonical_plus_multibrane.py:tower_mass_level Li_2^q convention).

      m(W) = − Σ Li_2^q(−|V̂_i|) − z² Σ Li_2^q(−|V̂_i V̂_j|)
    """
    abs_V = [mp.fabs(mp.mpf(v)) for v in V_hats]
    n = len(abs_V)

    single = sum(-li2q_mpmath(-V, q) for V in abs_V)
    pair = mp.mpf(0)
    for i in range(n):
        for j in range(i + 1, n):
            VV = abs_V[i] * abs_V[j]
            pair += -z * z * li2q_mpmath(-VV, q)

    return {
        "abs_V": [float(v) for v in abs_V],  # float64-ok: numpy matrix trace / frozen witness JSON float field
        "single_sum": single,
        "pair_sum": pair,
        "total": single + pair,
        "max_abs_V": float(max(abs_V) if abs_V else 0),  # float64-ok: numpy matrix trace / frozen witness JSON float field
    }


def main() -> int:
    set_compute_dps()

    # Vol(4_1) EXACT = 2*Cl_2(pi/3); the literal printed 53 digits, correct to 19 (qou-ckbv)
    Vol_4_1 = 2 * mp.clsin(2, mp.pi / 3)
    cal2_target = M_MU_OVER_M_E
    cal_tau_e   = mp.mpf("3477.23")
    # q0 is the proton pin (owner ruling 2026-11-28), read through q_parameter so
    # QOU_Q0_ANCHOR=muon still selects the muon pin. It was solved inline from
    # m_mu/m_e = Vol(4_1)/hbar_q^2, the CAL-2 muon layer (bean qou-1c4y).
    q0 = q_at(mp.mp.dps)
    hbar_q = 1 - 1 / q0
    hbar_q_sq = hbar_q ** 2
    h = q0 - 1 / q0
    # convention D (owner ruling 2026-08-15, reaffirmed 2026-08-23):
    #   z_D = q^3/(q^2+1).  Was z_C = 1/(sqrt q + 1/sqrt q), excised.
    z = q0 ** 3 / (q0 ** 2 + 1)
    q0_f = float(q0)  # float64-ok: numpy matrix trace / frozen witness JSON float field
    h_f = float(h)  # float64-ok: numpy matrix trace / frozen witness JSON float field

    print(f"=== Substrate ===")
    print(f"  q_0 = {q0_f:.10f},  h = {h_f:.6f},  z = {_df(z):.6f}")
    print()

    # Canonical lepton braid words in (c, d, gen_idx) format
    leptons = {
        "electron σ_1³ T(2,3) in H_2": {
            "n_strands": 2,
            "word": [(1.0, 0.0, 0)] * 3,
        },
        "muon T(2,5) σ_1⁵ in H_2": {
            "n_strands": 2,
            "word": [(1.0, 0.0, 0)] * 5,
        },
        "muon 4_1 (σ_1σ_2⁻¹)² in H_3": {
            "n_strands": 3,
            "word": [
                (1.0, 0.0, 0),       # σ_1
                (1.0, -h_f, 1),      # σ_2⁻¹ = σ_2 - h
                (1.0, 0.0, 0),       # σ_1
                (1.0, -h_f, 1),      # σ_2⁻¹
            ],
        },
        "tau T(2,7) σ_1⁷ in H_2": {
            "n_strands": 2,
            "word": [(1.0, 0.0, 0)] * 7,
        },
    }

    print("=== Plancherel-weighted Wedderburn V̂_i per lepton ===")
    print(f"{'lepton':40s}  {'V̂_i':>40s}  {'max |V̂|':>10s}  {'< q_0?':>7s}")
    print("-" * 105)

    results = {}
    for name, b in leptons.items():
        V_data = per_generator_V_hat_general(b["n_strands"], b["word"])
        Vs = [d["full"] for d in V_data]
        max_V = max((abs(v) for v in Vs), default=0)
        in_radius = max_V < q0_f
        Vs_str = ", ".join(f"{v:+.4f}" for v in Vs)
        print(f"  {name:40s}  [{Vs_str:>38s}]  {max_V:10.4f}  {'YES' if in_radius else 'NO':>7s}")
        b["V_hat"] = Vs
        b["max_abs_V"] = max_V
        b["in_convergence_radius"] = in_radius
        b["mass_tower"] = per_braid_mass_li2q(Vs, q0, z)
        results[name] = b

    print()
    print("=== Mass ratios via Li_2^q canonical formula (descended-dropped) ===")
    m_e_dim = results["electron σ_1³ T(2,3) in H_2"]["mass_tower"]["total"]
    print(f"  Electron m_dim (calibration) = {_df(m_e_dim):.6f}")
    print()
    for name in ["muon T(2,5) σ_1⁵ in H_2", "muon 4_1 (σ_1σ_2⁻¹)² in H_3", "tau T(2,7) σ_1⁷ in H_2"]:
        m_dim = results[name]["mass_tower"]["total"]
        ratio = m_dim / m_e_dim if m_e_dim != 0 else mp.mpf("nan")
        codata = cal2_target if "muon" in name else cal_tau_e
        rel = (ratio - codata) / codata * 100 if codata != 0 else 0
        verdict = "CLOSE" if mp.fabs(rel) < 5 else ("PARTIAL" if mp.fabs(rel) < 50 else "OFF")
        print(f"  {name:40s}  m_dim = {_df(m_dim):+.6f}  ratio = {_df(ratio):+.4f}  CODATA = {_df(codata):.4f}  {_df(rel):+8.3f}%  [{verdict}]")
    print()

    # Verdict
    in_radius_all = all(b["in_convergence_radius"] for b in results.values())
    print(f"=== Verdict ===")
    print(f"  All V̂_i within Li_2^q convergence radius (|V̂| < q_0)? {'YES' if in_radius_all else 'NO'}")
    if in_radius_all:
        print(f"  ✓ Compute infrastructure works correctly.")
        print(f"  → Lepton mass ratios above are the canonical Li_2^q-formula predictions.")
        print(f"  → If ratios MATCH CODATA: F_ℓ derivation closes via canonical mass tower.")
        print(f"  → If ratios MISMATCH: framework needs additional structure beyond")
        print(f"    the per-braid mass tower (multi-day analytical work continues).")
    else:
        print(f"  Some V̂_i exceed convergence radius — Li_2^q diverges; results unreliable.")

    # Sanity check: V̂_e ≈ 0.594 per paper for electron
    V_e_paper = 0.594
    V_e_computed = abs(results["electron σ_1³ T(2,3) in H_2"]["V_hat"][0])
    print(f"\n=== Calibration check (electron V̂_e) ===")
    print(f"  Paper (mass-endomorphism-tower.md line 351): V̂_e ≈ {V_e_paper}")
    print(f"  Computed via per_generator_V_hat_general:    V̂_e = {V_e_computed:.6f}")
    print(f"  Match: {abs(V_e_computed - V_e_paper) < 0.01}")

    # Witness output
    witness_results = {}
    for name, b in results.items():
        witness_results[name] = {
            "n_strands": b["n_strands"],
            "word": [list(t) for t in b["word"]],
            "V_hat_per_generator": b["V_hat"],
            "max_abs_V": b["max_abs_V"],
            "in_convergence_radius": b["in_convergence_radius"],
            "mass_tower": {
                "abs_V": b["mass_tower"]["abs_V"],
                "single_sum": str(b["mass_tower"]["single_sum"]),
                "pair_sum": str(b["mass_tower"]["pair_sum"]),
                "total_mass_dim": str(b["mass_tower"]["total"]),
            },
        }

    witness = {
        "description": "per_generator_V_hat_general — Plancherel-weighted Wedderburn V̂_i for arbitrary H_n; applied to canonical lepton braids",
        "computation": "per_generator_V_hat_general",
        "audit_only": True,
        "precision_dps": 50,
        "context": {
            "closes": "compute infra gap for individual leptons identified in docs/audits/2026-05-25-t6-f-ell-derivation-attempt.md",
            "method": "Plancherel-weighted character sum V̂_i = Σ_λ (d_q(λ)²/[n]_q!) · χ_λ(W_i) / d_λ",
            "generalises": "mass_at_3A_proper.per_generator_V_hat_3A (was atomic-only)",
        },
        "constants": {
            "q_0": str(q0),
            "h": str(h),
            "z": str(z),
        },
        "leptons": witness_results,
        "electron_V_hat_calibration_check": {
            "paper_value": V_e_paper,
            "computed_value": V_e_computed,
            "matches_within_001": abs(V_e_computed - V_e_paper) < 0.01,
        },
        "timestamp": datetime.now(timezone.utc).isoformat(timespec="seconds"),
    }

    here = Path(__file__).resolve().parent
    out = here / "per-generator-V-hat-general.witness.json"
    # Provenance stamp (bean qou-4un2): this producer writes its
    # witness directly, so nothing else records which script made
    # it -- and a re-run of an unstamped producer DELETES the
    # scriptFile a downstream pass had added. resolve and stamp the q0 anchor.
    import os as _os  # noqa: E402 -- provenance stamp
    from qou_substrate.witness import WitnessBuilder as _WB
    witness.setdefault("scriptFile", _os.path.basename(__file__))
    _WB.stamp_staleness_metadata(
        witness, script_path=__file__, engine=None, q0_anchor=None)
    atomic_write_json(out, witness, indent=2, ensure_ascii=True)
    print(f"\nWitness: {out}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
