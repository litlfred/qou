"""PREREGISTRATION_SHELLSMOOTH.md. Diagnostic only.

Exact arithmetic: AME binding energies are read as exact rationals (keV strings), the
odd-even second differences, the step and piecewise-linear shell capacities and the medians
are Fractions. The real shell index k(A) is the Cardano closed form of the cubic
u^3 - u - 3n = 0 (u = k + 2, n = A/2), and the residual slope is the closed-form ordinary
least-squares slope of ln c on ln A; both are evaluated only at the end, at the central
compute precision (qou_substrate.precision.set_compute_dps), with no root finder or fit.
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
eps = Q(449, 1000)
C = lambda k: Q((k + 1) * (k + 2) * (k + 3), 3)          # cumulative oscillator capacity per nucleon kind
def omega_step(A):
    n = Q(A, 2); k = 0
    while C(k) < n: k += 1
    return Q((k + 1) * (k + 2), 2)
def omega_real(A):
    # C(k) = n  <=>  u^3 - u - 3n = 0 with u = k + 2; one real root u > 1 (Cardano, discriminant > 0 for n >= 1)
    n = mp.mpf(A) / 2; p = 3 * n / 2; s = mp.sqrt(p * p - mp.mpf(1) / 27)
    u = mp.cbrt(p + s) + mp.cbrt(p - s)
    return u * (u - 1) / 2                                 # (k+1)(k+2)/2
# shell midpoints in A: shell k holds 2 C(k-1) < A <= 2 C(k)
mids = []
for k in range(0, 14):
    a0 = 2 * (C(k - 1) if k > 0 else 0); a1 = 2 * C(k); mids.append(((a0 + a1) / 2, Q((k + 1) * (k + 2), 2)))
def omega_pl(A):                                           # exact piecewise-linear interpolation (np.interp semantics)
    if A <= mids[0][0]: return mids[0][1]
    for (x0, y0), (x1, y1) in zip(mids, mids[1:]):
        if A <= x1: return y0 + (y1 - y0) * (A - x0) / (x1 - x0)
    return mids[-1][1]
def median(v):
    v = sorted(v); n = len(v)
    return v[n // 2] if n % 2 else (v[n // 2 - 1] + v[n // 2]) / 2
def ols_slope(xs, ys):                                     # closed-form least-squares slope
    n = len(xs); mx = mp.fsum(xs) / n; my = mp.fsum(ys) / n
    return mp.fsum((x - mx) * (y - my) for x, y in zip(xs, ys)) / mp.fsum((x - mx) ** 2 for x in xs)
pts = []
for (Z, N), b in B.items():
    if N % 2 and (Z, N - 1) in B and (Z, N + 1) in B: pts.append(("N", Z + N, (B[(Z, N - 1)] - 2 * b + B[(Z, N + 1)]) / 2))
    if Z % 2 and (Z - 1, N) in B and (Z + 1, N) in B: pts.append(("Z", Z + N, (B[(Z - 1, N)] - 2 * b + B[(Z + 1, N)]) / 2))
bins = [(17, 30), (31, 56), (57, 100), (101, 150), (151, 220), (221, 400)]
def _dec(x, k):  # exact k-decimal string for the witness (replaces float round; raw-float64 ratchet)
    x = mp.mpf(x.numerator) / x.denominator if hasattr(x, "denominator") else mp.mpf(x)
    n = int(mp.nint(x * 10**k)); s = "-" if n < 0 else ""; n = abs(n)
    return f"{s}{n // 10**k}.{n % 10**k:0{k}d}" if k else f"{s}{n}"
rnd = _dec
out = {}
for name, f in (("V0_step", omega_step), ("V1_real_k", omega_real), ("V2_piecewise", omega_pl)):
    r = {}; allc = []
    for lo, hi in bins:
        for sp in "NZ":
            cs = [d / (eps * f(a) / (2 * a)) if isinstance(f(a), Q) else mp.mpf(d.numerator) / d.denominator / (mp.mpf(eps.numerator) / eps.denominator * f(a) / (2 * a))
                  for s, a, d in pts if s == sp and lo <= a <= hi]
            m = median(cs); r[f"{lo}-{hi}{sp}"] = rnd(m, 2); allc.append(m)
    mpv = lambda x: mp.mpf(x.numerator) / x.denominator if isinstance(x, Q) else x
    sel = [(a, d) for _, a, d in pts if a >= 17 and d > 0]
    slope = ols_slope([mp.log(a) for a, d in sel], [mp.log(mpv(d)) - mp.log(mpv(eps) * mpv(f(a)) / (2 * a)) for a, d in sel])
    allm = [mpv(x) for x in allc]; mean = mp.fsum(allm) / len(allm)
    out[name] = {"bins": r, "M1_spread_pct": rnd(100 * (max(allm) - min(allm)) / mean, 1),
                 "M2_mean_level": rnd(mean, 2), "M3_residual_slope_ln_c_vs_ln_A": rnd(slope, 3)}
print(json.dumps(out, indent=1, default=_mpfj)); _awj(os.path.join(HERE, "shellsmooth.witness.json"), _WB.stamp_staleness_metadata(q0_stamped(out, "independent", 'exact rational arithmetic on AME2020 binding energies; no q pin is read'), script_path=__file__, engine="mpmath", q0_anchor=False), indent=1)
