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


def weak_link_test(q0, Lam_MeV, hbar_MeV_s, tau_n_s):
    """Round 2, pre-registered 2026-12-03 13:30Z before running.

    In circuit terms: the nine-strand network is a capacitor that equilibrates fast,
    and decay is a leak through one high-resistance edge, the weak link. The leak
    rate is taken from the corpus, not fitted: Gamma = 1/tau_n_bare from
    weak-kms-passivity-couplings-and-tau-n-probe (derived v_weak, g_A^(0), V_ud,
    f0; conditional on NeutronLifetimeWeakBridgeClass).

    Two placements of the leak are pre-registered:
      A: the leak is open from every internal configuration (Fermi theory's
         |M|^2 already sums the internal structure);
      B: the leak is open only at the threshold level u = 0 (the owner's
         'decays once threshold is crossed').
    We report the exact mean absorption time from the stationary start.
    """
    w = json.loads((ROOT / "computations/probes/weak-kms-passivity-couplings-and-tau-n-probe.witness.json").read_text())
    tau_bare = mp.mpf(w["data"]["neutron_lifetime_and_electroweak_bridge"]["tau_n_bare_s"])
    rate0 = Lam_MeV / hbar_MeV_s                       # internal hop rate scale, 1/s
    Gam = 1 / tau_bare
    n = N
    up = [mp.mpf(n - u) / n * rate0 for u in range(n + 1)]
    dn = [mp.mpf(u) / n * q0**-2 * rate0 for u in range(n + 1)]
    pi = [mp.binomial(n, u) * q0**(2 * u) for u in range(n + 1)]
    Z = mp.fsum(pi)
    pi = [x / Z for x in pi]
    res = {"Gamma_per_s": mp.nstr(Gam, 15), "tau_n_bare_s_corpus": mp.nstr(tau_bare, 15),
           "pi_u0_stationary": mp.nstr(pi[0], 15)}
    for label, kill in (("A_leak_everywhere", [Gam] * (n + 1)),
                        ("B_leak_at_threshold_u0", [Gam] + [mp.mpf(0)] * n)):
        M = mp.zeros(n + 1, n + 1)
        for u in range(n + 1):
            out = kill[u]
            if u < n:
                M[u, u + 1] -= up[u]; out += up[u]
            if u > 0:
                M[u, u - 1] -= dn[u]; out += dn[u]
            M[u, u] += out
        T = mp.lu_solve(M, mp.matrix([1] * (n + 1)))
        tbar = mp.fsum(pi[u] * T[u] for u in range(n + 1))
        res[label] = {"mean_absorption_s": mp.nstr(tbar, 15),
                      "ratio_to_tau_n_bare": mp.nstr(tbar / tau_bare, 15),
                      "rel_err_vs_PDG_pct": mp.nstr(100 * (tbar / tau_n_s - 1), 8)}
    res["verdict"] = (
        "The long wait comes from the weak link, not from the network: with the corpus leak rate "
        "the shortfall closes. A (leak from every configuration) reproduces tau_n_bare to "
        "1 + O(Gamma*hbar/Lambda). B (leak only at the threshold level) multiplies it by 1/pi(u=0), "
        "so a threshold-state reading over-counts unless the coupling state carries stationary weight ~1. "
        "Which internal configurations couple to the leptons is the open question: it must reproduce "
        "the (1 + 3 g_A^2) structure, not be chosen."
    )
    return res


def main() -> int:
    with mp.workdps(max(70, mp.mp.dps)):
        return _main()


def _main() -> int:
    sys.path.insert(0, str(ROOT / "tools/qou-substrate/python"))
    from qou_substrate.constants import q_at  # proton pin (default)
    from qou_substrate import codata

    q0 = mp.mpf(str(q_at()))
    import pathlib as _cc_pl, sys as _cc_sys  # noqa: E402  codata_constants lives in computations/substrate (bean qou-q5pf)
    _cc_sys.path.insert(0, str(next(_p for _p in _cc_pl.Path(__file__).resolve().parents if (_p / "computations" / "substrate" / "codata_constants.py").is_file()) / "computations" / "substrate"))
    from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
    me = mp.mpf(str(codata.M_E_MEV)) if hasattr(codata, "M_E_MEV") else +_CODATA_M_E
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
    out["weak_link_test"] = weak_link_test(q0, Lam_MeV, hbar_MeV_s, tau_n_s)
    WITNESS.write_text(json.dumps(out, indent=2, default=str) + "\n")
    print(json.dumps({k: out[k] for k in ("Lambda_MeV", "comparison", "max_mean_first_passage", "verdict")}, indent=2, default=str))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
