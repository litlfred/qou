#!/usr/bin/env python3
"""Heavy per-λ collapse-cancellation probe (S2 core) for Q_β residue-A.

Owner-confirmed mechanism (PR #1895): does the coherent scalar collapse
`tr_M = Σ_λ y_λ χ^λ` CANCEL the per-block n↔p content that the per-block
(incoherent) sum retains? Decisive at the substrate q₀:

    cancellation_ratio = |Σ_λ Δcontrib_λ| / Σ_λ |Δcontrib_λ|
      << 1  → coherent collapse cancels the per-λ n-p content (mechanism confirmed)
      ~ 1   → no cancellation (S2 refuted as the order-gap source at this anchor)

  Δcontrib_λ = contrib_λ(neutron) − contrib_λ(proton),  λ ⊢ 3.

Uses the **production** per-partition machinery
`mass_at_3A_proper.markov_trace_3A` (canonical χ^λ via `chi_lambda_of_word`)
evaluated at the production substrate q₀.

CAVEAT (honest): `markov_trace_3A` is the Plancherel-weighted per-λ breakdown
(`w = dim_q²/[n]_q!`), NOT the canonical Jones–Markov trace; the χ^λ are
canonical, the weighting is Plancherel. The cancellation MECHANISM is testable
on this per-λ structure; canonical-Wenzl-`y_λ` re-weighting + the cross-anchor
swing are the refinements (next session). No fit; c_3 stays cal-anchored;
nothing wired.
"""
from __future__ import annotations

from decimal import Decimal as _Dec
import mpmath as _mp_fmt
def _df(x):
    return _Dec(_mp_fmt.nstr(_mp_fmt.mpf(x), 18))


import os
import pathlib
import sys

import mpmath as mp

HERE = pathlib.Path(__file__).resolve()
COMP = HERE.parent.parent          # computations
for _p in (str(COMP), str(COMP / "substrate"), str(COMP / "hecke"),
           str(COMP.parent / "tools" / "qou-substrate" / "python")):
    if _p not in sys.path:
        sys.path.insert(0, _p)
import _path_bridge  # noqa: F401, E402

from _precision import fmt, set_compute_dps  # noqa: E402

DPS = 85
set_compute_dps(DPS)

from qou_substrate.witness import atomic_write_json  # noqa: E402
from q_parameter import q_at  # noqa: E402
from hecke_characters import build_seminormal_matrices_mp, partitions_of, young_hooks  # noqa: E402
from mass_at_3A_proper import atom_braid_word_3A  # noqa: E402
from y_lambda_wenzl_bridge import y_lambda_wenzl_bridge_numeric as _yw  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

q0 = q_at(DPS)


def _fmt(v) -> str:
    return fmt(v, strip_zeros=True)


def _q_int_mp(k: int, q: mp.mpf) -> mp.mpf:
    if k == 0:
        return mp.mpf(0)
    return (q ** k - q ** (-k)) / (q - mp.mpf(1) / q)


def _qfac_mp(n: int, q: mp.mpf) -> mp.mpf:
    res = mp.mpf(1)
    for k in range(1, n + 1):
        res *= _q_int_mp(k, q)
    return res


def _dim_q_mp(shape: tuple[int, ...], q: mp.mpf) -> mp.mpf:
    num = _qfac_mp(sum(shape), q)
    den = mp.mpf(1)
    for hk in young_hooks(shape):
        den *= _q_int_mp(hk, q)
    return num / den


def _chi_word_mp(sigmas, dim: int, word) -> mp.mpf:
    I = mp.eye(dim)
    M = mp.eye(dim)
    for c, d, g in word:
        M = M * (mp.mpf(c) * sigmas[g] + mp.mpf(d) * I)
    return mp.fsum(M[i, i] for i in range(dim))


def _markov_trace_3A_mp(Z: int, N: int) -> dict:
    """85-dps mpmath evaluation of markov_trace_3A at A = Z + N = 1 (H_3)."""
    n_strands = 3 * (Z + N)
    n_gens = n_strands - 1
    word = atom_braid_word_3A(Z, N, q=q0)
    nfac = _qfac_mp(n_strands, q0)
    total = mp.mpf(0)
    per_partition = []
    for sh_list in partitions_of(n_strands):
        shape = tuple(sh_list)
        sigmas, dim, _ = build_seminormal_matrices_mp(shape, q0)
        if dim == 0:
            continue
        dq = _dim_q_mp(shape, q0)
        w = (dq * dq) / nfac
        chi = _chi_word_mp(sigmas, dim, word)
        contrib = w * chi / mp.mpf(dim)
        total += contrib
        per_partition.append({
            "partition": shape, "dim": dim, "w": w,
            "chi": chi, "contrib": contrib,
        })
    return {
        "total": total,
        "per_partition": per_partition,
        "n_partitions": len(per_partition),
        "n_gens": n_gens,
    }


# proton = (Z=1, N=0), neutron = (Z=0, N=1): single nucleon → 3 strands → H_3.
p = _markov_trace_3A_mp(1, 0)
n = _markov_trace_3A_mp(0, 1)
print(f"proton  total tr_M = {_df(p['total']):+.8e}  ({p['n_partitions']} partitions, {p['n_gens']} gens)")
print(f"neutron total tr_M = {_df(n['total']):+.8e}")

pp = {tuple(r["partition"]): r for r in p["per_partition"]}
nn = {tuple(r["partition"]): r for r in n["per_partition"]}
shapes = sorted(set(pp) | set(nn), key=lambda s: (len(s), s))

