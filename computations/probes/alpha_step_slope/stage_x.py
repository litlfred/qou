#!/usr/bin/env python3
"""Stage X (PREREGISTRATION-stage-x.md): the alpha step's shell term as the removed orbitals minus the
exact Weyl (Euler-Maclaurin) smooth part of the spectrum's own shell degeneracy (N+1)(N+2); no
smoothing width, order or fit. Plus check X0 (energy-zero tie to the trace, PR 14440's depth rule)
and row X3 (that tie, literally). Diagnostic only. Output: stage-x.json."""
import json
import runpy
import statistics as st
import sys
from fractions import Fraction as Fr
from pathlib import Path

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
mp = g["mp"]
mp.mp.dps = 40
out = {}

# ---- exact smooth constants from the degeneracy polynomial (rational arithmetic) ----
# Euler-Maclaurin: sum_{k=0}^{K} f(k) = int_0^K f + (f(0)+f(K))/2 + (f'(K)-f'(0))/12 - (f'''(K)-f'''(0))/720.
# Lower-end constant c_f = f(0)/2 - f'(0)/12 + f'''(0)/720; smooth = int_0^x f + c_f, x = E - 3/2.
h = Fr(1, 2)
g0, g1 = Fr(2), Fr(3)                       # g(k) = (k+1)(k+2): g(0), g'(0)
c_count = g0 / 2 - g1 / 12                  # g''' = 0
int_g_at_32 = Fr(27, 8) / 3 - Fr(3, 2) / 4  # E^3/3 - E/4 at E = 3/2
assert c_count - int_g_at_32 == 0, "count constant"
f0, f1, f3 = Fr(3), Fr(13, 2), Fr(6)        # f(k) = (k+3/2)(k+1)(k+2): f(0), f'(0), f'''
c_en = f0 / 2 - f1 / 12 + f3 / 720
int_f_at_32 = Fr(81, 16) / 4 - Fr(9, 4) / 8
assert c_en - int_f_at_32 == Fr(-17, 960), "energy constant"
# check the smooth count against the exact cumulative count: sharp - smooth at the step midpoint equals
# -(g(K)/2 + g'(K)/12) for every K (Euler-Maclaurin remainder), with Ntil(E) = E^3/3 - E/4.
for K in range(12):
    E = K + Fr(3, 2)
    sharp_mid = Fr((K + 1) * (K + 2) * (K + 3), 3)  # through shell K
    assert E ** 3 / 3 - E / 4 - sharp_mid == -(Fr((K + 1) * (K + 2), 2) + Fr(2 * K + 3, 12)), K
out["smooth_constants"] = {"Ntil": "E^3/3 - E/4", "Etil": "E^4/4 - E^2/8 - 17/960", "checked": True}


def lam(m):
    """Real root of l^3 - (3/4) l - 3M = 0 by Cardano (one real root for M >= 1)."""
    m = mp.mpf(m)
    if m == 0:
        return mp.sqrt(mp.mpf(3) / 4)  # largest root of l(l^2 - 3/4): smooth count 0 at the top zero
    p, q = -mp.mpf(3) / 4, -3 * m
    d = mp.sqrt(q * q / 4 + p ** 3 / 27)
    u = mp.cbrt(-q / 2 + d)
    return u - p / (3 * u)  # u v = -p/3, cancellation-free


def etil(lv_):
    return lv_ ** 4 / 4 - lv_ ** 2 / 8


for m in (1, 2, 50, 150):
    lv_ = lam(m)
    assert abs(lv_ ** 3 / 3 - lv_ / 4 - m) < mp.mpf(10) ** -35

lv = sorted(((mp.mpf(e0), 2 * om) for e0, _qs, om, _fl in H["ud"]), key=lambda t: t[0])
E_states = [e + mp.mpf(3) / 2 for e, _d in lv for _ in range(2)]
MMAX = len(E_states) - 4  # 192


def tables(Es):
    cum = [mp.mpf(0)]
    for x in Es:
        cum.append(cum[-1] + x)
    dE = {m: cum[m] - etil(lam(m)) for m in range(0, MMAX + 1)}
    return dE


dE = tables(E_states)
# pure oscillator check (C = D = 0): shell N at E = N + 3/2, (N+1)(N+2) states
ho = []
for N in range(12):
    ho += [mp.mpf(N) + mp.mpf(3) / 2] * ((N + 1) * (N + 2))
dE_ho = tables(ho[: MMAX + 4])
out["pure_HO_dE_at_closures"] = {m: float(dE_ho[m]) for m in (2, 8, 20, 40, 70, 112, 168)}
assert all(dE_ho[m] < 0 for m in (2, 8, 20, 40, 70, 112)), out["pure_HO_dE_at_closures"]
out["dE_unit_closures"] = {m: float(dE[m]) for m in (28, 50, 82, 126)}
ident = max(abs((E_states[m - 2] + E_states[m - 1] - (etil(lam(m)) - etil(lam(m - 2)))) - (dE[m] - dE[m - 2]))
            for m in range(2, MMAX + 1))
out["identity_max"] = float(ident)
assert ident < mp.mpf(10) ** -30


