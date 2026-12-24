#!/usr/bin/env python3
"""Stage X (PREREGISTRATION-stage-x.md): the alpha step's shell term as the removed orbitals minus the
exact Weyl (Euler-Maclaurin) smooth part of the spectrum's own shell degeneracy (N+1)(N+2); no
smoothing width, order or fit. Plus check X0 (energy-zero tie to the trace, PR 14440's depth rule)
and row X3 (that tie, literally). Diagnostic only. Output: stage-x.json.

Exact (owner card 2026-12-15, "Rewrite with exact intervals"): the producer's values are read as the
exact rationals they denote (exact_iv.fr); every quantity this stage computes is an exact rational or
a proved rational interval (exact_iv.Iv: the smooth chemical potential, cube roots, pi). Reported
floats are interval midpoints, for display; max_enclosure_width bounds every interval used."""
import json
import runpy
import sys
from fractions import Fraction as Fr
from pathlib import Path

from exact_iv import Iv, cbrt, fr, median_iv, pi_iv, root_incr, show, sqrt

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
NUC = COMP / "nuclear"
PROD = NUC / "lipkin_nogami_shared_core_qbeta_qalpha_probe.py"
src = PROD.read_text(encoding="utf-8")
anchor = "    def subshell_fermi_info(m_val: int) -> tuple[int, int, int]:\n"
assert src.count(anchor) == 1
src = src.replace(anchor, "    _H['ud'] = list(unit_doublets_98)\n    _H['hw_pref'] = hw_bm_pref\n"
                  "    _H['hbarc'] = hbar_c_mev_fm\n    _H['mp'] = m_p_pred\n    _H['r0'] = r0_fcc_fm\n"
                  "    raise _Stop()\n" + anchor, 1)
src = src.replace('if __name__ == "__main__":\n    raise SystemExit(main())', "")
sys.path[:0] = [str(NUC), str(COMP)]


class _Stop(Exception):
    pass


g = {"__name__": "alpha_step_slope_x", "__file__": str(PROD), "_H": {}, "_Stop": _Stop}
exec(compile(src, str(PROD), "exec"), g)
try:
    g["main"]()
except _Stop:
    pass
H = g["_H"]
out = {}
WMAX = [Fr(0)]


def track(x):
    if isinstance(x, Iv):
        WMAX[0] = max(WMAX[0], x.width)
    return x


# ---- exact smooth constants from the degeneracy polynomial (rational arithmetic) ----
# Euler-Maclaurin: sum_{k=0}^{K} f(k) = int_0^K f + (f(0)+f(K))/2 + (f'(K)-f'(0))/12 - (f'''(K)-f'''(0))/720.
# Lower-end constant c_f = f(0)/2 - f'(0)/12 + f'''(0)/720; smooth = int_0^x f + c_f, x = E - 3/2.
g0, g1 = Fr(2), Fr(3)                       # g(k) = (k+1)(k+2): g(0), g'(0)
c_count = g0 / 2 - g1 / 12                  # g''' = 0
int_g_at_32 = Fr(27, 8) / 3 - Fr(3, 2) / 4  # E^3/3 - E/4 at E = 3/2
assert c_count - int_g_at_32 == 0, "count constant"
f0, f1, f3 = Fr(3), Fr(13, 2), Fr(6)        # f(k) = (k+3/2)(k+1)(k+2): f(0), f'(0), f'''
c_en = f0 / 2 - f1 / 12 + f3 / 720
int_f_at_32 = Fr(81, 16) / 4 - Fr(9, 4) / 8
assert c_en - int_f_at_32 == Fr(-17, 960), "energy constant"
for K in range(12):
    E = K + Fr(3, 2)
    sharp_mid = Fr((K + 1) * (K + 2) * (K + 3), 3)  # through shell K
    assert E ** 3 / 3 - E / 4 - sharp_mid == -(Fr((K + 1) * (K + 2), 2) + Fr(2 * K + 3, 12)), K
out["smooth_constants"] = {"Ntil": "E^3/3 - E/4", "Etil": "E^4/4 - E^2/8 - 17/960", "checked": True}

_LAM = {}


