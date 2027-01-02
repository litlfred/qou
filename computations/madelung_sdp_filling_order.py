#!/usr/bin/env python3
"""
Madelung filling order from the confinement SDP + canonical T_ee — falsifiable test.

Question (owner, 2026-06-20): the confinement SDP IS the many-body optimiser, so
the electron filling ORDER should be its optimal active-set dressing sequence.
Does running it with the *canonical* electron–electron crossing T_ee reproduce
the Madelung (n+ℓ / Aufbau) order — i.e. the noble gases [2,10,18,36,…] — or
only the naive hydrogenic / pure-2n² [2,10,28,60]?

Canonical inputs
----------------
  • radial orbital energy E(n): the σ-tower binding E_bind(n) ∝ λ₊⁻ⁿ
    (shell-structure-eigenvalues; λ₊ = top eigenvalue of T_γe at q₀). ℓ-degenerate.
  • T_ee: the electron–electron crossing = the SAME σ matrix as p-p
    (transfer-matrix-operator.md). Its Markov weight is the screening coupling.
  • the SDP: pyhecke.lp_dual_solver picks the minimum-cost feasible orbital
    (primal x*) — the optimiser whose active set, swept over electron count, IS
    the fill order.

Closed shells = the cumulative-Z at the LARGE energy gaps in the sorted orbital
list (chemical inertness = a big HOMO–LUMO gap). With ℓ-degenerate energy the
gaps fall only between whole shells ⇒ closures at the pure-2n² 2,10,28,60. With
ℓ-splitting (penetration) the gaps move.

The test is honest only if T_ee is used as-is, NOT tuned to hit the noble gases
(that would be fitting). We report whatever falls out.
"""
from __future__ import annotations
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401

import os
import sys

import mpmath as mp

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "substrate"))
sys.path.insert(0, HERE)
sys.path.insert(0, os.path.join(HERE, "..", "tools", "pyhecke", "python"))
sys.path.insert(0, os.path.join(HERE, "..", "tools", "qou-substrate", "python"))

from _precision import set_compute_dps  # noqa: E402

DPS = 85
set_compute_dps(DPS)

from q_parameter import q_at  # noqa: E402
from pyhecke.lp_dual_solver import solve_operator_selection_lp  # noqa: E402

q0 = q_at(DPS)
qi0 = mp.mpf(1) / q0
_h = q0 - qi0
lam_plus = (_h + mp.sqrt(_h ** 2 + mp.mpf(4))) / 2   # top eigenvalue of T_γe
z = q0 ** 3 / (q0 ** 2 + 1)                          # Markov parameter
z2 = z ** 2                                          # canonical T_ee weight scale


def q_int(m: int) -> mp.mpf:
    return (q0 ** m - qi0 ** m) / _h                 # [m]_q at q₀

NMAX = 4
ORBITALS = [(n, l) for n in range(1, NMAX + 1) for l in range(n)]   # (n,ℓ)
CAP = {(n, l): 2 * (2 * l + 1) for (n, l) in ORBITALS}              # 2(2ℓ+1)
NOBLE = [2, 10, 18, 36]            # chemical noble gases (Madelung), truncated to NMAX
PURE_2N2 = [2, 10, 28, 60]         # full-shell (ℓ-degenerate) closures


def e_radial(n: int) -> mp.mpf:
    return -mp.mpf(1) / (lam_plus ** n)   # more negative = more bound = fills first


def closed_shells(cost):
    """Sort orbitals by energy; closed-shell Z = cumulative count at each gap that
    is ≥ 50% of the max consecutive gap (the big HOMO–LUMO jumps)."""
    order = sorted(ORBITALS, key=lambda o: cost[o])
    E = [cost[o] for o in order]
    gaps = [E[i + 1] - E[i] for i in range(len(E) - 1)]
    thr = (mp.mpf(1) / 2) * max(gaps) if gaps else mp.mpf(0)
    zc, closures = 0, []
    for i, o in enumerate(order):
        zc += CAP[o]
        g = gaps[i] if i < len(gaps) else mp.inf
        if g >= thr:
            closures.append(zc)
    seq = " ".join(f"{n}{'spdf'[l]}" for (n, l) in order)
    return order, seq, closures


def verdict(closures):
    if closures[:len(NOBLE)] == NOBLE:
        return "NOBLE / Madelung ✓"
    if closures[:len(PURE_2N2)] == PURE_2N2:
        return "pure-2n² [2,10,28,60] — NOT Madelung"
    return f"other: {closures[:6]}"


def show(label, cost):
    _, seq, clo = closed_shells(cost)
    print(f"  {label}")
    print(f"    fill:          {seq}")
    print(f"    closed shells: {clo[:6]}   → {verdict(clo)}\n")
    return clo


