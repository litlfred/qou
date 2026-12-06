#!/usr/bin/env python3
"""Per-vertex port load of the production cap (see PREREGISTRATION.md). mpf only."""
import sys
from qou_substrate.precision import set_compute_dps  # noqa: E402
sys.path.insert(0, "computations")
import mpmath as mp
import tetrahedral_3d_simplicial_binding as T

set_compute_dps(50)
pts = T.build_fcc_shell_ordering(220)
for A in (4, 8, 16, 28, 40, 56, 80, 140, 208):
    P = pts[:A]
    adj = [[] for _ in range(A)]
    for i in range(A):
        for j in range(i + 1, A):
            if sum((a - b) ** 2 for a, b in zip(P[i], P[j])) == 2:
                adj[i].append(j); adj[j].append(i)
    eff = [max(3, len(a)) for a in adj]
    cap = [mp.mpf(3) / e for e in eff]
    load = [sum(mp.sqrt(cap[v] * cap[u]) for u in adj[v]) for v in range(A)]
    S = sum(load) / 2
    interior = [v for v in range(A) if len(adj[v]) == 12 and all(len(adj[u]) == 12 for u in adj[v])]
    p1 = all(abs(load[v] - 3) < mp.mpf(10) ** -40 for v in interior)
    viol = sum(1 for l in load if l > 3 + mp.mpf(10) ** -40)
    print(f"A={A} E={sum(len(a) for a in adj)//2} S={mp.nstr(S,12)} S/(3A/2)={mp.nstr(S/(mp.mpf(3)*A/2),8)} "
          f"maxL={mp.nstr(max(load),8)} L>3: {viol}/{A} interior={len(interior)} P1={p1 if interior else 'n/a'}")

# EXPLORATORY (added after the first run, not preregistered): face port load, 2 ports per node per oriented face
# (BondPortNeutrality: single strands are neutral only in oriented cycles), weight c_f = (cap_i cap_j cap_k)^(1/3).
print("exploratory face load")
for A in (16, 80, 208):
    P = pts[:A]
    adj = [set() for _ in range(A)]
    for i in range(A):
        for j in range(i + 1, A):
            if sum((a - b) ** 2 for a, b in zip(P[i], P[j])) == 2:
                adj[i].add(j); adj[j].add(i)
    cap = [mp.mpf(3) / max(3, len(a)) for a in adj]
    fl = [mp.mpf(0)] * A
    nf = 0
    for i in range(A):
        for j in adj[i]:
            if j > i:
                for k in adj[i] & adj[j]:
                    if k > j:
                        w = (cap[i] * cap[j] * cap[k]) ** (mp.mpf(1) / 3)
                        nf += 1
                        for v in (i, j, k):
                            fl[v] += 2 * w
    print(f"A={A} faces={nf} max edge+face port load={mp.nstr(max(fl),6)} mean face load={mp.nstr(sum(fl)/A,6)} (budget 3)")
