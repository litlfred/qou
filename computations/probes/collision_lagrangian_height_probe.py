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

Arithmetic.  The mixture LP is solved in mpmath at 60 digits by
pyhecke.lp_dual_solver.solve_gram_cover_lp (two-phase simplex, no float solver),
with the row sum x = 1 written as sum x >= 1 and -sum x >= -1; then
g* = y[sum >= 1] - y[-sum >= -1] and mu* is the rest of y.  The pair is checked
again here from its definition: g(mu*) = min_s c(s) - mu*.chi(s), and the primal
mixture is feasible with the same value.  The range of each multiplier over the
optimal dual face comes from the same solver, applied to the dual restricted to
that face.  If a check fails the probe stops.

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
LP_DPS = 60
SUPP_TOL = mp.mpf("1e-30")    # a primal weight or multiplier above this is in the support
CERT_TOL = mp.mpf("1e-30")    # primal = dual, and feasibility, to this
FACE_SLACK = mp.mpf("1e-35")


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


def _solve(c, G, b):
    from pyhecke.lp_dual_solver import solve_gram_cover_lp  # noqa: PLC0415
    return solve_gram_cover_lp(c, G, b, dps=LP_DPS)


def dual_value(mu, states, chi, cost):
    """g(mu) = min_s c(s) - mu.chi(s) in mpmath: (mu, g) is dual-feasible by construction."""
    return min(cost[s] - mp.fsum(m * x for m, x in zip(mu, chi[s])) for s in states)


@mp.workdps(LP_DPS)
def face_range(i, chi, cost, states, g):
    """Range of mu_i over the optimal dual face {mu >= 0 : mu.chi(s) <= c(s) - g for all s}.

    By LP duality, max mu_i = min sum_s x_s (c(s) - g) s.t. sum_s x_s chi_k(s) >= delta_ki,
    x >= 0, and max(-mu_i) is the same LP with -delta_ki: two gram-cover LPs with one row per
    constraint, not one row per state.  An infeasible primal means mu_i is unbounded."""
    nc = len(chi[states[0]])
    # c(s) - g is negative on cheap unconfined states.  FACE_SLACK keeps the face non-empty
    # when g carries rounding in its last digits.
    slack = [cost[s] - g + FACE_SLACK for s in states]
    G = [[chi[s][k] for s in states] for k in range(nc)]

    def value(sgn):
        return mp.mpf(_solve(slack, G, [mp.mpf(sgn if k == i else 0) for k in range(nc)])["primal_obj"])

    try:
        hi = value(1)
    except ValueError as exc:
        if "infeasible" not in str(exc):
            raise
        hi = mp.inf
    return -value(-1), hi


@mp.workdps(LP_DPS)
def certified_dual(states, chi, cost):
    """Exact dual optimum: a dual-feasible (mu, g) and a primal-feasible mixture whose values
    agree to CERT_TOL, evaluated at LP_DPS digits.  Also the range of each multiplier over the optimal face."""
    nc, n = len(chi[states[0]]), len(states)
    G = [[chi[s][i] for s in states] for i in range(nc)]
    G += [[mp.mpf(1)] * n, [mp.mpf(-1)] * n]
    b = [mp.mpf(0)] * nc + [mp.mpf(1), mp.mpf(-1)]
    sol = _solve([mp.mpf(cost[s]) for s in states], G, b)
    y = [mp.mpf(v) for v in sol["y_star"]]
    xw = [mp.mpf(v) for v in sol["x_star"]]
    mu, g_row = y[:nc], y[nc] - y[nc + 1]
    g = dual_value(mu, states, chi, cost)
    act = [s for s, v in zip(states, xw) if v > SUPP_TOL]
    x = [v for v in xw if v > SUPP_TOL]
    worst_primal = min(mp.fsum(x[j] * chi[s][i] for j, s in enumerate(act)) for i in range(nc))
    pv = mp.fsum(x[j] * cost[s] for j, s in enumerate(act))
    assert abs(g - g_row) < CERT_TOL and abs(pv - g) < CERT_TOL, (g, g_row, pv)
    assert worst_primal > -CERT_TOL and abs(mp.fsum(x) - 1) < CERT_TOL
    supp = [i for i in range(nc) if mu[i] > SUPP_TOL]
    with Pool(min(4, len(supp))) as pool:
        face = dict(zip(supp, pool.starmap(face_range, [(i, chi, cost, states, g) for i in supp])))
    duals = {"lp_form": "gram-cover", "backend": sol["backend"],
             "input_precision": sol["input_precision"],
             "y_star": [mp.nstr(v, 30) for v in mu], "y0_star": mp.nstr(g_row, 30),
             "active_set": supp, "primal_obj": mp.nstr(pv, 30), "dual_obj": mp.nstr(g, 30),
             "duality_gap": mp.nstr(abs(pv - g), 5)}
    return mu, g, supp, act, x, {"primal_value": pv, "bound_gap": pv - g,
                                 "worst_primal_constraint": worst_primal, "face": face,
                                 "lp_duals": duals}


def analyse(label, states_lp, states, chi, cost, nbrs, names):
    viol = {s: mp.fsum(max(mp.mpf(0), -x) for x in chi[s]) for s in states}
    viol = {s: (mp.mpf(0) if v < TOL else v) for s, v in viol.items()}
    mu, g, supp, act, x, cert = certified_dual(states_lp, chi, cost)
    ilp = min(cost[s] for s in states_lp if viol[s] == 0)
    out = {"mu_star": {names[i]: mp.nstr(mu[i], 20) for i in supp},
           "certificate": {"primal_value": mp.nstr(cert["primal_value"], 20),
                           "bound_gap": mp.nstr(cert["bound_gap"], 5),
                           "worst_primal_constraint": mp.nstr(cert["worst_primal_constraint"], 5),
                           "multiplier_range_on_optimal_face": {names[i]: [mp.nstr(a, 20), mp.nstr(b, 20)]
                                                                for i, (a, b) in cert["face"].items()}},
           "lp_duals": cert["lp_duals"],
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
        "LP dual multipliers of the reading-3 constraints (solved exactly in mpmath), used as the penalty "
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
    for label, r in (("A1", res1), ("A3", res3)):
        wb.add_assertion(name=f"{label}_lp_primal_equals_dual", computed=r["certificate"]["bound_gap"],
                         expected="0", tolerance=mp.nstr(CERT_TOL, 3), unit="crossings",
                         source="the primal mixture is feasible and g(mu*) = min_s c(s) - mu*.chi(s) "
                                "is dual-feasible by construction, so equal values prove both optimal")
    print(f"witness -> {wb.save()}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