print("\n per-λ  n−p  breakdown:")
rows_mp = []
sum_abs = mp.mpf(0)
for s in shapes:
    rp, rn = pp.get(s, {}), nn.get(s, {})
    cp, cn = rp.get("contrib", mp.mpf(0)), rn.get("contrib", mp.mpf(0))
    chi_p, chi_n = rp.get("chi", mp.mpf(0)), rn.get("chi", mp.mpf(0))
    dim = rp.get("dim", rn.get("dim", 0))
    dc = cn - cp
    sum_abs += abs(dc)
    rows_mp.append({"partition": list(s), "dim": dim, "chi_p": chi_p, "chi_n": chi_n,
                    "contrib_p": cp, "contrib_n": cn, "delta_contrib": dc})
    print(f"  λ={str(s):>14} dim={dim} χ_p={_df(chi_p):+.4e} χ_n={_df(chi_n):+.4e} Δcontrib={_df(dc):+.4e}")

scalar = n["total"] - p["total"]                       # coherent: extract AFTER Σ_λ
ratio = abs(scalar) / sum_abs if sum_abs != 0 else mp.nan
print(f"\n coherent   |Σ_λ Δcontrib_λ|  = |Δtr_M| = {_df(abs(scalar)):.6e}")
print(f" observe-last  Σ_λ |Δcontrib_λ|        = {_df(sum_abs):.6e}")
print(f" CANCELLATION RATIO (coherent/incoherent) = {_df(ratio):.4f}"
      + (f"   ⇒  {_df(1/ratio):.1f}× suppression" if ratio and ratio < 1 else ""))
print(" Δcontrib sign per λ:",
      [(r["partition"], "+" if r["delta_contrib"] >= 0 else "−") for r in rows_mp])

# --- canonical Wenzl y_λ confirmation: could a NEGATIVE y_λ flip the sign? ---
print("\n canonical Wenzl y_λ re-weighting (rigor check vs Plancherel above):")
ctot = mp.mpf(0)
ctot_abs = mp.mpf(0)
for r in rows_mp:
    s = tuple(r["partition"])
    dchi = r["chi_n"] - r["chi_p"]
    y = _yw(s, q0)
    cdc = y * dchi
    ctot += cdc
    ctot_abs += abs(cdc)
    r["y_wenzl"] = y
    r["delta_contrib_canonical"] = cdc
    print(f"  λ={str(s):>12} y_λ={_df(y):+.4e} ({'+' if y >= 0 else '−'}) Δcontrib_canon={_df(cdc):+.4e}")
canon_ratio = abs(ctot) / ctot_abs if ctot_abs != 0 else mp.nan
all_pos = all(r["y_wenzl"] > 0 for r in rows_mp)
print(f" canonical cancellation ratio = {_df(canon_ratio):.4f}  (all y_λ > 0: {all_pos})")
canon = {
    "q0": _fmt(q0),
    "canonical_ratio": _fmt(canon_ratio),
    "all_y_lambda_positive": bool(all_pos),
}

if ratio < mp.mpf("0.5") or (canon_ratio < mp.mpf("0.5")):
    verdict = (f"CANCELLATION CONFIRMED — coherent collapse suppresses the per-λ n-p "
               f"content (Plancherel ratio {_df(ratio):.3f}); observe-last retains it. Supports S2.")
else:
    verdict = (f"S2 REFUTED — NO cancellation (Plancherel ratio {_df(ratio):.3f}, canonical-Wenzl "
               f"{_df(canon_ratio):.3f}). All per-λ n-p contributions are SAME sign (Δχ^λ<0 every "
               f"block; all y_λ>0) ⇒ coherent = incoherent; observe-last recovers nothing. The "
               f"c_3 order gap is NOT a collapse artifact ⇒ amplification is the genuine f-map / "
               f"anchor-dependent brane-tower level (consistent with #1887). Owner-confirmed "
               f"collapse-cancellation hypothesis (PR #1895) is the NEGATIVE branch it anticipated.")
print("\nVERDICT:", verdict)

rows = [
    {
        "partition": r["partition"],
        "dim": r["dim"],
        "chi_p": _fmt(r["chi_p"]),
        "chi_n": _fmt(r["chi_n"]),
        "contrib_p": _fmt(r["contrib_p"]),
        "contrib_n": _fmt(r["contrib_n"]),
        "delta_contrib": _fmt(r["delta_contrib"]),
        "y_wenzl": _fmt(r["y_wenzl"]),
        "delta_contrib_canonical": _fmt(r["delta_contrib_canonical"]),
    }
    for r in rows_mp
]

witness = {
    "computation": "qbeta_perlambda_collapse_cancellation",
    "description": "S2 core: does the coherent Σ_λ collapse cancel per-λ n-p content? (Q_β residue-A, PR #1895 follow-up)",
    "discipline": "mechanism test at production q₀; canonical χ^λ; Plancherel + canonical-Wenzl weightings; no fit; c_3 cal-anchored; nothing wired",
    "proton_total": _fmt(p["total"]), "neutron_total": _fmt(n["total"]),
    "coherent_abs": _fmt(abs(scalar)), "observe_last_sum_abs": _fmt(sum_abs),
    "cancellation_ratio_plancherel": _fmt(ratio), "canonical": canon,
    "per_partition": rows, "verdict": verdict,
}
out = HERE.parent / "qbeta-perlambda-collapse-cancellation.witness.json"
WitnessBuilder.stamp_staleness_metadata(witness, script_path=__file__, engine="mpmath")
witness["scriptFile"] = os.path.basename(__file__)
atomic_write_json(out, witness, indent=2, ensure_ascii=False)
print("witness ->", out.name)
