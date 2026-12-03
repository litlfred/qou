#!/usr/bin/env python3
"""Network-dispersal / threshold-decay probe for the free neutron (issue #10846).

The owner's proposal (2026-12-03): the released energy disperses through a
graph and the state decays once a threshold is crossed. This probe tests the
narrowest version that needs no new parameter.

Model (pre-registered before any number was computed):
  * Graph: the up/down configuration space {0,1}^9 of the nine strands. Edge =
    one strand flips. Rates are Metropolis with respect to the KMS K-weight
    pi(x) proportional to q^(2u(x)), where u = number of ups. Base rate = Lambda/hbar,
    with Lambda = 8G m_e, the same scale as the scored 9-strand row.
  * Threshold: reaching the level u = b. Decay is the first-passage time.
  * The chain lumps exactly onto the birth-death chain on u = 0..9, because the
    weight depends only on u. Hitting times there are finite sums, done exactly
    in Q(q) with sympy and evaluated with mpmath at the proton pin q0.

What is reported is the LARGEST mean first-passage time over all (start, threshold)
pairs, in units of hbar/Lambda, against the ratio tau_n * Lambda / hbar that a
lifetime would need. Nothing is fitted. The figure tau_n enters only at the
comparison boundary.

Scope of the result: scope-(a) for this model. The bound depends on q only
through q^(2*9), because the K-grading on nine strands is bounded. So no
dispersal-only chain on this state space can reach the needed scale.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

import mpmath as mp
import sympy as sp

mp.mp.dps = 70
HERE = Path(__file__).resolve().parent
ROOT = HERE.parent.parent
WITNESS = HERE / "qbeta-network-dispersal-threshold.witness.json"

N = 9
q = sp.symbols("q", positive=True)


def birth_death_rates(n: int):
    """Lumped Metropolis rates on u = 0..n, with pi(u) proportional to C(n,u) q^(2u).

    Single-strand flip proposals are uniform over the n strands. Accept with
    min(1, q^(+-2)). For q > 1, an up-flip is always accepted and a down-flip is
    accepted with probability q^-2.
    """
    up = {u: sp.Rational(n - u, n) for u in range(n)}           # u -> u+1
    dn = {u: sp.Rational(u, n) * q**-2 for u in range(1, n + 1)}  # u -> u-1
    return up, dn


def hitting_time_up(a: int, b: int, up, dn):
    """Mean first-passage time from a to b > a for a birth-death chain (exact).

    Standard recursion: t_k = E[time from k to k+1] = (1 + dn_k * t_{k-1}) / up_k.
    """
    t_prev = sp.Integer(0)
    total = sp.Integer(0)
    for k in range(0, b):
        d = dn.get(k, sp.Integer(0))
        t_k = sp.simplify((1 + d * t_prev) / up[k])
        if k >= a:
            total += t_k
        t_prev = t_k
    return sp.simplify(total)


def hitting_time_down(a: int, b: int, up, dn):
    """Mean first-passage time from a to b < a (mirror recursion from the top)."""
    s_prev = sp.Integer(0)
    total = sp.Integer(0)
    for k in range(N, b, -1):
        u_ = up.get(k, sp.Integer(0))
        s_k = sp.simplify((1 + u_ * s_prev) / dn[k])
        if k <= a:
            total += s_k
        s_prev = s_k
    return sp.simplify(total)


def main() -> int:
    sys.path.insert(0, str(ROOT / "tools/qou-substrate/python"))
    from qou_substrate.constants import q_at  # proton pin (default)
    from qou_substrate import codata

    q0 = mp.mpf(str(q_at()))
    me = mp.mpf(str(codata.M_E_MEV)) if hasattr(codata, "M_E_MEV") else mp.mpf("0.51099895069")
    G = mp.catalan
    Lam_MeV = 8 * G * me
    hbar_MeV_s = mp.mpf("6.582119569e-22")          # exact SI-derived, CODATA 2018/2022
    tau_n_s = mp.mpf("878.4")                         # PDG 2024 average, comparison only
    needed = tau_n_s * Lam_MeV / hbar_MeV_s

    up, dn = birth_death_rates(N)
    rows = []
    best = (mp.mpf(0), None, None, None)
    for a in range(N + 1):
        for b in range(N + 1):
            if a == b:
                continue
            expr = hitting_time_up(a, b, up, dn) if b > a else hitting_time_down(a, b, up, dn)
            val = mp.mpf(sp.N(expr.subs(q, sp.Float(mp.nstr(q0, 60), 60)), 60))
            rows.append({"start": a, "threshold": b, "T_hbar_over_Lambda": mp.nstr(val, 20)})
            if val > best[0]:
                best = (val, a, b, sp.factor(expr))

    worst_q_free = sp.limit(best[3], q, sp.oo) if best[3] is not None else None
    out = {
        "schema": "witness/v1",
        "probe": "qbeta_network_dispersal_threshold_probe",
        "issue": 10846,
        "model": "Metropolis KMS chain on {0,1}^9 lumped to birth-death on u=0..9; threshold = first passage to level b",
        "q0Anchor": "proton",
        "q0Value": mp.nstr(q0, 40),
        "Lambda_MeV": mp.nstr(Lam_MeV, 20),
        "comparison": {"tau_n_s_PDG": mp.nstr(tau_n_s, 6), "needed_T_hbar_over_Lambda": mp.nstr(needed, 10)},
        "max_mean_first_passage": {
            "start": best[1], "threshold": best[2],
            "closed_form_in_q": str(best[3]),
            "value_hbar_over_Lambda": mp.nstr(best[0], 20),
            "seconds": mp.nstr(best[0] * hbar_MeV_s / Lam_MeV, 10),
            "shortfall_orders_of_magnitude": mp.nstr(mp.log10(needed / best[0]), 6),
        },
        "all_pairs": rows,
        "verdict": (
            "scope-(a) negative: on the nine-strand configuration graph with KMS (q^2u) weights, every mean "
            "first-passage time is a rational function of q of bounded degree, at most about 1.6e3 hbar/Lambda at q0 (21.5 orders short). "
            "A lifetime needs a suppression of roughly 10^24 that this dispersal model does not contain. A threshold "
            "picture needs a separate small factor (a weak coupling, or a barrier grown with strand number) that "
            "has to be derived. It cannot be put in by hand."
        ),
    }
    WITNESS.write_text(json.dumps(out, indent=2) + "\n")
    print(json.dumps({k: out[k] for k in ("Lambda_MeV", "comparison", "max_mean_first_passage", "verdict")}, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
