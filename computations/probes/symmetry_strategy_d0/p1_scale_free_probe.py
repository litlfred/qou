"""Round-4 strategy P1: zero-fit scale-free single-missing-scaling-factor test (thread "Trace origin of each binding term").
Scope (a), Conditional only; nothing wired. Y_c = |one-sided missing c2*A| per odd-A chain (T_z >= 3/2 points, >= 4 points), from result.json (d0_probe.py).
Statistic L_rob(g) = MAD(Y/g)/Median(Y/g): invariant under g -> alpha g, so J0 and constant suppression get no credit. Also |Spearman(A, Y/g)|.
Two inputs: Y0 = Y (total factor), Y1 = Y - 4 a_kin (exchange factor), a_kin = eps_F/3 = 11.673213 MeV (production FCC radius, the owner tap 2026-12-04).
Decoy null: g = (A/40)^p, p ~ U(-1/2,1/2), 400 seeded draws; percentile = share of decoys with L_rob <= candidate (small = good).
Gate (strategy file): L_rob(g) < L_rob(1) AND percentile <= 5 %. mpmath only; random p only chooses decoy shape."""
import json, random
from pathlib import Path
from mpmath import mp, mpf
from qou_substrate.witness import _mpf_strict_json_default
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
HERE = Path(__file__).resolve().parent
per = [d for d in json.loads((HERE / "result.json").read_text())["per_chain"] if d["one_missing"] is not None]
A = [d["A"] for d in per]
Y0 = [abs(mpf(d["one_missing"])) for d in per]
AKIN = mpf("11.673213")
Y1 = [y - 4 * AKIN for y in Y0]
FH = [mpf(d["F_harm"]) for d in per]; FA = [mpf(d["F_arith"]) for d in per]

def med(v):
    s = sorted(v); n = len(s)
    return s[n // 2] if n % 2 else (s[n // 2 - 1] + s[n // 2]) / 2
def lrob(r):
    m = med(r); return med([abs(x - m) for x in r]) / m
def ranks(v):
    o = sorted(range(len(v)), key=lambda i: v[i]); r = [0] * len(v)
    for k, i in enumerate(o): r[i] = k
    return r
def spear(x, y):
    rx, ry = ranks(x), ranks(y); n = len(x); mx = my = mpf(n - 1) / 2
    num = sum((a - mx) * (b - my) for a, b in zip(rx, ry))
    return num / mp.sqrt(sum((a - mx) ** 2 for a in rx) * sum((b - my) ** 2 for b in ry))
def n_of(a):
    """Real root n of 2n(n+1)(n+2) = 3a in closed form: n = m - 1, m^3 - m = 3a/2 (Cardano, exact radicals)."""
    h = mpf(3) * mpf(a) / 4
    d = mp.sqrt(h * h - mpf(1) / 27)
    return mp.cbrt(h + d) + mp.cbrt(h - d) - 1

cands = {
    "constant (radius law, A*d const)": lambda i: mpf(1),
    "F_harm (coordination, Conditional)": lambda i: FH[i],
    "F_arith (coordination)": lambda i: FA[i],
    "A^-1/3 Pade eta=2": lambda i: 1 / (1 + 2 * mpf(A[i]) ** (-mpf(1) / 3)),
    "fixed-omega ladder A*d ~ (n+2)": lambda i: n_of(A[i]) + 2,
    "extensive A": lambda i: mpf(A[i]),
}
random.seed(20261206)
ps = [mpf(random.uniform(-0.5, 0.5)) for _ in range(400)]
out = {"chains": len(per), "a_kin_MeV": "11.673213", "inputs": {}}
for nm, Y in (("Y0_total", Y0), ("Y1_minus_4akin", Y1)):
    Yp = [y for y in Y]
    if min(Yp) <= 0:
        out["inputs"][nm] = {"note": "negative entries: %d chains <= 0; median-based statistic still defined" % sum(1 for y in Yp if y <= 0)}
    base = lrob([Yp[i] / 1 for i in range(len(Yp))])
    null = [lrob([Yp[i] / (mpf(A[i]) / 40) ** p for i in range(len(Yp))]) for p in ps]
    res = {"L_rob_const": mp.nstr(base, 5), "decoy_L_rob_min_med_max": [mp.nstr(min(null), 5), mp.nstr(med(null), 5), mp.nstr(max(null), 5)], "cands": {}}
    for cn, g in cands.items():
        r = [Yp[i] / g(i) for i in range(len(Yp))]
        L = lrob(r); pct = 100 * sum(1 for x in null if x <= L) / len(null)
        res["cands"][cn] = {"L_rob": mp.nstr(L, 5), "decoy_percentile": pct, "abs_spearman_A": mp.nstr(abs(spear(A, r)), 4),
                            "beats_constant": bool(L < base), "gate_pass": bool(L < base and pct <= 5)}
    out["inputs"][nm].update(res) if nm in out["inputs"] else out["inputs"].__setitem__(nm, res)
(HERE / "p1_result.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default))
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
