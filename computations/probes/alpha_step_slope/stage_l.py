#!/usr/bin/env python3
"""Stage L (PREREGISTRATION.md addendum 7): relaxed clusters (certified local optima of the simplex
functional Y at p = 1/2 under single-site moves) at A = 144..268 step 4, the relaxed alpha step
S*(A) = Y(C*_A) - Y(C*_{A-4}), and the gamma-gamma vertex count between relaxed clusters.
Exact class-count energies (stage K). Diagnostic only. Output: stage-l.json."""
import itertools
import json
import runpy
import statistics as st
import sys
from multiprocessing import Pool
from pathlib import Path

HERE = Path(__file__).resolve().parent
A_LIST = list(range(144, 272, 4))
_K = {}


def _load():
    if not _K:
        ksrc = (HERE / "stage_k.py").read_text(encoding="utf-8")
        g = {"__name__": "stage_l_k", "__file__": str(HERE / "stage_k.py")}
        exec(compile(ksrc[: ksrc.index("ns = runpy.run_path(")], str(HERE / "stage_k.py"), "exec"), g)
        _K.update(g)
    return _K


def relax(a):
    K = _load()
    FCC, NN, add, classes, energy, mp = K["FCC"], K["NN"], K["add"], K["classes"], K["energy"], K["mp"]
    tol = mp.mpf(10) ** -20
    S = set(FCC[:a])
    y0 = energy(classes(S, S))

    def nbin(p, X):
        return sum(1 for d in NN if add(p, d) in X)

    def delta(S, s, v):
        R = {s, v} | {add(s, d) for d in NN} | {add(v, d) for d in NN}
        S2 = (S - {s}) | {v}
        c = classes(S2, R)
        c.subtract(classes(S, R))
        return energy(c), S2

    moves, full_scans = 0, 0
    while True:
        moved = False
        for filtered in (True, False):
            surf = sorted((s for s in S if nbin(s, S) < 12), key=lambda s: nbin(s, S))
            vac = {add(p, d) for p in S for d in NN} - S
            for s in surf:
                ds = nbin(s, S)
                Sm = S - {s}
                tv = sorted((v for v in vac if nbin(v, Sm) >= 1), key=lambda v: -nbin(v, Sm))
                for v in tv:
                    if filtered and nbin(v, Sm) < ds:
                        break
                    dy, S2 = delta(S, s, v)
                    if dy > tol:
                        S, moved = S2, True
                        moves += 1
                        break
                if moved:
                    break
            if not filtered:
                full_scans += 1
            if moved:
                break
        if not moved:
            break
    y1 = energy(classes(S, S))
    print(f"A={a} moves={moves} full_scans={full_scans} dY={float(y1 - y0):.3f}", flush=True)
    return a, sorted(S), str(y0), str(y1), moves, full_scans


def hops(a, b):
    d = [abs(a[i] - b[i]) for i in range(3)]
    return max(max(d), sum(d) // 2)


if __name__ == "__main__":
    with Pool(4) as pool:
        res = pool.map(relax, A_LIST, chunksize=1)
    K = _load()
    mp = K["mp"]
    clu = {a: (set(map(tuple, s)), mp.mpf(y0), mp.mpf(y1), mv, fs) for a, s, y0, y1, mv, fs in res}
    rows = []
    for a in A_LIST[1:]:
        Sa, y0a, y1a, mva, _ = clu[a]
        Sb, y0b, y1b, _, _ = clu[a - 4]
        s_star = y1a - y1b
        k_fix = y0a - y0b
        s_reg = 4 * K["H"]["a_vol"] - K["H"]["a_surf"] * (mp.mpf(a) ** (mp.mpf(2) / 3) - mp.mpf(a - 4) ** (mp.mpf(2) / 3))
        dminus = sorted(Sb - Sa)
        dplus = sorted(Sa - Sb, key=lambda p: min(hops(p, x) for x in Sb))
        dplus = dplus[: len(dplus) - 4] if len(dplus) >= 4 else []
        if len(dminus) != len(dplus):
            r_star, mode = None, "size-mismatch"
        elif len(dminus) <= 7:
            r_star = min((sum(hops(m, p) for m, p in zip(dminus, perm)) for perm in itertools.permutations(dplus)), default=0)
            mode = "exhaustive"
        else:
            left, r_star = list(dplus), 0
            for m in dminus:
                p = min(left, key=lambda x: hops(m, x))
                r_star += hops(m, p)
                left.remove(p)
            mode = "greedy"
        rows.append(dict(A=a, S_star=float(s_star), K_fix=float(k_fix), S_reg=float(s_reg), R_star=r_star, R_mode=mode,
                         displaced=len(dminus), relax_moves=mva, dY_relax=float(y1a - y0a)))
        print(rows[-1], flush=True)

    ns = runpy.run_path(str(HERE / "stage_d_t2.py"))
    erows, light, bands = ns["rows"], ns["light"], ns["bands"]
    step = {r["A"]: r for r in rows}

    def nearest(a):
        b = a - a % 4
        return step.get(b)

    out = {"rows": rows}
    for lab, base in (("a_reg", "S_reg"), ("b_fix", "K_fix")):
        qn = []
        for r in erows:
            s = nearest(r["a"])
            if s is None or (r["z"], r["n"]) in light or (r["z"] - 2, r["n"] - 2) in light:
                qn.append(r["qp"])
            else:
                qn.append(r["qp"] + s[base] - s["S_star"])
        e = [abs(q - r["qe"]) / r["qe"] * 100 for q, r in zip(qn, erows)]
        sel = [x for x, r in zip(e, erows) if nearest(r["a"]) is not None]
        out[f"L-{lab}"] = {"median_pct": st.median(e), "median_pct_in_range": st.median(sel), "n_in_range": len(sel),
                           **{b: st.median([x for x, r in zip(e, erows) if f(r["a"])]) for b, f in bands.items()}}
    base_sel = [abs(r["qp"] - r["qe"]) / r["qe"] * 100 for r in erows if nearest(r["a"]) is not None]
    out["arm4_median_pct_in_range"] = st.median(base_sel)
    for k in ("S_star", "K_fix", "S_reg"):
        out[f"{k}_mean"] = st.mean(r[k] for r in rows)
        out[f"{k}_sd"] = st.stdev(r[k] for r in rows)
    out["S_star_minus_reg_mean"] = st.mean(r["S_star"] - r["S_reg"] for r in rows)
    out["S_star_minus_fix_mean"] = st.mean(r["S_star"] - r["K_fix"] for r in rows)
    (HERE / "stage-l.json").write_text(json.dumps(out, indent=1))
    print(json.dumps({k: v for k, v in out.items() if k != "rows"}, indent=1))
