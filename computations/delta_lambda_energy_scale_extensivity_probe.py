#!/usr/bin/env python3
"""Δ_λ(K) attack — energy-scale vs missing-extensivity decomposition, with the
active set tracked through the nucleon-by-nucleon knot construction.

EXPLORATORY (no production rewire). Owner directive 2026-06-10: "attack the
Δ_λ(K) gate / energy-scale — keep track of active sets through knot operations
as nucleons constructed."

## The decomposition

The canonical binding (`binding_canonical.py`, Jones–Markov trace) is

    B_pred(K) = Q_β · Δtr(K),   Δtr(K) = tr_M(W_free) − tr_M(W_atom)

and the per-isotope residual gate is Δ_λ(K) = B_AME(K) / B_pred(K). This probe
splits Δ_λ into two structurally distinct factors:

    Δ_λ(K) = (E_0 / Q_β) · r(K),      r(K) ≡ Δ_λ(K) · Q_β / E_0

where E_0 = m_e / (q_0 (q_0 − 1)) ≈ 4.186 MeV is the canonical energy scale and
Q_β(n) ≈ 0.782 MeV is the free-neutron β-decay Q-value used as the (wrong)
multiplier in binding_canonical.

### Finding 1 — the deuteron gap IS the energy scale
E_0/Q_β = 5.351 and Δ_λ(D) = 4.78, so r(D) ≈ 0.89 ≈ 1. The 1-bond nucleus is
reproduced (to ~11 %) by the energy-scale swap alone: B_pred should use E_0,
not Q_β. This is NOT a fit — E_0 is the canonical scale already in the
framework (e_0_full_mev); Q_β was a mis-identification (see binding_canonical
docstring + the in-file naming note).

### Finding 2 — the residual r(K) is MISSING EXTENSIVITY
Δtr(K) **saturates** toward 1 as A grows (tr_free → 1 trivial-rep limit,
tr_atom → small) — it is an *intensive* quantity, bounded, so B_pred = Q_β·Δtr
∈ [0.47, 0.71] cannot grow with A. Physical binding B_AME is *extensive*
(∝ number of nucleon–nucleon bonds). Hence the residual r(K) tracks the bond
count C(A,2) = A(A−1)/2 (D:0.89~1, T:2.52~3, ³He:2.19~3, ⁴He:7.41~6) — a rough
~O(1)·bonds near-match, NOT a clean law (³He≠T at equal A shows p/n
composition matters; ⁴He is over-bound — alpha magic). The structural verdict
is robust even though the scalar law is not: **a single global trace
difference is intensive; binding is extensive, so the formula is missing a
per-bond sum.** This is exactly the direction of the operator combiner (#2080)
and the per-nucleus volume route (#2078).

## Active set through the knot construction

As each nucleon adds 3 strands + one bridge crossing (the nested-bridge braid
β = β_0·σ_3·β_1·σ_6·…), the few-row active set [n],[n−1,1],[n−2,2],[n−3,3]
carries 90 % of tr_M at every A (from the LOSSLESS matrix-M caches — the cap
that skipped high-dim λ is now dropped, #2089 commit 054efed7). The probe
reports the active set per A and the trace scale, making visible that the
trace DIFFERENCE does not accumulate one bond's worth per added nucleon — the
active-set contribution to Δtr saturates, which is Finding 2 at the partition
level.

> Convention caveat: the matrix-M caches are the SIGN-ONLY (chi_q_via_gp)
> crossing convention; binding_canonical is the AVERAGED-crossing trace. The
> few-row DOMINANCE structure is shared (both are Markov traces at q_0 ≈ 1.11,
> where small irreps dominate), so the active-set picture is illustrative of
> the saturation; the binding numbers themselves come from binding_canonical
> (convention-correct).

Output: delta-lambda-energy-scale-extensivity.witness.json
"""
from __future__ import annotations
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401

import json
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE / "substrate"))

import mpmath as mp  # noqa: E402
from _precision import fmt, set_compute_dps  # noqa: E402
from witness_base import WitnessBuilder, record_upstream  # noqa: E402

