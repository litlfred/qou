#!/usr/bin/env python3
"""Stage W (PREREGISTRATION.md addendum 8): W1 exact integer class-count change of the alpha step on
the producer's radial clusters; W2 the same step with the complex's fixed proton sublattice (p_pref)
at 0/1 occupations. Diagnostic only. Output: stage-w.json."""
import json
import runpy
import statistics as st
from collections import Counter
from pathlib import Path

HERE = Path(__file__).resolve().parent
ksrc = (HERE / "stage_k.py").read_text(encoding="utf-8")
K = {"__name__": "stage_w_k", "__file__": str(HERE / "stage_k.py")}
exec(compile(ksrc[: ksrc.index("ns = runpy.run_path(")], str(HERE / "stage_k.py"), "exec"), K)
FCC, NN, AX, add, classes, energy, unit, mp, H = (K[k] for k in ("FCC", "NN", "AX", "add", "classes", "energy", "unit", "mp", "H"))


def is_p(v):
    return (v[0] % 2, v[1] % 2, v[2] % 2) in ((0, 0, 0), (1, 1, 0))


def pattern_counts(S):
    """Class counts with 0/1 occupation factors folded into the key (full cluster)."""
    nb = {v: [add(v, d) for d in NN if add(v, d) in S] for v in S}
    nbs = {v: set(x) for v, x in nb.items()}
    eff = {v: max(3, len(nb[v])) for v in S}
    cnt = Counter()
    full_oct = lambda c: all(add(c, d) in S for d in AX)  # noqa: E731
    edges = {frozenset((v, w)) for v in S for w in nb[v]}
    tets_on = {}
    for e in edges:
        u, v = sorted(e)
        com = nbs[u] & nbs[v]
        tl = [(w, x) for w in com for x in com if w < x and x in nbs[w]]
        tets_on[(u, v)] = tl
        if len(nb[u]) <= 3 and len(nb[v]) <= 3:
            sh = -1
        else:
            d = (v[0] - u[0], v[1] - u[1], v[2] - u[2])
            no = 0
            for ax in range(3):
                if d[ax]:
                    c = list(u)
                    c[ax] += d[ax]
                    no += full_oct(tuple(c))
            sh = len(tl) + no
        cnt[("E", sh, "pn" if is_p(u) != is_p(v) else "like")] += 1
        for w in com:
            if w > v:
                if len({is_p(u), is_p(v), is_p(w)}) == 2:
                    cnt[("F",) + tuple(sorted(eff[x] for x in (u, v, w)))] += 1
        for w, x in tl:
            if w > v:
                if sum(is_p(y) for y in (u, v, w, x)) == 2:
                    cnt[("T",) + tuple(sorted(eff[y] for y in (u, v, w, x)))] += 1
        for i in range(len(tl)):
            for j in range(i + 1, len(tl)):
                pu, pv = is_p(u), is_p(v)
                (a, b), (c, dd) = tl[i], tl[j]
                pa, pb, pc, pd = is_p(a), is_p(b), is_p(c), is_p(dd)
                f = ((not pu) * (not pv) * pa * pb * pc * pd
                     + (pu ^ pv) * (pa ^ pb) * (pc ^ pd)
                     + pu * pv * (not pa) * (not pb) * (not pc) * (not pd))
                if f:
                    cnt[("H",) + tuple(sorted((eff[u], eff[v])))] += int(f)
    cents = {add(v, d) for v in S for d in AX}
    for c in cents:
        if full_oct(c):
            cnt[("O",) + tuple(sorted(eff[add(c, d)] for d in AX))] += 1
    return cnt


b_like, b_pair = H["b_like"], H["b_pair"]
FAC = {"F": H["w_face"], "T": H["w_tet"], "H": H["w_hinge"], "O": H["w_oct"]}


def unit_pat(kappa):
    if kappa[0] == "E":
        base = b_pair if kappa[2] == "pn" else b_like
        return base * (1 if kappa[1] == -1 else H["shares"][kappa[1]])
    prod = 1
    for x in kappa[1:]:
        prod *= x
    k = len(kappa) - 1
    return FAC[kappa[0]] * mp.mpf(3) / mp.mpf(prod) ** (mp.mpf(1) / k)


