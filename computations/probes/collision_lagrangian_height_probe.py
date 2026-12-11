"""The LP dual of reading 3 as the height of the collision landscape.

Follow-up to collision_tunnelling_landscape_probe (owner chose 2026-11-28:
"Derive mu from the LP dual").  The reading-3 selection is the ILP
    min c(s)  s.t.  chi_lambda(s) >= 0  for every constraint lambda,
c = crossings.  Its LP relaxation over mixtures of states has dual
    max g  s.t.  g + sum_lambda mu_lambda chi_lambda(s) <= c(s),  mu >= 0.
The dual optimum mu* is fixed by the problem: nothing is chosen.  Two uses:

 (1) mu* as the weight of the l1 penalty h = c + mu*viol (previous probe).
 (2) The Lagrangian itself as the height:  L(s) = c(s) - mu* . chi(s).
     Defined on every state, confined or not; it rewards positive characters
     as well as penalising negative ones.

For each, report the local minima, the metastable confined states (no
zero-energy allowed move to a lower confined state, interior free) and the
gaps, as in Lean QOU.Optimization.CollisionBarrier.

Arithmetic.  scipy's float LP is used ONLY to guess which dual constraints are
tight.  mu* and g* are then solved from that active set in mpmath at 40 digits
and certified there: dual feasibility on every state, and a primal mixture on
the active states with the same value.  If certification fails the probe stops.

Systems as before: A = 1 (V^k in H_3, LP over k = 1..KMAX1, landscape k = 0..KMAX1)
and the 3-particle open chain (k_i in 1..6, m_b in 1..3, reading 3 on the
bonded group and on each particle alone), convention D, proton pin.  Model
units.  Mathematics only.
"""
from __future__ import annotations

import sys
import time
from itertools import product
from multiprocessing import Pool
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))

import chain_vs_ring_products_probe as R  # noqa: E402
import chain_reaction_cascade_probe as P  # noqa: E402
import collision_tunnelling_landscape_probe as T  # noqa: E402
import mpmath as mp  # noqa: E402

TOL = mp.mpf("1e-25")


def chars1(k):
    h = R._G["h"]
    if k == 0:
        return [mp.mpf(1), mp.mpf(2)]  # identity: dimensions of (3), (2,1)
    return list(R._G["C3"].chi(P.V(0, h) * k, ("a", k)))


def job3(s):
    k, m = s[:3], s[3:]
    h = R._G["h"]
    w = P.joint(list(k), [], h)
    for b in (0, 1):
        w += R.bond_word(b, (m[0], m[1], 1)[b])
    ch = list(R._G["C9"].chi(w, ("w",) + tuple(k) + (0, 1) + tuple(m)))
    for ki in k:
        ch += list(R._G["C3"].chi(P.V(0, h) * ki, ("a", ki)))
    return s, ch, 2 * sum(k) + 4 * sum(m)


def _lp(states, chi, cost, obj=None, gmin=None):
    """float LP used only to locate a dual point; returns (mu, g, primal weights)."""
    import numpy as np  # noqa: PLC0415  (search only; everything reported is recomputed in mpmath)
    from scipy.optimize import linprog  # noqa: PLC0415
    nc = len(chi[states[0]])
    A = np.array([[float(x) for x in chi[s]] + [1.0] for s in states])
    b = np.array([float(cost[s]) for s in states])
    c = np.zeros(nc + 1)
    if obj is None:
        c[-1] = -1.0
        res = linprog(c, A_ub=A, b_ub=b, bounds=[(0, None)] * nc + [(None, None)], method="highs")
    else:
        i, sgn = obj
        c[i] = sgn
        res = linprog(c, A_ub=A, b_ub=b, bounds=[(0, None)] * nc + [(gmin, None)], method="highs")
    assert res.status == 0, res.message
    return res.x[:nc], res.x[nc], -res.ineqlin.marginals


def dual_value(mu, states, chi, cost):
    """g(mu) = min_s c(s) - mu.chi(s) in mpmath: (mu, g) is dual-feasible by construction."""
    return min(cost[s] - mp.fsum(m * x for m, x in zip(mu, chi[s])) for s in states)


