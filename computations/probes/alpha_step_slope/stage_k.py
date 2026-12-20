#!/usr/bin/env python3
"""Stage K (PREREGISTRATION.md addendum 5): the α step as an exact q-weighted K4 insertion.

For each parent A, C = first A-4 FCC sites of the producer's filling order; every K4 placement T
glued to C changes the simplex-class counts n_k(T) (integers). The q-weighted step is
sum_k N_k(A;q) u_k / Z_A(q) with N_k, Z_A in Z[q] computed exactly; evaluation at q0 comes last.
Diagnostic only. Outputs: stage-k-exact.json (exact polynomials), stage-k.json (scores)."""
import json
import runpy
import statistics as st
import sys
from collections import Counter, defaultdict
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
NUC = COMP / "nuclear"
PROD = NUC / "lipkin_nogami_shared_core_qbeta_qalpha_probe.py"
src = PROD.read_text(encoding="utf-8")
anchor = "    a_surf_tfcg = -(nk_sh * suy_t - su_sh * sy_t) / det_sh\n"
assert src.count(anchor) == 1
src = src.replace(anchor, anchor + "    _H.update(a_vol=a_vol_tfcg, a_surf=a_surf_tfcg, b_pair=b_pair, b_like=b_like, w_face=w_face,"
                  " w_tet=w_tet, w_hinge=w_hinge, w_oct=w_oct, z=z_markov, q0=q0, fcc=fcc_pts,"
                  " bcomp=build_tfcg_oct_complex, rc=rcache_tfcg, shares=tfcg_shares)\n    raise _Stop()\n", 1)
src = src.replace('if __name__ == "__main__":\n    raise SystemExit(main())', "")
sys.path[:0] = [str(NUC), str(COMP)]


class _Stop(Exception):
    pass


g = {"__name__": "alpha_step_slope_k", "__file__": str(PROD), "_H": {}, "_Stop": _Stop}
exec(compile(src, str(PROD), "exec"), g)
try:
    g["main"]()
except _Stop:
    pass
H = g["_H"]
mp = g["mp"]
FCC = [tuple(p) for p in H["fcc"]]
NN = [(a, b, 0) for a in (1, -1) for b in (1, -1)] + [(a, 0, b) for a in (1, -1) for b in (1, -1)] + \
     [(0, a, b) for a in (1, -1) for b in (1, -1)]
AX = [(1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1)]
add = lambda p, d: (p[0] + d[0], p[1] + d[1], p[2] + d[2])  # noqa: E731


def nbrs(p, S):
    return [add(p, d) for d in NN if add(p, d) in S]


