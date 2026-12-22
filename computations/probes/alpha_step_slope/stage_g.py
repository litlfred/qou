#!/usr/bin/env python3
"""Stage G (PREREGISTRATION.md addendum 6): the core rearrangement of each K4 insertion as γγ vertex
moves (one nearest-neighbour hop = one vertex V = σᵢσᵢ₊₁⁻¹, holonomy q²). Exact integers; no energy
per vertex. Reuses stage_k.py's definitions (executed up to its scoring loop).
Outputs: stage-g-exact.json (P_A(q,t) coefficients), stage-g.json (summary)."""
import itertools
import json
import statistics as st
from collections import defaultdict
from pathlib import Path

HERE = Path(__file__).resolve().parent
ksrc = (HERE / "stage_k.py").read_text(encoding="utf-8")
cut = ksrc.index("ns = runpy.run_path(")
K = {"__name__": "stage_g_k", "__file__": str(HERE / "stage_k.py")}
exec(compile(ksrc[:cut], str(HERE / "stage_k.py"), "exec"), K)
FCC, NN, add, classes, energy, mp = K["FCC"], K["NN"], K["add"], K["classes"], K["energy"], K["mp"]
q0 = K["q0"]
kstep = json.loads((HERE / "stage-k.json").read_text())["steps"]


def hops(a, b):
    d = [abs(a[i] - b[i]) for i in range(3)]
    return max(max(d), sum(d) // 2)


def r_of(minus, plus):
    minus, plus = list(minus), list(plus)
    if not minus:
        return 0
    return min(sum(hops(m, p) for m, p in zip(minus, perm)) for perm in itertools.permutations(plus))


exact, rows = {}, []
SAMPLE_A = {150, 180, 208, 240}
per_place = {}
for a_s in sorted(kstep, key=int):
    a = int(a_s)
    C = set(FCC[: a - 4])
    CA = set(FCC[:a])
    empt = {add(v, d) for v in C for d in NN} - C
    cands = set()
    for e in empt:
        nb = [add(e, d) for d in NN]
        for i, j, k in itertools.combinations(range(12), 3):
            x, y, z = nb[i], nb[j], nb[k]
            if all(sum((p[t] - s[t]) ** 2 for t in range(3)) == 2 for p, s in ((x, y), (x, z), (y, z))):
                T = frozenset((e, x, y, z))
                if not (T & C):
                    cands.add(T)
    P = defaultdict(int)
    best_eps, best_r = None, None
    fix = mp.mpf(kstep[a_s]["fix"])
    pts = []
    for T in cands:
        kc = sum(1 for t in T for d in NN if add(t, d) in C)
        R = set(T) | {add(t, d) for t in T for d in NN}
        dn = classes(C | set(T), R)
        dn.subtract(classes(C, R))
        eps = energy(dn)
        new = C | set(T)
        r = r_of(new - CA, CA - new)
        P[(kc, r)] += 1
        if best_eps is None or eps > best_eps:
            best_eps, best_r = eps, r
        if a in SAMPLE_A:
            pts.append((r, float(fix - eps)))
    zq = mp.fsum(c * q0 ** k for (k, _r), c in P.items())
    hol = mp.fsum(c * q0 ** k * q0 ** (2 * r) for (k, r), c in P.items()) / zq
    rmean_q = mp.fsum(c * q0 ** k * r for (k, r), c in P.items()) / zq
    exact[a] = {f"{k},{r}": c for (k, r), c in P.items()}
    rows.append(dict(A=a, R_gs=best_r, deficit_gs=float(fix - best_eps), R_mean_q=float(rmean_q), hol_mean_q=float(hol)))
    if pts:
        per_place[a] = pts
    print(a, "R_gs", best_r, "deficit", round(float(fix - best_eps), 2), "R_mean_q", round(float(rmean_q), 2), flush=True)


def spearman(x, y):
    def rk(v):
        o = sorted(range(len(v)), key=lambda i: v[i])
        r = [0.0] * len(v)
        for k, i in enumerate(o):
            r[i] = float(k)
        return r
    rx, ry = rk(x), rk(y)
    mx, my = st.mean(rx), st.mean(ry)
    num = sum((p - mx) * (s - my) for p, s in zip(rx, ry))
    den = (sum((p - mx) ** 2 for p in rx) * sum((s - my) ** 2 for s in ry)) ** 0.5
    return num / den if den else 0.0


out = {"rows": rows,
       "R_gs_histogram": {str(v): sum(1 for r in rows if r["R_gs"] == v) for v in sorted({r["R_gs"] for r in rows})},
       "spearman_Rgs_vs_deficit_across_A": spearman([r["R_gs"] for r in rows], [r["deficit_gs"] for r in rows]),
       "spearman_R_vs_deficit_per_placement": {a: spearman([p[0] for p in v], [p[1] for p in v]) for a, v in per_place.items()},
       "R_mean_q_mean": st.mean(r["R_mean_q"] for r in rows)}
(HERE / "stage-g-exact.json").write_text(json.dumps(exact))
(HERE / "stage-g.json").write_text(json.dumps(out, indent=1))
print(json.dumps({k: v for k, v in out.items() if k != "rows"}, indent=1))
