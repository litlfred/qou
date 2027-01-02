"""PREREGISTRATION_JSHELL.md (preregistration 8). Diagnostic only, scope (a), nothing wired.

Conditional on RadialSpinOrbitReductionHypothesis (no instance) for the level order: C = -(q-1), D = -(q-1)/4.
Exact where possible: binding energies and three-point differences are Fractions; the pair capacities are exact rationals;
the level order uses the corpus Nilsson centroid at the pinned q (mpf, central compute precision), compared only by order.
"""
import os, sys, json
from fractions import Fraction as Q
HERE = os.path.dirname(os.path.abspath(__file__)); R = os.path.join(HERE, "..", "..", "..")
sys.path[:0] = [os.path.join(R, "tools", "qou-substrate", "python")]
import mpmath as mp
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped, WitnessBuilder as _WB  # noqa: E402,F401
set_compute_dps()
from qou_substrate.constants import q_at
q = q_at(30)
ame = json.load(open(os.path.join(HERE, "..", "..", "data", "ame2020.json")), parse_float=str)["entries"]
B = {(int(e["Z"]), int(e["N"])): Q(str(e["binding_energy_total_keV"])) / 1000 for e in ame
     if int(e["A"]) >= 4 and not e.get("binding_energy_per_A_estimated") and e.get("binding_energy_per_A_keV") is not None}
eps = Q(449, 1000)
NMAX = 9
def levels(C, D):
    """(energy, Nsh, l, twoj) sorted by energy, ties by N, l, j = l + 1/2 first (nilssonCentroidLevel)."""
    out = []
    for Nsh in range(NMAX + 1):
        for l in range(Nsh % 2, Nsh + 1, 2):
            for aligned in (True, False):
                if not aligned and l == 0: continue
                ls = mp.mpf(l) / 2 if aligned else -mp.mpf(l + 1) / 2
                e = Nsh + mp.mpf(3) / 2 + D * (l * (l + 1) - mp.mpf(Nsh * (Nsh + 3)) / 2) + C * ls
                out.append((e, Nsh, l, 0 if aligned else 1, 2 * l + 1 if aligned else 2 * l - 1))
    out.sort()
    return [(Nsh, l, twoj) for e, Nsh, l, _, twoj in out]
def fermi_orbit_table(order):
    t = {}; n = 0
    for Nsh, l, twoj in order:
        for _ in range(twoj + 1):
            n += 1; t[n] = (Nsh, l, twoj)
    return t
TAB = {"J0": fermi_orbit_table(levels(mp.mpf(0), mp.mpf(0))),
       "J1": fermi_orbit_table(levels(-(q - 1), -(q - 1) / 4)),
       "J2": fermi_orbit_table(levels(-(q - 1), mp.mpf(0)))}
def omega(trial, n):
    Nsh, l, twoj = TAB[trial][n]
    if trial == "J0": return Q((Nsh + 1) * (Nsh + 2), 2)
    return Q(twoj + 1, 2)
pts = []
for (Z, N), b in B.items():
    if N % 2 and (Z, N - 1) in B and (Z, N + 1) in B: pts.append(("N", Z, N, N, (B[(Z, N - 1)] - 2 * b + B[(Z, N + 1)]) / 2))
    if Z % 2 and (Z - 1, N) in B and (Z + 1, N) in B: pts.append(("Z", Z, N, Z, (B[(Z - 1, N)] - 2 * b + B[(Z + 1, N)]) / 2))
bins = [(17, 30), (31, 56), (57, 100), (101, 150), (151, 220), (221, 400)]
def median(v):
    v = sorted(v); n = len(v)
    return v[n // 2] if n % 2 else (v[n // 2 - 1] + v[n // 2]) / 2
mpq = lambda x: mp.mpf(x.numerator) / x.denominator
out = {"q": mp.nstr(q, 15), "trials": {}, "n_points": len(pts), "max_count": max(len(t) for t in TAB.values())}
for trial in ("J0", "J1", "J2"):
    med = {}
    for lo, hi in bins:
        for sp in "NZ":
            cs = [d * 2 * (Z + N) / (eps * omega(trial, n)) for s, Z, N, n, d in pts if s == sp and lo <= Z + N <= hi]
            med[(lo, hi, sp)] = mpq(median(cs))
    vals = list(med.values()); mean = mp.fsum(vals) / len(vals)
    F = mp.fsum((med[(221, 400, s)] - med[(101, 150, s)]) / med[(101, 150, s)] for s in "NZ") / 2
    Rr = mp.fsum((med[(101, 150, s)] - med[(17, 30, s)]) / med[(17, 30, s)] for s in "NZ") / 2
    out["trials"][trial] = {
        "bins": {f"{lo}-{hi}{s}": mp.nstr(v, 4) for (lo, hi, s), v in med.items()},
        "spread_pct": mp.nstr(100 * (max(vals) - min(vals)) / mean, 4), "mean_level": mp.nstr(mean, 4),
        "fall_221_vs_101_pct": mp.nstr(100 * F, 4), "rise_101_vs_17_pct": mp.nstr(100 * Rr, 4)}
# closures of the J1 order (where the 2j+1 sum hits a gap is not computed here; only the filling order is listed)
out["J1_order_first_20"] = [f"N{a}l{b}j{c}/2" for a, b, c in levels(-(q - 1), -(q - 1) / 4)[:20]]
f = lambda s: mp.mpf(s); T = out["trials"]
out["predictions"] = {"P1_J1_spread_lt_25": bool(f(T["J1"]["spread_pct"]) < 25),
                      "P2_J1_spread_lt_J0": bool(f(T["J1"]["spread_pct"]) < f(T["J0"]["spread_pct"])),
                      "P3_J1_abs_fall_lt_15": bool(abs(f(T["J1"]["fall_221_vs_101_pct"])) < 15)}
print(json.dumps(out, indent=1, default=_mpfj)); _awj(os.path.join(HERE, "jshell.witness.json"), _WB.stamp_staleness_metadata(q0_stamped(out, "proton"), script_path=__file__, engine="mpmath", q0_anchor="proton"), indent=1)