def lam(m):
    """The real root of l^3/3 - l/4 = M (l^3 - (3/4) l - 3M = 0), as a proved rational interval.
    l^3/3 - l/4 is increasing for l > 1/2 (derivative l^2 - 1/4) and negative at l = 1/2, so the
    root is bracketed by [1/2, M + 2]. M = 0 gives the top zero sqrt(3)/2."""
    m = fr(m)
    if m not in _LAM:
        if m == 0:
            _LAM[m] = sqrt(Fr(3, 4))
        else:
            _LAM[m] = root_incr(lambda x: x ** 3 / 3 - x / 4, Fr(1, 2), m + 2, m)
    return track(_LAM[m])


def etil(lv_):
    """E^4/4 - E^2/8 (the constant cancels in every difference); increasing for E > 1/2."""
    assert lv_.lo > Fr(1, 2)
    return Iv(lv_.lo ** 4 / 4 - lv_.lo ** 2 / 8, lv_.hi ** 4 / 4 - lv_.hi ** 2 / 8)


for m in (1, 2, 50, 150):
    lv_ = lam(m)
    assert lv_.lo ** 3 / 3 - lv_.lo / 4 <= m <= lv_.hi ** 3 / 3 - lv_.hi / 4

lv = sorted(((fr(e0), 2 * om) for e0, _qs, om, _fl in H["ud"]), key=lambda t: t[0])
E_states = [e + Fr(3, 2) for e, _d in lv for _ in range(2)]
MMAX = len(E_states) - 4  # 192


def tables(Es):
    cum = [Fr(0)]
    for x in Es:
        cum.append(cum[-1] + x)
    return {m: Iv(cum[m]) - etil(lam(m)) for m in range(0, MMAX + 1)}


dE = tables(E_states)
# pure oscillator check (C = D = 0): shell N at E = N + 3/2, (N+1)(N+2) states
ho = []
for N in range(12):
    ho += [N + Fr(3, 2)] * ((N + 1) * (N + 2))
dE_ho = tables(ho[: MMAX + 4])
out["pure_HO_dE_at_closures"] = {m: show(dE_ho[m]) for m in (2, 8, 20, 40, 70, 112, 168)}
assert all(dE_ho[m].hi < 0 for m in (2, 8, 20, 40, 70, 112)), out["pure_HO_dE_at_closures"]
out["dE_unit_closures"] = {m: show(dE[m]) for m in (28, 50, 82, 126)}


def step(row, m):
    s = E_states[m - 2] + E_states[m - 1]
    if row == "X1":
        return track(s - (etil(lam(m)) - etil(lam(m - 2))))
    if row == "X2":
        return track(s - 2 * lam(m - 1))
    raise ValueError(row)


# the X1 step is a difference of the dE table (an exact identity, checked on the intervals)
for m in range(2, MMAX + 1):
    a_, b_ = step("X1", m), dE[m] - dE[m - 2]
    assert a_.lo <= b_.hi and b_.lo <= a_.hi, m
out["X1_minus_X2_max_unit"] = show(max((abs(step("X1", m) - step("X2", m)) for m in range(4, MMAX + 1)),
                                       key=lambda i: i.hi))

# ---- X0: the energy-zero tie ----
t1 = json.loads((HERE / "stage-t1.json").read_text())
av, asf = fr(t1["a_vol"]), fr(t1["a_surf"])
hw_pref, hbarc, mpp, r0 = (fr(H[k]) for k in ("hw_pref", "hbarc", "mp", "r0"))
PI = pi_iv()
EF = track(hbarc ** 2 * cbrt((9 * PI / 8) ** 2) / (2 * mpp * r0 ** 2))
limit = track(Fr(5, 2) * cbrt((4 / (3 * PI)) ** 2))
_CB = {}


def cb(a):
    """a^(1/3) as a proved interval."""
    if a not in _CB:
        _CB[a] = cbrt(Fr(a))
    return track(_CB[a])


def hw(a):
    return hw_pref / cb(a)


def mu(a):
    return av - asf * (cb(a) ** 2 - cb(a - 4) ** 2) / 4


def BA(a):
    return av - asf / cb(a)


x0 = {}
for a in range(148, 269, 4):
    ef_ho = track(hw(a) * lam(Fr(a, 2)))
    x0[a] = {"hw_lam_over_EF": show(ef_ho / EF), "mismatch_MeV": show(ef_ho - EF), "mu": show(mu(a)),
             "B_over_A": show(BA(a))}
