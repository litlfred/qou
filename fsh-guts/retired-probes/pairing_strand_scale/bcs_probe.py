"""PREREGISTRATION_BCS.md (preregistration 9). Diagnostic only, scope (a), nothing wired.

Conditional on PairClosure27 (G*A = dim_q(27)*eps) and RadialSpinOrbitReductionHypothesis (level order, C = -(q-1), D = -(q-1)/4),
both classes without instances. BCS gap and number equations on the corpus Nilsson centroids (energies in units of the corpus
hbar*omega(A)), solved by mp.findroot at the central compute precision: a root find, flagged in the PR (owner decision needed for the
nonexact-compute ratchet). AME2020 enters only through the measured three-point differences (comparison side).
"""
import os, sys, json
from fractions import Fraction as Q
HERE = os.path.dirname(os.path.abspath(__file__)); R = os.path.join(HERE, "..", "..", "..")
sys.path[:0] = [os.path.join(R, "tools", "qou-substrate", "python"), os.path.join(R, "computations"), os.path.join(R, "computations", "substrate")]
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps()
from qou_substrate.constants import q_at
import coulomb_energy as ce
q = q_at(30)
DIMQ27 = (q**2 + 1 + q**-2) ** 2 * (q**4 + 1 + q**-4)        # PairClosure27.dimq27 closed form
EPS = mp.mpf(449) / 1000
C, D = -(q - 1), -(q - 1) / 4
from qou_substrate.constants import M_P_MEV_STR
M_NUC = mp.mpf(M_P_MEV_STR)  # unit for hbar^2/m only, as shell_coulomb_attribution_probe.hbar_omega
def hbar_omega(A):
    hb2m = ce.HBAR_C_MEV_FM ** 2 / M_NUC
    return mp.mpf(5) / 4 * mp.cbrt(mp.mpf(3) / 2) * hb2m / ce.LAMBDA_BAR_PI_FM ** 2 / mp.cbrt(A)
NMAX = 9
def nilsson_levels():
    out = []
    for Nsh in range(NMAX + 1):
        for l in range(Nsh % 2, Nsh + 1, 2):
            for aligned in (True, False):
                if not aligned and l == 0: continue
                ls = mp.mpf(l) / 2 if aligned else -mp.mpf(l + 1) / 2
                e = Nsh + mp.mpf(3) / 2 + D * (l * (l + 1) - mp.mpf(Nsh * (Nsh + 3)) / 2) + C * ls
                twoj = 2 * l + 1 if aligned else 2 * l - 1
                out.append((e, Nsh, Q(twoj + 1, 2)))
    return out
LEVELS = nilsson_levels()
def osc_shell_of(n):  # oscillator shell holding the n-th particle, capacity (N+1)(N+2)
    tot = 0
    for Nsh in range(NMAX + 1):
        tot += (Nsh + 1) * (Nsh + 2)
        if n <= tot: return Nsh
    raise ValueError(n)
def below(Nlo): return sum((Nsh + 1) * (Nsh + 2) for Nsh in range(Nlo))
_cache = {}
def bcs_gap(A, n, window):
    key = (A, n, window)
    if key in _cache: return _cache[key]
    NF = osc_shell_of(n)
    lo, hi = (max(NF - 1, 0), NF + 1) if window == "T1" else (NF, NF)
    lv = [(e, Om) for e, Nsh, Om in LEVELS if lo <= Nsh <= hi]
    hw = hbar_omega(A); G = DIMQ27 * EPS / A
    nv = n - below(lo)
    es = [e * hw for e, Om in lv]; Om = [mp.mpf(o.numerator) / o.denominator for e, o in lv]
    srt = sorted(zip(es, Om)); cum = 0; lam0 = srt[-1][0]
    for e, o in srt:
        cum += 2 * o
        if cum >= nv: lam0 = e; break
    def eqs(lam, x):
        d = mp.e ** x
        Ek = [mp.sqrt((e - lam) ** 2 + d * d) for e in es]
        return [mp.fsum(o / E for o, E in zip(Om, Ek)) - 2 / G,
                mp.fsum(o * (1 - (e - lam) / E) for o, e, E in zip(Om, es, Ek)) - nv]
    try:
        lam, x = mp.findroot(eqs, (lam0, mp.log(hw / 4)))
        d = mp.e ** x
        res = eqs(lam, x)
        gap = d if (abs(res[0]) + abs(res[1]) < mp.mpf(10) ** -20 and d > mp.mpf(10) ** -6) else mp.mpf(0)
    except (ZeroDivisionError, ValueError):
        gap = mp.mpf(0)
    _cache[key] = gap
    return gap