A_LIST = list(range(144, 272, 4))
half_c, pat_c, Y_half, Y_pat, Zc = {}, {}, {}, {}, {}
for a in A_LIST:
    S = set(FCC[:a])
    half_c[a] = classes(S, S)
    pat_c[a] = pattern_counts(S)
    Y_half[a] = energy(half_c[a])
    Y_pat[a] = mp.fsum(n * unit_pat(k) for k, n in pat_c[a].items())
    Zc[a] = sum(is_p(v) for v in S)
    print(a, "Z", Zc[a], "Yhalf", float(Y_half[a]), "Ypat", float(Y_pat[a]), flush=True)

rows = []
for a in A_LIST[1:]:
    dn = Counter(half_c[a])
    dn.subtract(half_c[a - 4])
    dn = {"|".join(map(str, k)): v for k, v in dn.items() if v}
    s_reg = 4 * H["a_vol"] - H["a_surf"] * (mp.mpf(a) ** (mp.mpf(2) / 3) - mp.mpf(a - 4) ** (mp.mpf(2) / 3))
    added = FCC[a - 4: a]
    rows.append(dict(A=a, n_kappa=dn, S_half=float(Y_half[a] - Y_half[a - 4]), S_pat=float(Y_pat[a] - Y_pat[a - 4]),
                     S_reg=float(s_reg), dZ=Zc[a] - Zc[a - 4],
                     added_r2x4=[(2 * x - 1) ** 2 + (2 * y - 1) ** 2 + (2 * z - 1) ** 2 for x, y, z in added],
                     added_contacts=[sum(1 for d in NN if add(p, d) in set(FCC[:a - 4])) for p in added]))
    print(rows[-1]["A"], rows[-1]["S_half"], rows[-1]["S_pat"], rows[-1]["dZ"], rows[-1]["added_r2x4"], rows[-1]["added_contacts"], flush=True)

WIN = [range(156, 177, 4), range(232, 241, 4)]
win_out = []
for w in WIN:
    rs = [r for r in rows if r["A"] in w]
    same = all(r["n_kappa"] == rs[0]["n_kappa"] for r in rs)
    win_out.append({"A": [r["A"] for r in rs], "n_kappa_identical": same, "n_kappa_first": rs[0]["n_kappa"],
                    "S_half": [r["S_half"] for r in rs], "S_pat": [r["S_pat"] for r in rs], "S_reg": [r["S_reg"] for r in rs]})

ns = runpy.run_path(str(HERE / "stage_d_t2.py"))
erows, light = ns["rows"], ns["light"]
step = {r["A"]: r for r in rows}


def win_step(a, key):
    for w in WIN:
        if w.start <= a <= w.stop - 1:
            return st.mean(step[x][key] for x in w)
    return None


score = {}
sel = [r for r in erows if win_step(r["a"], "S_half") is not None and (r["z"], r["n"]) not in light
       and (r["z"] - 2, r["n"] - 2) not in light]
s_reg_of = lambda a: float(4 * H["a_vol"] - H["a_surf"] * (mp.mpf(a) ** (mp.mpf(2) / 3) - mp.mpf(a - 4) ** (mp.mpf(2) / 3)))  # noqa: E731
score["n"] = len(sel)
score["arm4"] = st.median(abs(r["qp"] - r["qe"]) / r["qe"] * 100 for r in sel)
for key in ("S_half", "S_pat"):
    score[key] = st.median(abs(r["qp"] + s_reg_of(r["a"]) - win_step(r["a"], key) - r["qe"]) / r["qe"] * 100 for r in sel)
out = {"windows": win_out, "score_in_windows": score, "rows": rows,
       "S_pat_minus_reg_mean": st.mean(r["S_pat"] - r["S_reg"] for r in rows),
       "S_pat_sd": st.stdev(r["S_pat"] for r in rows), "S_half_sd": st.stdev(r["S_half"] for r in rows)}
(HERE / "stage-w.json").write_text(json.dumps(out, indent=1))
print(json.dumps({k: v for k, v in out.items() if k != "rows"}, indent=1))