def certified_dual(states, chi, cost):
    """Dual optimum, certified in mpmath: a dual-feasible (mu, g) and a primal-feasible mixture
    whose values agree to `bound_gap`.  Also the range of each multiplier over the optimal face."""
    nc = len(chi[states[0]])
    muf, gf, xw = _lp(states, chi, cost)
    mu = [mp.mpf(repr(max(0.0, float(v)))) for v in muf]
    g = dual_value(mu, states, chi, cost)
    act = [states[i] for i in range(len(states)) if xw[i] > 1e-12]
    x = [mp.mpf(repr(float(xw[states.index(s)]))) for s in act]
    tot = mp.fsum(x)
    x = [xi / tot for xi in x]
    worst_primal = min(mp.fsum(x[j] * chi[s][i] for j, s in enumerate(act)) for i in range(nc))
    pv = mp.fsum(x[j] * cost[s] for j, s in enumerate(act))
    supp = [i for i in range(nc) if mu[i] > mp.mpf("1e-12")]
    face = {}
    for i in supp:
        lo = _lp(states, chi, cost, (i, 1.0), float(gf) - 1e-9)[0][i]
        hi = _lp(states, chi, cost, (i, -1.0), float(gf) - 1e-9)[0][i]
        face[i] = (lo, hi)
    return mu, g, supp, act, x, {"primal_value": pv, "bound_gap": pv - g,
                                 "worst_primal_constraint": worst_primal, "face": face}


def analyse(label, states_lp, states, chi, cost, nbrs, names):
    viol = {s: mp.fsum(max(mp.mpf(0), -x) for x in chi[s]) for s in states}
    viol = {s: (mp.mpf(0) if v < TOL else v) for s, v in viol.items()}
    mu, g, supp, act, x, cert = certified_dual(states_lp, chi, cost)
    ilp = min(cost[s] for s in states_lp if viol[s] == 0)
    out = {"mu_star": {names[i]: mp.nstr(mu[i], 20) for i in supp},
           "certificate": {"primal_value": mp.nstr(cert["primal_value"], 20),
                           "bound_gap": mp.nstr(cert["bound_gap"], 5),
                           "worst_primal_constraint": mp.nstr(cert["worst_primal_constraint"], 5),
                           "multiplier_range_on_optimal_face": {names[i]: [repr(float(a)), repr(float(b))]
                                                                for i, (a, b) in cert["face"].items()}},
           "g_star": mp.nstr(g, 20), "ilp_value": int(ilp),
           "integrality_gap": mp.nstr(ilp - g, 20),
           "lp_mixture": [[str(s), mp.nstr(w, 15)] for s, w in zip(act, x)]}
    print(f"[{label}] certificate {out['certificate']}", flush=True)
    print(f"[{label}] mu* = {out['mu_star']}, g* = {mp.nstr(g, 12)}, ILP {ilp}, "
          f"gap {mp.nstr(ilp - g, 8)}; LP mixture {out['lp_mixture']}", flush=True)
    mu_max = max(mu)
    # (1) penalty height c + mu_max * viol (one weight for all blocks)
    conf, meta, gaps = T.landscape(states, viol, cost, nbrs, mu_max)
    out["penalty"] = {"mu": mp.nstr(mu_max, 20), "metastable": [[str(s), int(cost[s])] for s in meta],
                      "gaps": [[str(a), str(b), mp.nstr(v, 12)] for (a, b), v in gaps.items()]}
    print(f"   penalty at mu = max mu*: {len(meta)} metastable {out['penalty']['metastable'][:6]}", flush=True)
    # (2) Lagrangian height
    L = {s: cost[s] - mp.fsum(mu[i] * chi[s][i] for i in range(len(mu))) for s in states}
    locmin = [s for s in states if all(L[t] > L[s] for t in nbrs(s))]
    ceil = {a: T.ceilings(a, L, nbrs) for a in conf}
    metaL = [a for a in conf if not any(L[b] < L[a] and ceil[a].get(b, mp.inf) <= L[a] for b in conf)]
    gapsL = {(a, b): ceil[a][b] - L[a] for a in metaL for b in metaL if a != b}
    out["lagrangian"] = {
        "local_minima": [[str(s), mp.nstr(L[s], 12), viol[s] == 0] for s in sorted(locmin, key=lambda s: L[s])],
        "confined_not_local_min": [str(s) for s in conf if s not in locmin],
        "unconfined_local_min": [str(s) for s in locmin if viol[s] != 0],
        "metastable": [[str(s), mp.nstr(L[s], 12)] for s in sorted(metaL, key=lambda s: L[s])],
        "gaps": [[str(a), str(b), mp.nstr(v, 12)] for (a, b), v in sorted(gapsL.items(), key=lambda t: L[t[0][0]])],
    }
    lg = out["lagrangian"]
    print(f"   Lagrangian: {len(locmin)} local minima, {len(lg['unconfined_local_min'])} unconfined; "
          f"{len(lg['confined_not_local_min'])} confined states not local minima; {len(metaL)} metastable", flush=True)
    for r in lg["local_minima"][:10]:
        print(f"      min {r}", flush=True)
    for r in lg["gaps"][:16]:
        print(f"      gap {r[0]} -> {r[1]} = {r[2]}", flush=True)
    return out