ame = json.load(open(os.path.join(HERE, "..", "..", "data", "ame2020.json")), parse_float=str)["entries"]
B = {(int(e["Z"]), int(e["N"])): Q(str(e["binding_energy_total_keV"])) / 1000 for e in ame
     if int(e["A"]) >= 4 and not e.get("binding_energy_per_A_estimated") and e.get("binding_energy_per_A_keV") is not None}
pts = []
for (Z, N), b in B.items():
    if N % 2 and (Z, N - 1) in B and (Z, N + 1) in B: pts.append(("N", Z, N, N, (B[(Z, N - 1)] - 2 * b + B[(Z, N + 1)]) / 2))
    if Z % 2 and (Z - 1, N) in B and (Z + 1, N) in B: pts.append(("Z", Z, N, Z, (B[(Z - 1, N)] - 2 * b + B[(Z + 1, N)]) / 2))
bins = [(17, 30), (31, 56), (57, 100), (101, 150), (151, 220), (221, 400)]
pts = [p for p in pts if 17 <= p[1] + p[2] <= 400]
def median(v):
    v = sorted(v); n = len(v)
    return v[n // 2] if n % 2 else (v[n // 2 - 1] + v[n // 2]) / 2
mpq = lambda x: mp.mpf(x.numerator) / x.denominator
out = {"q": mp.nstr(q, 15), "dimq27": mp.nstr(DIMQ27, 10), "G_times_A_MeV": mp.nstr(DIMQ27 * EPS, 8), "n_points": len(pts), "trials": {}}
for window in ("T1", "T2"):
    rs = {}; coll = 0; allr = []
    for s, Z, N, n, d in pts:
        A = Z + N
        g = (bcs_gap(A, n - 1, window) + bcs_gap(A, n + 1, window)) / 2
        if g == 0: coll += 1; continue
        r = mpq(d) / g; rs.setdefault((s, A), []).append(r); allr.append(r)
    med = {}
    for lo, hi in bins:
        for sp in "NZ":
            v = [r for (s, A), lst in rs.items() if s == sp and lo <= A <= hi for r in lst]
            med[f"{lo}-{hi}{sp}"] = median(v) if v else None
    vals = [v for v in med.values() if v is not None]; mean = mp.fsum(vals) / len(vals)
    out["trials"][window] = {"bins": {k: (mp.nstr(v, 4) if v is not None else None) for k, v in med.items()},
                             "spread_pct": mp.nstr(100 * (max(vals) - min(vals)) / mean, 4), "mean_of_bins": mp.nstr(mean, 4),
                             "median_r": mp.nstr(median(allr), 4), "collapse_fraction": mp.nstr(mp.mpf(coll) / len(pts), 4)}
    print(window, out["trials"][window], flush=True)
T = out["trials"]; f = mp.mpf
out["predictions"] = {"P46_T1_spread_lt_25": bool(f(T["T1"]["spread_pct"]) < 25),
                      "P47_T1_median_r_in_0p67_1p5": bool(f("0.67") <= f(T["T1"]["median_r"]) <= f("1.5")),
                      "P48_T1_collapse_lt_20pct": bool(f(T["T1"]["collapse_fraction"]) < f("0.2")),
                      "P49_T2_spread_gt_T1": bool(f(T["T2"]["spread_pct"]) > f(T["T1"]["spread_pct"]))}
print(json.dumps(out["predictions"])); json.dump(out, open(os.path.join(HERE, "bcs.witness.json"), "w"), indent=1)
