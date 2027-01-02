"""POST HOC (not preregistered): preregistration 7 trials with the comparison factor applied only for Z > 50, where Hove-Jensen-Riisager report a nonzero slope. Diagnostic only, scope (a), nothing wired.

Exact arithmetic as in shellsmooth_probe.py: AME binding energies are exact rationals, the three-point differences and the
isospin comparison factors are Fractions; the V1 capacity is the Cardano closed form, evaluated at the end at the central
compute precision. The literature coefficients (Hove-Jensen-Riisager 2014, Table I and the linear fit) are a comparison
factor only, typed as exact rationals 43/6.9 and 12/7.5; nothing is fitted.
"""
import os, sys, json
from fractions import Fraction as Q
HERE = os.path.dirname(os.path.abspath(__file__)); R = os.path.join(HERE, "..", "..", "..")
sys.path[:0] = [os.path.join(R, "tools", "qou-substrate", "python")]
import mpmath as mp
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped, WitnessBuilder as _WB  # noqa: E402,F401
set_compute_dps()
ame = json.load(open(os.path.join(HERE, "..", "..", "data", "ame2020.json")), parse_float=str)["entries"]
B = {(int(e["Z"]), int(e["N"])): Q(str(e["binding_energy_total_keV"])) / 1000 for e in ame
     if int(e["A"]) >= 4 and not e.get("binding_energy_per_A_estimated") and e.get("binding_energy_per_A_keV") is not None}
eps = mp.mpf(449) / 1000
def omega_v1(A):  # Cardano closed form of C(k) = A/2, u = k + 2: u^3 - u - 3n = 0; Omega = (k+1)(k+2)/2 = u(u-1)/2
    n = mp.mpf(A) / 2; p = 3 * n / 2; s = mp.sqrt(p * p - mp.mpf(1) / 27)
    u = mp.cbrt(p + s) + mp.cbrt(p - s)
    return u * (u - 1) / 2
mpq = lambda x: mp.mpf(x.numerator) / x.denominator
K2 = Q(430, 69)   # 43 / 6.9
K1 = Q(120, 75)   # 12 / 7.5
pts = []  # (species, Z, N, Delta3)
for (Z, N), b in B.items():
    if N % 2 and (Z, N - 1) in B and (Z, N + 1) in B: pts.append(("N", Z, N, (B[(Z, N - 1)] - 2 * b + B[(Z, N + 1)]) / 2))
    if Z % 2 and (Z - 1, N) in B and (Z + 1, N) in B: pts.append(("Z", Z, N, (B[(Z - 1, N)] - 2 * b + B[(Z + 1, N)]) / 2))
bins = [(17, 30), (31, 56), (57, 100), (101, 150), (151, 220), (221, 400)]
def median(v):
    v = sorted(v); n = len(v)
    return v[n // 2] if n % 2 else (v[n // 2 - 1] + v[n // 2]) / 2
def factor(trial, Z, N):
    x = Q(N - Z, Z + N)
    return {"I0": Q(1), "I1": (1 - K2 * x * x) if Z > 50 else Q(1), "I2": (1 - K1 * abs(x)) if Z > 50 else Q(1)}[trial]
out = {"trials": {}, "n_points": len(pts)}
for trial in ("I0", "I1", "I2"):
    med = {}
    for lo, hi in bins:
        for sp in "NZ":
            cs = [mpq(d) / (eps * omega_v1(Z + N) / (2 * (Z + N))) / mpq(factor(trial, Z, N))
                  for s, Z, N, d in pts if s == sp and lo <= Z + N <= hi]
            med[(lo, hi, sp)] = median(cs)
    vals = list(med.values()); mean = mp.fsum(vals) / len(vals)
    F = mp.fsum((med[(221, 400, s)] - med[(101, 150, s)]) / med[(101, 150, s)] for s in "NZ") / 2
    Rr = mp.fsum((med[(101, 150, s)] - med[(17, 30, s)]) / med[(17, 30, s)] for s in "NZ") / 2
    out["trials"][trial] = {
        "bins": {f"{lo}-{hi}{s}": mp.nstr(v, 4) for (lo, hi, s), v in med.items()},
        "spread_pct": mp.nstr(100 * (max(vals) - min(vals)) / mean, 4),
        "mean_level": mp.nstr(mean, 4),
        "fall_221_vs_101_pct": mp.nstr(100 * F, 4),
        "rise_101_vs_17_pct": mp.nstr(100 * Rr, 4)}
t1, t2 = out["trials"]["I1"], out["trials"]["I2"]
f = lambda s: mp.mpf(s)
out["predictions"] = {
    "P1_I1_spread_lt_25": bool(f(t1["spread_pct"]) < 25),
    "P2_I1_abs_fall_lt_10": bool(abs(f(t1["fall_221_vs_101_pct"])) < 10),
    "P3_I1_rise_gt_15": bool(f(t1["rise_101_vs_17_pct"]) > 15),
    "P4_I2_same_verdict_P1_P2": bool((f(t2["spread_pct"]) < 25) == (f(t1["spread_pct"]) < 25)
                                     and (abs(f(t2["fall_221_vs_101_pct"])) < 10) == (abs(f(t1["fall_221_vs_101_pct"])) < 10))}
print(json.dumps(out, indent=1, default=_mpfj)); _awj(os.path.join(HERE, "isospin-posthoc-z50.witness.json"), _WB.stamp_staleness_metadata(q0_stamped(out, "independent", 'exact rational arithmetic on AME2020 binding energies; no q pin is read'), script_path=__file__, engine="mpmath", q0_anchor=False), indent=1)