DPS = 85

# Upstream hash records captured before the WitnessBuilder exists;
# attached at construction. Owned by this module — see
# `record_upstream` in qou_substrate.witness for why it is not global.
_UPSTREAM_RECORDS: list = []

# Lossless matrix-M caches (sign-only convention) for the active-set view.
CHI_CACHE = {
    (1, 1): "chi-deuteron-h6-at-q0-50dps-matrix-m.witness.json",
    (1, 2): "chi-tritium-h9-at-q0-50dps-matrix-m.witness.json",
    (2, 1): "chi-helium-3-h9-at-q0-50dps-matrix-m.witness.json",
}


def _energy_scales() -> tuple[mp.mpf, mp.mpf, mp.mpf]:
    """(m_e, Q_β, E_0) in MeV, E_0 = m_e/(q_0(q_0−1)), evaluated at 85 dps."""
    set_compute_dps(DPS)
    from codata_constants import M_E_MEV as me_raw
    from experimental_constants import Q_NEUTRON_MEV as qb_raw
    from q_parameter import q_at

    me = mp.mpf(str(me_raw))
    qb = mp.mpf(str(qb_raw))
    q0 = q_at(DPS)
    return me, qb, me / (q0 * (q0 - mp.mpf(1)))


def active_set(Z: int, N: int):
    """Top partitions (≥90% of tr_M) + few-row fraction, from the LOSSLESS
    matrix-M cache. Returns None if the cache is absent or still truncated."""
    f = CHI_CACHE.get((Z, N))
    if not f or not (HERE / f).exists():
        return None
    w = json.loads((HERE / f).read_text())
    bp = w.get("by_partition") or w.get("data", {}).get("by_partition")
    if any(e.get("chi_lambda") == "skipped-max-dim" for e in bp):
        return {"status": "TRUNCATED_CACHE — rerun lossless producer"}
    valid = [
        (
            str(e["partition"]),
            abs(mp.mpf(str(e["contribution"]))),
            int(e.get("dim", 0)),
            len(e["partition"]),
        )
        for e in bp
    ]
    tot = mp.fsum(c for _, c, _, _ in valid)
    valid.sort(key=lambda x: x[1], reverse=True)
    cum = mp.mpf(0)
    top = []
    threshold = mp.mpf("0.9") * tot
    for p, c, d, r in valid:
        cum += c
        top.append({
            "partition": p,
            "dim": d,
            "rows": r,
            "frac": fmt(c / tot),
        })
        if cum >= threshold:
            break
    fewrow = mp.fsum(c for _, c, _, r in valid if r <= 4) / tot
    return {
        "n_partitions_total": len(bp),
        "n_in_active_90pct": len(top),
        "tr_M_signonly": fmt(tot),
        "fewrow_frac_rows_le_4": fmt(fewrow),
        "active_partitions": top,
    }