def classes(S, R):
    """Integer counts of simplex classes over simplices of S with at least one vertex in R."""
    deg = {}

    def dg(v):
        if v not in deg:
            deg[v] = len(nbrs(v, S))
        return deg[v]

    eff = lambda v: max(3, dg(v))  # noqa: E731
    Rin = [v for v in R if v in S]
    edges, tris, tets = set(), set(), set()
    for v in Rin:
        for w in nbrs(v, S):
            edges.add(frozenset((v, w)))
    for e in list(edges):
        u, v = tuple(e)
        common = set(nbrs(u, S)) & set(nbrs(v, S))
        for w in common:
            tris.add(frozenset((u, v, w)))
            for x in common:
                if x != w and x in set(nbrs(w, S)):
                    tets.add(frozenset((u, v, w, x)))
    cnt = Counter()

    def full_oct(c):
        return all(add(c, d) in S for d in AX)

    def edge_tets(u, v):
        common = set(nbrs(u, S)) & set(nbrs(v, S))
        return [(w, x) for w in common for x in common if w < x and x in set(nbrs(w, S))]

    for e in edges:
        u, v = sorted(e)
        if dg(u) <= 3 and dg(v) <= 3:
            cnt[("E", -1)] += 1
        else:
            d = (v[0] - u[0], v[1] - u[1], v[2] - u[2])
            no = 0
            for ax in range(3):
                if d[ax] == 0:
                    continue
                c = list(u)
                c[ax] += d[ax]
                if full_oct(tuple(c)):
                    no += 1
            cnt[("E", len(edge_tets(u, v)) + no)] += 1
    for t in tris:
        cnt[("F",) + tuple(sorted(eff(v) for v in t))] += 1
    for t in tets:
        cnt[("T",) + tuple(sorted(eff(v) for v in t))] += 1
    # hinges: pairs of tetrahedra on an edge; count those with any vertex in R
    hedges = set()
    for v in Rin:
        for w in nbrs(v, S):
            hedges.add(frozenset((v, w)))
        for w in nbrs(v, S):  # edges not touching R whose hinge has an R vertex: neighbours of v
            for x in nbrs(w, S):
                hedges.add(frozenset((w, x)))
    Rset = set(R)
    for e in hedges:
        u, v = sorted(e)
        tl = edge_tets(u, v)
        if len(tl) < 2:
            continue
        for i in range(len(tl)):
            for j in range(i + 1, len(tl)):
                verts = {u, v, *tl[i], *tl[j]}
                if verts & Rset:
                    cnt[("H",) + tuple(sorted((eff(u), eff(v))))] += 1
    cents = set()
    for v in Rin:
        for d in AX:
            cents.add(add(v, d))
    for c in cents:
        if full_oct(c):
            cnt[("O",) + tuple(sorted(eff(add(c, d)) for d in AX))] += 1
    return cnt


q0 = mp.mpf(H["q0"])
b_like, b_pair = H["b_like"], H["b_pair"]
e_unit = b_like + (b_pair - b_like) / 2


def unit(kappa):
    kind = kappa[0]
    if kind == "E":
        return e_unit * (1 if kappa[1] == -1 else H["shares"][kappa[1]])
    prod = 1
    for x in kappa[1:]:
        prod *= x
    k = len(kappa) - 1
    cap = mp.mpf(3) / mp.mpf(prod) ** (mp.mpf(1) / k)
    return {"F": mp.mpf(3) / 4 * H["w_face"], "T": mp.mpf(3) / 8 * H["w_tet"],
            "H": mp.mpf(10) / 64 * H["w_hinge"], "O": H["w_oct"]}[kind] * cap


def energy(cnt):
    return mp.fsum(n * unit(k) for k, n in cnt.items())


# self-check: Y_half from class counts equals the producer's complex summed at p = 1/2
def y_half_producer(a):
    comp = H["bcomp"](a, H["fcc"], H["rc"])
    one = mp.mpf(1)
    tot = mp.mpf(0)
    for e in comp["edges"]:
        sh = one if (comp["deg"][e[0]] <= 3 and comp["deg"][e[1]] <= 3) else H["shares"][comp["edge_nt"][e] + comp["edge_no"][e]]
        tot += sh * e_unit
    tot += mp.mpf(3) / 4 * H["w_face"] * mp.fsum(c[3] for c in comp["tri_caps"])
    tot += mp.mpf(3) / 8 * H["w_tet"] * mp.fsum(c[4] for c in comp["tet_caps"])
    tot += mp.mpf(10) / 64 * H["w_hinge"] * mp.fsum(c[6] for c in comp["hinge_caps"])
    tot += H["w_oct"] * comp["oct_caps_sum"]
    return tot


check = {}
for a in (40, 68):
    S = set(FCC[:a])
    check[a] = float(abs(energy(classes(S, S)) - y_half_producer(a)))
print("self-check |Y_counts - Y_producer|:", check, flush=True)