def step(row, m):
    s = E_states[m - 2] + E_states[m - 1]
    if row == "X1":
        return s - (etil(lam(m)) - etil(lam(m - 2)))
    if row == "X2":
        return s - 2 * lam(m - 1)
    raise ValueError(row)


out["X1_minus_X2_max_unit"] = float(max(abs(step("X1", m) - step("X2", m)) for m in range(4, MMAX + 1)))

# ---- X0: the energy-zero tie ----
t1 = json.loads((HERE / "stage-t1.json").read_text())
av, asf = mp.mpf(t1["a_vol"]), mp.mpf(t1["a_surf"])
hw_pref, hbarc, mpp, r0 = (mp.mpf(H[k]) for k in ("hw_pref", "hbarc", "mp", "r0"))
EF = hbarc ** 2 * (9 * mp.pi / 8) ** (mp.mpf(2) / 3) / (2 * mpp * r0 ** 2)
limit = mp.mpf(5) / 2 * (4 / (3 * mp.pi)) ** (mp.mpf(2) / 3)
hw = lambda a: hw_pref * mp.mpf(a) ** (-mp.mpf(1) / 3)  # noqa: E731
mu = lambda a: av - asf * (mp.mpf(a) ** (mp.mpf(2) / 3) - mp.mpf(a - 4) ** (mp.mpf(2) / 3)) / 4  # noqa: E731
BA = lambda a: av - asf * mp.mpf(a) ** (-mp.mpf(1) / 3)  # noqa: E731
x0 = {}
for a in range(148, 269, 4):
    ef_ho = hw(a) * lam(mp.mpf(a) / 2)
    x0[a] = {"hw_lam_over_EF": float(ef_ho / EF), "mismatch_MeV": float(ef_ho - EF), "mu": float(mu(a)),
             "B_over_A": float(BA(a))}
out["X0"] = {"E_F_MeV": float(EF), "exact_limit": float(limit), "by_A": x0}
print("X0: E_F", float(EF), "limit", float(limit), "A=208 ratio", x0[208]["hw_lam_over_EF"], flush=True)

# ---- scoring ----
ns = runpy.run_path(str(HERE / "stage_d_t2.py"))
rows, light, bands = ns["rows"], ns["light"], ns["bands"]
med = st.median
win = {"N126": (lambda r: 127 <= r["n"] <= 130 and 80 <= r["z"] <= 92, lambda r: 121 <= r["n"] <= 126 and 80 <= r["z"] <= 92),
       "Z82": (lambda r: 83 <= r["z"] <= 86 and 100 <= r["n"] <= 140, lambda r: 77 <= r["z"] <= 82 and 100 <= r["n"] <= 140)}


def c_row(row, r):
    z, n, a = r["z"], r["n"], r["a"]
    if row == "X3":
        V0 = EF + BA(a)
        s = sum(hw(a - 2) * (E_states[m - 2] + E_states[m - 1]) - 2 * V0 for m in (z, n))
        return float(s + 4 * mu(a))
    return float(hw(a - 2) * (step(row, z) + step(row, n)))


for row in ("X1", "X2", "X3"):
    for drop_defo in (False, True):
        lab = row + ("_no_defo" if drop_defo else "")
        qn, cs_, keep = [], [], []
        nrep = len(rows)
        for r in rows:
            z, n = r["z"], r["n"]
            if (z, n) in light or (z - 2, n - 2) in light or max(z, n) > MMAX:
                qn.append(r["qp"]); cs_.append(r["c"]["shell"]); keep.append(True); nrep -= 1; continue
            c = c_row(row, r)
            qn.append(r["qp"] - r["c"]["shell"] + c - (r["c"]["defo"] if drop_defo else 0.0))
            cs_.append(c); keep.append(max(z, n) <= 150)
        e = [abs(q - r["qe"]) / r["qe"] * 100 for q, r in zip(qn, rows)]
        res = {"median_pct": med(e), **{b: med([x for x, r in zip(e, rows) if f(r["a"])]) for b, f in bands.items()},
               "median_pct_ZN_le_150": med([x for x, k in zip(e, keep) if k]), "n_replaced": nrep}
        for jn, (fa, fb) in win.items():
            A_ = [(q, r, c) for q, r, c in zip(qn, rows, cs_) if fa(r)]
            B_ = [(q, r, c) for q, r, c in zip(qn, rows, cs_) if fb(r)]
            res[jn] = {"model_jump": med([q for q, _, _ in A_]) - med([q for q, _, _ in B_]),
                       "AME_jump": med([r["qe"] for _, r, _ in A_]) - med([r["qe"] for _, r, _ in B_]),
                       "shell_jump": med([c for _, _, c in A_]) - med([c for _, _, c in B_])}
        res["150-209_shell_step_median"] = med([c for c, r in zip(cs_, rows) if 150 <= r["a"] <= 209])
        res["150-209_arm4_shell_step_median"] = med([r["c"]["shell"] for r in rows if 150 <= r["a"] <= 209])
        out[lab] = res
(HERE / "stage-x.json").write_text(json.dumps(out, indent=1, default=str))
print(json.dumps({k: v for k, v in out.items() if k != "X0"}, indent=1, default=str))
