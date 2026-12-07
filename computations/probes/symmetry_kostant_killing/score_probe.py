"""Scores the preregistered shapes (PREREGISTRATION.md) on the 1009 beta- rows. mpmath 80 dps. Diagnostic, nothing wired."""
import json, os, mpmath as mp
HERE = os.path.dirname(os.path.abspath(__file__))
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped  # noqa: E402,F401
set_compute_dps(80)
rows = json.load(open(os.path.join(HERE, "..", "g2_twist_isospin_slope", "per_row.json")))
M = lambda v: mp.mpf(str(v))
def Wc(c):  return lambda T, A: T*(T+4)/(A+c)
SH = {"K16": lambda T, A: 2*T*(T+4)/(A+16), "K4": lambda T, A: T*(T+4)/(2*(A+4)), "W0": Wc(0)}
def x_of(f, r):
    A = r["A"]; d = r["N"]-r["Z"]; T = mp.mpf(abs(d))/2; Tp = mp.mpf(abs(d-2))/2
    return f(T, A) - f(Tp, A)
def C2x(r): return mp.mpf(4*(r["N"]-r["Z"])-4)/r["A"]
def fit(xs, ys, icpt):
    n = len(xs)
    if icpt:
        mx = mp.fsum(xs)/n; my = mp.fsum(ys)/n
        sxx = mp.fsum((x-mx)**2 for x in xs); sxy = mp.fsum((x-mx)*(y-my) for x, y in zip(xs, ys))
        c = sxy/sxx; a = my - c*mx
        sse = mp.fsum((y-a-c*x)**2 for x, y in zip(xs, ys)); sst = mp.fsum((y-my)**2 for y in ys)
    else:
        c = mp.fsum(x*y for x, y in zip(xs, ys))/mp.fsum(x*x for x in xs)
        sse = mp.fsum((y-c*x)**2 for x, y in zip(xs, ys)); sst = mp.fsum(y*y for y in ys)
    return c, 1 - sse/sst
samples = {"all": rows, "oddA": [r for r in rows if r["A"] % 2], "A<=40": [r for r in rows if r["A"] <= 40]}
out = {}
for rn in ("r0", "r1"):
    for sn, S in samples.items():
        ys = [M(r["need"]) - M(r["model"]) - (M(r["pauli"]) if rn == "r1" else 0) for r in S]
        res = {}
        for icpt in (True, False):
            tag = "icpt" if icpt else "origin"
            for name, f in SH.items():
                c, R2 = fit([x_of(f, r) for r in S], ys, icpt); res[f"{name}_{tag}"] = {"eps": mp.nstr(c, 6), "R2": mp.nstr(R2, 6)}
            c, R2 = fit([C2x(r) for r in S], ys, icpt); res[f"C2_{tag}"] = {"eps": mp.nstr(c, 6), "R2": mp.nstr(R2, 6)}
            # pauli column as a shape (control)
            if rn == "r0":
                c, R2 = fit([M(r["pauli"]) for r in S], ys, icpt); res[f"pauli_{tag}"] = {"eps": mp.nstr(c, 6), "R2": mp.nstr(R2, 6)}
            grid = []
            for cc in range(101):
                c, R2 = fit([x_of(Wc(cc), r) for r in S], ys, icpt); grid.append((R2, cc, c))
            srt = sorted(grid, key=lambda t: -t[0]); rank = {cc: i+1 for i, (_, cc, _) in enumerate(srt)}
            res[f"grid_{tag}"] = {"rank_c16": rank[16], "rank_c4": rank[4], "of": 101, "best_c": srt[0][1],
                                  "best_R2": mp.nstr(srt[0][0], 6), "worst_R2": mp.nstr(srt[-1][0], 6),
                                  "eps_at_best": mp.nstr(srt[0][2], 6)}
        out[f"{rn}/{sn}"] = dict(n=len(S), **res)
_awj(os.path.join(HERE, "score_result.json"), out, indent=1)
for k, v in out.items():
    print(k, "n", v["n"])
    for kk, vv in v.items():
        if kk != "n": print("   ", kk, vv)