ns = runpy.run_path(str(HERE / "stage_d_t2.py"))
rows, light, bands = ns["rows"], ns["light"], ns["bands"]
A_need = sorted({r["a"] for r in rows if (r["z"], r["n"]) not in light and (r["z"] - 2, r["n"] - 2) not in light})
exact, step = {}, {}
for a in A_need:
    C = set(FCC[: a - 4])
    empt = {add(v, d) for v in C for d in NN} - C
    cands = set()
    for e in empt:
        nb = [add(e, d) for d in NN]
        for i in range(12):
            for j in range(i + 1, 12):
                for k in range(j + 1, 12):
                    x, y, z = nb[i], nb[j], nb[k]
                    if all(sum((p[t] - s[t]) ** 2 for t in range(3)) == 2 for p, s in ((x, y), (x, z), (y, z))):
                        T = frozenset((e, x, y, z))
                        if not (T & C):
                            cands.add(T)
    Npoly = defaultdict(lambda: defaultdict(int))
    Z = defaultdict(int)
    gs = None
    for T in cands:
        kc = sum(1 for t in T for d in NN if add(t, d) in C)
        R = set(T) | {add(t, d) for t in T for d in NN}
        dn = classes(C | set(T), R)
        dn.subtract(classes(C, R))
        Z[kc] += 1
        for kap, n in dn.items():
            if n:
                Npoly[kap][kc] += n
        eps = energy(dn)
        gs = eps if gs is None or eps > gs else gs
    full_new = classes(set(FCC[:a]), set(FCC[:a]))
    full_old = classes(C, C)
    fix = energy(full_new) - energy(full_old)

    def avg(q):
        zq = mp.fsum(c * q ** k for k, c in Z.items())
        return mp.fsum(unit(kap) * mp.fsum(c * q ** k for k, c in pol.items()) for kap, pol in Npoly.items()) / zq

    s_reg = 4 * H["a_vol"] - H["a_surf"] * (mp.mpf(a) ** (mp.mpf(2) / 3) - mp.mpf(a - 4) ** (mp.mpf(2) / 3))
    step[a] = {"gs": gs, "q": avg(q0), "one": avg(mp.mpf(1)), "fix": fix, "reg": s_reg, "n_place": len(cands)}
    exact[a] = {"Z": dict(Z), "N": {"|".join(map(str, k)): dict(v) for k, v in Npoly.items()}}
    print(a, len(cands), " ".join(f"{k}={float(v):.2f}" for k, v in step[a].items() if k != "n_place"), flush=True)

(HERE / "stage-k-exact.json").write_text(json.dumps(exact))
med = st.median
win = {"N126": (lambda r: 127 <= r["n"] <= 130 and 80 <= r["z"] <= 92, lambda r: 121 <= r["n"] <= 126 and 80 <= r["z"] <= 92),
       "Z82": (lambda r: 83 <= r["z"] <= 86 and 100 <= r["n"] <= 140, lambda r: 77 <= r["z"] <= 82 and 100 <= r["n"] <= 140)}
out = {"self_check": check, "q0": float(q0)}
for row in ("gs", "q", "one", "fix"):
    qn = [r["qp"] + float(step[r["a"]]["reg"] - step[r["a"]][row]) if r["a"] in step and (r["z"], r["n"]) not in light
          and (r["z"] - 2, r["n"] - 2) not in light else r["qp"] for r in rows]
    e = [abs(q - r["qe"]) / r["qe"] * 100 for q, r in zip(qn, rows)]
    diffs = [float(step[a][row] - step[a]["reg"]) for a in step]
    res = {"median_pct": med(e), **{b: med([x for x, r in zip(e, rows) if f(r["a"])]) for b, f in bands.items()},
           "step_minus_reg_mean": st.mean(diffs), "step_minus_reg_sd": st.stdev(diffs)}
    for jn, (fa, fb) in win.items():
        res[jn] = {"model_jump": med([q for q, r in zip(qn, rows) if fa(r)]) - med([q for q, r in zip(qn, rows) if fb(r)])}
    out[f"K-{row}"] = res
out["steps"] = {a: {k: float(v) for k, v in s.items()} for a, s in step.items()}
(HERE / "stage-k.json").write_text(json.dumps(out, indent=1))
print(json.dumps({k: v for k, v in out.items() if k != "steps"}, indent=1))