out["X0"] = {"E_F_MeV": show(EF), "exact_limit": show(limit), "by_A": x0}
print("X0: E_F", show(EF), "limit", show(limit), "A=208 ratio", x0[208]["hw_lam_over_EF"], flush=True)

# ---- scoring, from the producer's own values read exactly ----
ns = runpy.run_path(str(HERE / "stage_d_t2.py"))
rows, light, bands = ns["rows"], ns["light"], ns["bands"]
bmap, T, Hd = ns["bmap"], ns["T"], ns["H"]
qe_of = {(z, n): fr(qe) for z, n, _a, _l, qe in Hd["emit"]}


def term(zn, t):
    return Fr(0) if zn in light else fr(T[zn][t])


ex = []
for r in rows:
    z, n = r["z"], r["n"]
    p, d = (z, n), (z - 2, n - 2)
    ex.append({"qp": fr(bmap[d]) + fr(bmap[(2, 2)]) - fr(bmap[p]) + fr(Hd["elec"](z)), "qe": qe_of[p],
               "shell": term(d, "shell") - term(p, "shell"), "defo": term(d, "defo") - term(p, "defo")})
med = median_iv
win = {"N126": (lambda r: 127 <= r["n"] <= 130 and 80 <= r["z"] <= 92, lambda r: 121 <= r["n"] <= 126 and 80 <= r["z"] <= 92),
       "Z82": (lambda r: 83 <= r["z"] <= 86 and 100 <= r["n"] <= 140, lambda r: 77 <= r["z"] <= 82 and 100 <= r["n"] <= 140)}


def c_row(row, r):
    z, n, a = r["z"], r["n"], r["a"]
    if row == "X3":
        V0 = EF + BA(a)
        s = Iv(0)
        for m in (z, n):
            s = s + hw(a - 2) * (E_states[m - 2] + E_states[m - 1]) - 2 * V0
        return track(s + 4 * mu(a))
    return track(hw(a - 2) * (step(row, z) + step(row, n)))


for row in ("X1", "X2", "X3"):
    for drop_defo in (False, True):
        lab = row + ("_no_defo" if drop_defo else "")
        qn, cs_, keep = [], [], []
        nrep = len(rows)
        for r, x in zip(rows, ex):
            z, n = r["z"], r["n"]
            if (z, n) in light or (z - 2, n - 2) in light or max(z, n) > MMAX:
                qn.append(Iv(x["qp"])); cs_.append(Iv(x["shell"])); keep.append(True); nrep -= 1; continue
            c = c_row(row, r)
            qn.append(c + (x["qp"] - x["shell"] - (x["defo"] if drop_defo else 0)))
            cs_.append(c); keep.append(max(z, n) <= 150)
        e = [track(abs(q - x["qe"]) / x["qe"] * 100) for q, x in zip(qn, ex)]
        res = {"median_pct": show(med(e)), **{b: show(med([v for v, r in zip(e, rows) if f(r["a"])])) for b, f in bands.items()},
               "median_pct_ZN_le_150": show(med([v for v, k in zip(e, keep) if k])), "n_replaced": nrep}
        for jn, (fa, fb) in win.items():
            A_ = [(q, x, c) for q, r, x, c in zip(qn, rows, ex, cs_) if fa(r)]
            B_ = [(q, x, c) for q, r, x, c in zip(qn, rows, ex, cs_) if fb(r)]
            res[jn] = {"model_jump": show(med([q for q, _, _ in A_]) - med([q for q, _, _ in B_])),
                       "AME_jump": show(med([Iv(x["qe"]) for _, x, _ in A_]) - med([Iv(x["qe"]) for _, x, _ in B_])),
                       "shell_jump": show(med([c for _, _, c in A_]) - med([c for _, _, c in B_]))}
        res["150-209_shell_step_median"] = show(med([c for c, r in zip(cs_, rows) if 150 <= r["a"] <= 209]))
        res["150-209_arm4_shell_step_median"] = show(med([Iv(x["shell"]) for x, r in zip(ex, rows) if 150 <= r["a"] <= 209]))
        out[lab] = res
out["max_enclosure_width"] = show(WMAX[0])
assert WMAX[0] < Fr(1, 10 ** 30), show(WMAX[0])
(HERE / "stage-x.json").write_text(json.dumps(out, indent=1, default=str))
print(json.dumps({k: v for k, v in out.items() if k != "X0"}, indent=1, default=str))
