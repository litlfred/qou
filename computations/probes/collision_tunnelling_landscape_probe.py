"""Collisions between confined states: local minima and gaps with tunnelling.

Owner (2026-11-28): only the inputs and outputs of a normal-form calculation need
be confined; the interior may be unconfined, as in tunnelling.  Confined states
are like local minima of an ILP/SDP.  Enumerate the local minima and the energy
gaps between them; a collision may or may not cover a gap.

Abstract layer: Lean QOU.Optimization.CollisionBarrier (ToricConicOpt/
CollisionBarrier.lean).  Its theorem `metastable_iff_global_min` says that with
the crossing count as the height and free passage through unconfined states,
the only metastable confined state is the global minimum.  So unconfined states
must cost height.  This probe uses the family
    h_mu(s) = crossings(s) + mu * viol(s),
viol = total negative character mass (reading 3, convention D, proton pin), mu >= 0
a FORMAL parameter (not fitted, not measured).  mu = inf is the old
lexicographic rule (unconfined states impassable).  For each mu it reports the
confined states that are metastable (no zero-energy allowed move to a strictly
lower confined state) and the gap matrix between them (least E with a path whose
interior stays at height <= h_mu(a) + E).

Systems (stated choices, as in chain_vs_ring_products_probe):
  A = 1: V^k in H_3, V = sigma_0 sigma_1^{-1}, k = 0..KMAX1, moves k -> k +- 1.
  A = 3: open chain on 9 strands, V^{k_i} on windows, bonds 0,1 with powers m_b,
         k_i in 1..6, m_b in 1..3, moves change one k_i or one m_b by +-1.
         Reading 3 on the bonded group AND on each particle alone.
Crossings = 2 sum k + 4 sum m.  Model units.  Mathematics only; mpmath only.
"""
from __future__ import annotations

import heapq
import sys
import time
from itertools import product
from multiprocessing import Pool
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))

import chain_vs_ring_products_probe as R  # noqa: E402
import chain_reaction_cascade_probe as P  # noqa: E402
import mpmath as mp  # noqa: E402

KMAX1 = 12
KS3 = range(1, 7)
MS3 = range(1, 4)
MUS = [mp.mpf(x) / 4 for x in range(0, 81)]  # 0, 1/4, ..., 20


def viol1(k):
    h = R._G["h"]
    if k == 0:
        return mp.mpf(0)
    return R.viol(R._G["C3"].chi(P.V(0, h) * k, ("a", k)))


def job3(state):
    k, m = state[:3], state[3:]
    _, (v, c) = R.energy_job((k, [0, 1], (m[0], m[1], 1)))
    return state, v, c


def nbrs1(s):
    return [t for t in (s - 1, s + 1) if 0 <= t <= KMAX1]


def nbrs3(s):
    out = []
    for i in range(5):
        lo, hi = (1, 6) if i < 3 else (1, 3)
        for d in (-1, 1):
            x = s[i] + d
            if lo <= x <= hi:
                t = list(s)
                t[i] = x
                out.append(tuple(t))
    return out


def ceilings(src, H, nbrs):
    """least achievable max height along a path from src (minimax Dijkstra)."""
    best = {src: H[src]}
    pq = [(H[src], src)]
    while pq:
        c, u = heapq.heappop(pq)
        if c > best[u]:
            continue
        for v in nbrs(u):
            nc = max(c, H[v])
            if v not in best or nc < best[v]:
                best[v] = nc
                heapq.heappush(pq, (nc, v))
    return best


def landscape(states, V, C, nbrs, mu):
    conf = [s for s in states if V[s] == 0]
    if mu is None:  # impassable unconfined states
        H = {s: (C[s] if V[s] == 0 else mp.inf) for s in states}
    else:
        H = {s: C[s] + mu * V[s] for s in states}
    ceil = {a: ceilings(a, H, nbrs) for a in conf}
    meta = []
    for a in conf:
        if not any(C[b] < C[a] and ceil[a].get(b, mp.inf) <= H[a] for b in conf):
            meta.append(a)
    gaps = {(a, b): ceil[a].get(b, mp.inf) - H[a] for a in meta for b in meta if a != b}
    return conf, meta, gaps


def summary(label, states, V, C, nbrs, show):
    out = {"confined": None, "by_mu": []}
    prev = None
    for mu in MUS + [None]:
        conf, meta, gaps = landscape(states, V, C, nbrs, mu)
        out["confined"] = [[list(s) if isinstance(s, tuple) else s, int(C[s])] for s in conf]
        key = tuple(meta)
        if key != prev or mu is None:
            row = {"mu": "inf" if mu is None else mp.nstr(mu, 6),
                   "metastable": [[list(s) if isinstance(s, tuple) else s, int(C[s])] for s in meta],
                   "gaps": [[str(a), str(b), "inf" if g == mp.inf else mp.nstr(g, 12)]
                            for (a, b), g in sorted(gaps.items(), key=lambda t: (C[t[0][0]], str(t[0])))
                            if show(a, b)]}
            out["by_mu"].append(row)
            print(f"[{label}] mu {row['mu']}: {len(meta)} metastable "
                  f"{[r for r in row['metastable']][:8]}", flush=True)
            for g in row["gaps"][:12]:
                print(f"      gap {g[0]} -> {g[1]} = {g[2]}", flush=True)
        prev = key
    return out


def main() -> int:
    t0 = time.time()
    R._init()
    # A = 1
    s1 = list(range(KMAX1 + 1))
    V1 = {k: viol1(k) for k in s1}
    C1 = {k: 2 * k for k in s1}
    print("A=1 viol:", [mp.nstr(V1[k], 8) for k in s1], flush=True)
    res1 = summary("A=1", s1, V1, C1, nbrs1, lambda a, b: abs(a - b) <= 3)
    res1["viol"] = [mp.nstr(V1[k], 20) for k in s1]
    # A = 3
    s3 = [k + m for k in product(KS3, repeat=3) for m in product(MS3, repeat=2)]
    with Pool(4, initializer=R._init) as pool:
        V3, C3 = {}, {}
        for i, (s, v, c) in enumerate(pool.imap_unordered(job3, s3, chunksize=8)):
            V3[s], C3[s] = v, c
            if i % 200 == 0:
                print(f"  A=3 {i}/{len(s3)}, wall {time.time() - t0:.0f} s", flush=True)
    res3 = summary("A=3", s3, V3, C3, nbrs3, lambda a, b: True)
    print(f"wall {time.time() - t0:.0f} s", flush=True)

    from qou_substrate.witness import WitnessBuilder  # noqa: PLC0415
    wb = WitnessBuilder("collision-tunnelling-landscape-probe", engine="python", start_time=t0)
    wb.set_description(
        "Metastable confined states and collision gaps with tunnelling through unconfined states, "
        "height crossings + mu*violation, mu a formal parameter (mu=inf: unconfined impassable). "
        "One gamma-gamma particle V^k in H_3, and the 3-particle open chain (per bonded group and "
        "alone, convention D, proton pin). Model units. Lean: QOU.Optimization.CollisionBarrier.")
    wb.add_parameter("q0", P.Q_50_DIGIT_STR)
    wb.add_parameter("dps", P.DPS)
    wb.add_parameter("mu_grid", "0..20 step 1/4, then inf")
    wb.add_parameter("A1_k_range", [0, KMAX1])
    wb.add_parameter("A3_k_range", [1, 6])
    wb.add_parameter("A3_m_range", [1, 3])
    wb.add_data("A1", res1)
    wb.add_data("A3", res3)
    print(f"witness -> {wb.save()}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
