"""Tait graph of closure of the edge word: Potts sum == TL trace check, A=3,4. mpf only, scope (a), nothing wired."""
from qou_substrate.witness import q0_stamped  # noqa: E402
import os, sys, json
H = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(H, "..", "edge_share_triangle_count"))
from tl_core import *
from qou_substrate.constants import q_at
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
q = q_at(30); dl = q + 1 / q
def word_of(E):
    w = []
    for (i, k) in E:
        for j in range(k - 1, i, -1): w.append((j, 1))
        w.append((i, 1))
        for j in range(i + 1, k): w.append((j, -1))
    return w
def tait_sum(w, A):
    cnt = {g: sum(1 for j, _ in w if j == g) for g in range(A - 1)}
    seen = {g: 0 for g in range(A - 1)}
    vid = {}
    def vert(g, s):
        if (g, s) not in vid: vid[(g, s)] = len(vid)
        return vid[(g, s)]
    def cur(g):
        if g < 0: return None
        return seen[g] % cnt[g] if g <= A - 2 and cnt[g] > 0 else 0
    for g in range(0, A, 2):
        for s_ in range(max(1, cnt.get(g, 0))): vert(g, s_)
    edges = []
    for (j, sg) in w:
        if j % 2 == 0:
            a = seen[j] % cnt[j]; b = (seen[j] + 1) % cnt[j]
            edges.append((vert(j, a), vert(j, b), 0, sg))
        else:
            edges.append((vert(j - 1, cur(j - 1)), vert(j + 1, cur(j + 1)), 1, sg))
        seen[j] += 1
    V = len(vid); ne = len(edges); tot = mp.mpf(0)
    for m in range(1 << ne):
        p = list(range(V))
        def f(x):
            while p[x] != x: p[x] = p[p[x]]; x = p[x]
            return x
        k = V; S = 0; wt = mp.mpf(1)
        for b, (u, v, typ, sg) in enumerate(edges):
            inc = (m >> b) & 1          # edge present in Tait subgraph
            isid = inc if typ == 0 else 1 - inc
            wt *= (q ** sg) if isid else -1
            if inc:
                S += 1; a, c = f(u), f(v)
                if a != c: p[a] = c; k -= 1
        tot += wt * dl ** (2 * k + S - V - A)
    return tot, ne, V
if __name__ == "__main__":
    out = {}
    for A in (3, 4):
        comp = ev.complex_for_a(A)
        E = sorted({(min(u, v), max(u, v)) for u, v, _ in comp["edge_caps"]}, key=lambda e: (e[1], e[0]))
        w = word_of(E); t, ne, V = tait_sum(w, A); r = run(E, A)
        out[A] = {"crossings": len(w), "V": V, "tait_potts": mp.nstr(t, 15), "tl_run": mp.nstr(r, 15), "diff": mp.nstr(abs(t - r), 5), "contact_n_e": len(E)}
        print(A, out[A], flush=True)
    from qou_substrate.witness import WitnessBuilder as _WB
    _payload = q0_stamped({"result": out}, "proton")
    _WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
    json.dump(_payload, open(os.path.join(H, "tait.witness.json"), "w"), indent=1)