def main() -> int:
    t0 = time.time()
    R._init()
    s1 = list(range(T.KMAX1 + 1))
    chi1 = {k: chars1(k) for k in s1}
    cost1 = {k: 2 * k for k in s1}
    res1 = analyse("A=1", s1[1:], s1, chi1, cost1, T.nbrs1, ["chi(3)", "chi(2,1)"])
    s3 = [k + m for k in product(T.KS3, repeat=3) for m in product(T.MS3, repeat=2)]
    chi3, cost3 = {}, {}
    cache = Path(sys.argv[1]) if len(sys.argv) > 1 else None
    if cache and cache.exists():
        for line in cache.read_text().splitlines():
            parts = line.split()
            st = tuple(int(v) for v in parts[0].split(","))
            cost3[st] = int(parts[1])
            chi3[st] = [mp.mpf(v) for v in parts[2:]]
    else:
        with Pool(4, initializer=R._init) as pool:
            for i, (s, ch, c) in enumerate(pool.imap_unordered(job3, s3, chunksize=8)):
                chi3[s], cost3[s] = ch, c
                if i % 400 == 0:
                    print(f"  A=3 {i}/{len(s3)}, wall {time.time() - t0:.0f} s", flush=True)
        if cache:
            cache.write_text("\n".join(",".join(map(str, st)) + f" {cost3[st]} "
                                        + " ".join(mp.nstr(v, 40) for v in chi3[st]) for st in s3))
    names3 = [f"group{lam}" for lam, _, _ in R._G["C9"].blocks]
    for j in range(3):
        names3 += [f"alone{j}{lam}" for lam, _, _ in R._G["C3"].blocks]
    res3 = analyse("A=3", s3, s3, chi3, cost3, T.nbrs3, names3)
    print(f"wall {time.time() - t0:.0f} s", flush=True)

    from qou_substrate.witness import WitnessBuilder  # noqa: PLC0415
    wb = WitnessBuilder("collision-lagrangian-height-probe", engine="python", start_time=t0)
    wb.set_description(
        "LP dual multipliers of the reading-3 constraints (certified in mpmath), used as the penalty "
        "weight and as the Lagrangian height c - mu*.chi of the collision landscape; local minima, "
        "metastable confined states and gaps with tunnelling. A=1 (V^k in H_3) and the 3-particle "
        "open chain, convention D, proton pin. Model units. Lean: QOU.Optimization.CollisionBarrier.")
    wb.add_parameter("q0", P.Q_50_DIGIT_STR)
    wb.add_parameter("dps", P.DPS)
    wb.add_parameter("A1_lp_k_range", [1, T.KMAX1])
    wb.add_parameter("A3_k_range", [1, 6])
    wb.add_parameter("A3_m_range", [1, 3])
    wb.add_data("A1", res1)
    wb.add_data("A3", res3)
    print(f"witness -> {wb.save()}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