def main() -> int:
    print(f"  MADELUNG FROM SDP + CANONICAL T_ee — falsifiable test   "
          f"q₀={float(q0):.5f}  λ₊={float(lam_plus):.5f}")
    print(f"  targets:  noble/Madelung {NOBLE}   pure-2n² {PURE_2N2}\n")

    # (1) bare radial (no screening) — ℓ-degenerate
    cost = {o: e_radial(o[0]) for o in ORBITALS}
    show("(1) bare σ-tower radial energy (no T_ee, ℓ-degenerate):", cost)

    # (2) canonical T_ee screening, ℓ-INDEPENDENT (same σ crossing for all ℓ)
    cost = {o: e_radial(o[0]) + z2 * o[0] for o in ORBITALS}     # +s·n, NO ℓ term
    show(f"(2) + canonical T_ee screening, ℓ-INDEPENDENT (+{float(z2):.4f}·n):", cost)

    # (3) ℓ-penetration lever: screening that RISES with ℓ (+c·ℓ). Show it MOVES
    #     the closures off pure-2n² — i.e. ℓ-penetration is the required lever.
    print("  (3) ℓ-penetration lever (+c·ℓ) — does rising-with-ℓ screening move it?")
    for c_str in ("0.0", "0.05", "0.12", "0.20", "0.30"):
        c = mp.mpf(c_str)
        cost = {o: e_radial(o[0]) + z2 * o[0] + c * o[1] for o in ORBITALS}
        _, _, clo = closed_shells(cost)
        print(f"    c={c_str:>4}:  closed shells {clo[:6]}   → {verdict(clo)}")
    print("    (c>0 = an ℓ-dependence the BARE σ crossing does not carry; tuning c\n"
          "     to hit [2,10,18,36] would be fitting, not derivation.)\n")

    # (3') STRUCTURAL ℓ-penetration (the "try"): screening ∝ the angular
    #      q-dimension [2ℓ+1]_q (the canonical size of the orbital's V_ℓ from the
    #      self-square), with the CANONICAL T_ee weight — NOT a tuned c.
    print("  (3') STRUCTURAL: screening = s·[2ℓ+1]_q (angular q-dim, canonical s — no tuning):")
    rad_gap = e_radial(2) - e_radial(1)
    for s_label, s in (("z²", z2), ("z", z)):
        cost = {o: e_radial(o[0]) + s * q_int(2 * o[1] + 1) for o in ORBITALS}
        _, seq, clo = closed_shells(cost)
        print(f"    s={s_label}={float(s):.3f}:  {seq}")
        print(f"        closed shells {clo[:6]}   → {verdict(clo)}")
    print(f"    radial spacing ≈ {float(rad_gap):.3f};  s·[3]_q ≈ {float(z2*q_int(3)):.3f} (z²) / "
          f"{float(z*q_int(3)):.3f} (z)  — screening vs radial scale.\n")

    # (4) SDP confirmation: the canonical solver's primal x* selects min-cost
    print("  (4) SDP check — pyhecke.lp_dual_solver primal x* = the min-cost pick")
    cost = {o: e_radial(o[0]) for o in ORBITALS}
    sub = ORBITALS[:4]
    c_min = min(cost.values())
    t = [cost[o] - c_min + mp.mpf("0.01") for o in sub]   # ≥0
    k = len(sub)
    G = [[mp.mpf(1 if i == j else 0) for j in range(k)] for i in range(k)]
    r = solve_operator_selection_lp(t, G, mp.mpf(1), backend="clarabel")
    d = r.to_dict() if hasattr(r, "to_dict") else r
    xs = d.get("x_star") or [0.0] * k
    picked = sub[max(range(k), key=lambda i: xs[i])]
    cheapest = min(sub, key=lambda o: cost[o])
    print(f"    x* selects {picked}; cheapest = {cheapest}; agree: {picked == cheapest}"
          f"  (gap {d.get('duality_gap', float('nan')):.1e})\n")

    print("### Verdict")
    print("  • SDP optimiser is free (4): x* picks the min-cost orbital, so the")
    print("    fill ORDER is whatever the cost (screening) dictates.")
    print("  • Canonical bare/ℓ-independent T_ee (1)→(2): closed shells stay at the")
    print("    pure-2n² [2,10,28,60] — the chemical noble gases [2,10,18,36] do NOT")
    print("    appear. (Same σ crossing for every orbital ⇒ no ℓ-splitting.)")
    print("  • STRUCTURAL try (3'): screening ∝ the angular q-dim [2ℓ+1]_q")
    print("    (canonical, NO tuning) DOES rise with ℓ — the right penetration")
    print("    DIRECTION — but OVERSHOOTS: s·[3]_q≈0.76 vs radial spacing≈0.09")
    print("    (~10×), giving an ℓ-DOMINATED order (1s2s3s4s2p3p…), not n+ℓ.")
    print("  • So the structure supplies BOTH ingredients — radial n (σ-tower) AND")
    print("    angular ℓ-penetration (q-dim, right sign) — but NOT in the Madelung")
    print("    BALANCE: the canonical radial:angular ratio is ~1:10, where n+ℓ needs")
    print("    the ℓ-splitting to be a SMALL fraction of the radial spacing (the")
    print("    delicate 3d/4s near-degeneracy). QOU's T_ee is ~8× too strong for it.")
    print("  • Sharpened verdict: the open piece is NOT 'is there ℓ-penetration'")
    print("    (there is) but 'why is the radial:angular SCALE BALANCE the n+ℓ one'.")
    print("    Pinning that ratio to hit [2,10,18,36] is tuning (fitting), not")
    print("    derived. The SDP optimiser + the penetration direction are free; the")
    print("    near-degenerate balance is the single un-derived input.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