def main() -> int:
    t0 = time.time()
    set_compute_dps(DPS)
    me, Qb, E0 = _energy_scales()
    scale = E0 / Qb

    bc = record_upstream(HERE / "binding-canonical.witness.json", _UPSTREAM_RECORDS)
    res = [r for r in bc["data"]["results"] if r.get("status") == "solved"]

    rows = []
    dtr_vals: list[mp.mpf] = []
    bame_vals: list[mp.mpf] = []
    dl_vals: list[mp.mpf] = []
    rk_vals: list[mp.mpf] = []
    for r in res:
        Z, N, A = int(r["Z"]), int(r["N"]), int(r["A"])
        ta = mp.mpf(str(r["tr_M_atom"]).strip("()").split("+")[0])
        tf = mp.mpf(str(r["tr_M_free"]).strip("()").split("+")[0])
        dtr = tf - ta
        B_ame = mp.mpf(str(r["B_AME_MeV"]))
        B_pred = mp.mpf(str(r["B_MeV"]))
        dl = B_ame / B_pred
        rK = dl * Qb / E0            # residual after the energy-scale swap
        bonds = A * (A - 1) // 2     # nucleon–nucleon bond count C(A,2)
        bonds_mp = mp.mpf(bonds)
        dtr_vals.append(dtr)
        bame_vals.append(B_ame)
        dl_vals.append(dl)
        rk_vals.append(rK)
        rows.append({
            "atom": r["atom"], "Z": Z, "N": N, "A": A,
            "B_AME_MeV": fmt(B_ame),
            "B_pred_Qbeta_MeV": fmt(B_pred),
            "B_pred_E0_MeV": fmt(E0 * dtr),
            "Delta_tr": fmt(dtr),
            "Delta_lambda": fmt(dl),
            "r_residual": fmt(rK),
            "bonds_C_A_2": bonds,
            "r_over_bonds": fmt(rK / bonds_mp),
            "B_AME_per_bond": fmt(B_ame / bonds_mp),
            "Delta_tr_per_bond": fmt(dtr / bonds_mp),
            "active_set": active_set(Z, N),
        })

    # Saturation + extensivity fits (log-scale growth vs A) in 85-dps mpmath.
    As = [mp.mpf(r["A"]) for r in rows]

    def _loglin(xs: list[mp.mpf], ys: list[mp.mpf]) -> mp.mpf:
        ly = [mp.log(v) for v in ys]
        n_mp = mp.mpf(len(xs))
        sx = mp.fsum(xs)
        sy = mp.fsum(ly)
        sxx = mp.fsum(a * a for a in xs)
        sxy = mp.fsum(a * b for a, b in zip(xs, ly))
        return (n_mp * sxy - sx * sy) / (n_mp * sxx - sx * sx)

    growth_dtr = _loglin(As, dtr_vals)      # ≈ 0 if Δtr saturates (intensive)
    growth_bame = _loglin(As, bame_vals)    # > 0 (extensive)

    w = WitnessBuilder("delta-lambda-energy-scale-extensivity",
                       engine="mpmath", start_time=t0)
    w.add_upstream_records(_UPSTREAM_RECORDS)
    w.set_description(
        "Δ_λ(K) attack: splits the canonical binding residual into "
        "Δ_λ = (E_0/Q_β)·r(K). Finding 1 — the DEUTERON gap is the energy "
        "scale (E_0/Q_β=5.35 ≈ Δ_λ(D)=4.78 → r(D)≈0.89≈1; use E_0 not Q_β). "
        "Finding 2 — the residual r(K) is MISSING EXTENSIVITY: Δtr saturates "
        "(intensive, →1) while B_AME is extensive (∝ bonds C(A,2)); r(K) "
        "tracks the bond count (rough O(1)·bonds, not a clean law). Active "
        "set (few-row, 90% of tr_M) tracked across the nucleon-by-nucleon "
        "knot construction from the LOSSLESS matrix-M caches (#2089 cap fix). "
        "EXPLORATORY — no production rewire; points at the per-bond operator "
        "combiner (#2080) / per-nucleus volume (#2078) as the extensive fix."
    )
    w.add_parameter("m_e_MeV", fmt(me))
    w.add_parameter("Q_beta_n_MeV", fmt(Qb))
    w.add_parameter("E_0_MeV", fmt(E0))
    w.add_parameter("E0_over_Qbeta", fmt(scale))
    w.add_data("rows", rows)
    w.add_data("findings", {
        "F1_energy_scale": {
            "E0_over_Qbeta": fmt(scale),
            "Delta_lambda_D": fmt(dl_vals[0]),
            "r_D": fmt(rk_vals[0]),
            "verdict": "deuteron (1 bond) ≈ pure energy-scale: use E_0 not Q_β "
                       "(r_D≈0.89≈1, 11% residual).",
        },
        "F2_extensivity": {
            "log_growth_per_A_Delta_tr": fmt(growth_dtr),
            "log_growth_per_A_B_AME": fmt(growth_bame),
            "verdict": "Δtr saturates (log-growth≈%.2f/A, intensive→1) while "
                       "B_AME is extensive (log-growth≈%.2f/A). r(K) tracks "
                       "bonds C(A,2). The single global trace difference is "
                       "intensive; binding is extensive → missing per-bond "
                       "sum." % (float(growth_dtr), float(growth_bame)),
        },
        "next": "Extensive fix = per-bond/per-interface binding (sum over "
                "nucleon pairs), not a global Δtr. Aligns with #2080 operator "
                "combiner + #2078 per-nucleus volume. NOT a Δ_λ scalar law "
                "(³He≠T at A=3; ⁴He over-bound) — structural, not fitted.",
    })
    w.add_assertion(
        name="deuteron_residual_is_order_one_after_energy_scale",
        computed=fmt(rk_vals[0]),
        expected=fmt(mp.mpf(1)),
        tolerance=fmt(mp.mpf("0.2")),
        source="r(D) = Δ_λ(D)·Q_β/E_0 ≈ 1 ⇒ the 1-bond deuteron gap is the "
               "energy-scale mismatch (Q_β vs E_0), not the structural Δ_λ.",
    )
    w.add_assertion(
        name="Delta_tr_is_intensive_saturating",
        computed=fmt(abs(growth_dtr)),
        expected=fmt(mp.mpf(0)),
        tolerance=fmt(mp.mpf("0.30")),
        source="log-growth of Δtr per nucleon ≈ 0 (saturates →1) while B_AME "
               "grows — the single trace difference cannot be extensive.",
    )
    out = w.save()

    # Console
    print("=" * 92)
    print(" Δ_λ(K) = (E_0/Q_β)·r(K)   energy-scale + extensivity decomposition")
    print(f"  m_e={float(me):.4f}  Q_β={float(Qb):.4f}  E_0={float(E0):.4f} MeV   E_0/Q_β={float(scale):.3f}")
    print("=" * 92)
    print(f" {'atom':>6}{'A':>3}{'B_AME':>8}{'Bpred_Qb':>9}{'Bpred_E0':>9}"
          f"{'Δtr':>8}{'Δ_λ':>8}{'r=Δλ·Qb/E0':>11}{'bonds':>6}{'r/bonds':>8}{'active':>8}")
    print(" " + "-" * 90)
    for r in rows:
        a = r["active_set"]
        act = (f"{a['n_in_active_90pct']}/{a['n_partitions_total']}"
               if a and "n_in_active_90pct" in a else "—")
        print(f" {r['atom']:>6}{r['A']:>3}{float(mp.mpf(r['B_AME_MeV'])):>8.2f}"
              f"{float(mp.mpf(r['B_pred_Qbeta_MeV'])):>9.3f}{float(mp.mpf(r['B_pred_E0_MeV'])):>9.3f}"
              f"{float(mp.mpf(r['Delta_tr'])):>8.3f}{float(mp.mpf(r['Delta_lambda'])):>8.2f}"
              f"{float(mp.mpf(r['r_residual'])):>11.2f}{r['bonds_C_A_2']:>6}"
              f"{float(mp.mpf(r['r_over_bonds'])):>8.2f}{act:>8}")
    print(" " + "-" * 90)
    print(f" F1 energy scale: r(D)={float(rk_vals[0]):.2f}≈1 → deuteron gap "
          f"is Q_β-vs-E_0 (use E_0).")
    print(f" F2 extensivity : Δtr log-growth {float(growth_dtr):+.3f}/A (saturates) vs "
          f"B_AME {float(growth_bame):+.3f}/A (extensive) → r(K)~bonds C(A,2).")
    for r in rows:
        a = r["active_set"]
        if a and "active_partitions" in a:
            tops = ", ".join(f"{p['partition']}({float(mp.mpf(p['frac'])):.2f})"
                             for p in a["active_partitions"][:4])
            print(f"   {r['atom']:>6} A={r['A']} active≥90%: {tops}  "
                  f"fewrow={float(mp.mpf(a['fewrow_frac_rows_le_4'])):.3f}")
    print(f"\n Witness: {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
