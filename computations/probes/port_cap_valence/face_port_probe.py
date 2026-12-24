#!/usr/bin/env python3
"""Face-port accounting (PREREGISTRATION_FACE_PORTS.md). mpf only."""
import sys
from qou_substrate.precision import set_compute_dps  # noqa: E402
sys.path.insert(0, "computations")
import mpmath as mp
import tetrahedral_3d_simplicial_binding as T

set_compute_dps(50)
pts = T.build_fcc_shell_ordering(220)
third = mp.mpf(1) / 3
for A in (16, 80, 208):
    P = pts[:A]
    adj = [set() for _ in range(A)]
    for i in range(A):
        for j in range(i + 1, A):
            if sum((a - b) ** 2 for a, b in zip(P[i], P[j])) == 2:
                adj[i].add(j); adj[j].add(i)
    cap = [mp.mpf(3) / max(3, len(a)) for a in adj]
    fl = [mp.mpf(0)] * A
    for i in range(A):
        for j in adj[i]:
            if j > i:
                for k in adj[i] & adj[j]:
                    if k > j:
                        w = (cap[i] * cap[j] * cap[k]) ** third
                        for v in (i, j, k):
                            fl[v] += 2 * w
    e_cap = [sum(mp.sqrt(cap[v] * cap[u]) for u in adj[v]) for v in range(A)]
    e_rb = [mp.mpf(len(adj[v])) / 2 for v in range(A)]
    inter = [v for v in range(A) if len(adj[v]) == 12 and all(len(adj[u]) == 12 for u in adj[v])]
    for name, e in (("cap", e_cap), ("R-b", e_rb)):
        tot = [e[v] + fl[v] for v in range(A)]
        s = f"A={A} {name}: mean total={mp.nstr(sum(tot)/A,6)} max={mp.nstr(max(tot),6)}"
        if inter:
            v = inter[0]
            s += f" interior: edge={mp.nstr(e[v],6)} face={mp.nstr(fl[v],6)} total={mp.nstr(tot[v],6)}"
        print(s)
