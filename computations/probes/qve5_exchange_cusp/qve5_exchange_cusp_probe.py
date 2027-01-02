"""qou-qve5: is the isobar cusp the isospin-exchange T(T+1) shape?  Trials fixed in PREREGISTRATION.md.

Diagnostic only (scope a); AME2020 is the comparison boundary; nothing wired.
Exact rational arithmetic (fractions.Fraction) throughout this script. The corpus Coulomb
energy is read once per nuclide as a 30-digit decimal string and converted to a Fraction.
"""
import sys, os, json
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # q0Anchor stamp (qou-3f7a)
from collections import defaultdict
from fractions import Fraction as Fr

HERE = os.path.dirname(os.path.abspath(__file__))
COMPD = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, COMPD)
from coulomb_energy import coulomb_energy_mev  # noqa: E402

HYP = {"H0_bond_count": Fr(0), "H1_isospin_exchange": Fr(1), "H4_wigner_su4": Fr(4)}
BANDS = ((17, 40), (41, 80))


def solve(M, v):
    """Exact Gauss-Jordan solve of M b = v over the rationals."""
    n = len(v)
    a = [row[:] + [v[i]] for i, row in enumerate(M)]
    for c in range(n):
        p = next(r for r in range(c, n) if a[r][c] != 0)
        a[c], a[p] = a[p], a[c]
        piv = a[c][c]
        a[c] = [x / piv for x in a[c]]
        for r in range(n):
            if r != c and a[r][c] != 0:
                f = a[r][c]
                a[r] = [x - f * y for x, y in zip(a[r], a[c])]
    return [a[i][n] for i in range(n)]


def lsq(cols, ys):
    k = len(cols)
    M = [[sum(x * y for x, y in zip(cols[i], cols[j])) for j in range(k)] for i in range(k)]
    v = [sum(x * y for x, y in zip(cols[i], ys)) for i in range(k)]
    return solve(M, v)


def median(xs):
    s = sorted(xs)
    n = len(s)
    return s[n // 2] if n % 2 else (s[n // 2 - 1] + s[n // 2]) / 2


def dec(x, d=4):
    sign = "-" if x < 0 else ""
    x = abs(x)
    n = (x.numerator * 10 ** d * 2 + x.denominator) // (2 * x.denominator)
    s = str(n).rjust(d + 1, "0")
    return sign + s[:-d] + "." + s[-d:]


ame = json.load(open(os.path.join(COMPD, "data", "ame2020.json")), parse_float=str)["entries"]
chains = defaultdict(list)
for e in ame:
    A = int(e["A"])
    if A % 2 == 0 or A > 80 or A < 16:
        continue
    if e.get("binding_energy_per_A_estimated") or e.get("binding_energy_total_keV") is None:
        continue
    Z, N = int(e["Z"]), int(e["N"])
    C = Fr(str(coulomb_energy_mev(Z, A)))
    chains[A].append({"Z": Z, "N": N, "B": Fr(e["binding_energy_total_keV"]) / 1000, "C": C})

per = {}
for A, c in sorted(chains.items()):
    tz = [Fr(r["N"] - r["Z"], 2) for r in c]
    if len(c) < 6 or min(tz) >= 0:
        continue
    cols = [[Fr(1)] * len(c), tz, [t * t for t in tz], [abs(t) for t in tz]]
    b = lsq(cols, [r["B"] + r["C"] for r in c])
    c2, cusp = b[2], b[3]
    x = cusp / c2
    nearest = min(HYP, key=lambda h: abs(x - HYP[h]))
    per[A] = {"n": len(c), "c2": c2, "cusp": cusp, "x": x, "nearest": nearest}

out = {"chains": len(per), "A_range": [min(per), max(per)]}
xs = [v["x"] for v in per.values()]
out["T1_median_x_all"] = dec(median(xs))
out["T1_T3_median_x_by_band"] = {}
band_ok = {"H1": True, "H4": True}
for lo, hi in BANDS:
    sel = [v["x"] for A, v in per.items() if lo <= A <= hi]
    m = median(sel)
    out["T1_T3_median_x_by_band"][f"{lo}-{hi}"] = {"n": len(sel), "median_x": dec(m)}
    band_ok["H1"] &= Fr(2, 3) <= m <= Fr(3, 2)
    band_ok["H4"] &= Fr(8, 3) <= m <= 6
counts = {h: sum(1 for v in per.values() if v["nearest"] == h) for h in HYP}
out["T2_nearest_counts"] = counts
share = {h: Fr(counts[h], len(per)) for h in HYP}
h1 = band_ok["H1"] and share["H1_isospin_exchange"] >= Fr(3, 5)
h4 = band_ok["H4"] and share["H4_wigner_su4"] >= Fr(3, 5)
out["verdict"] = ("H1 holds: cusp = curvature, the isospin-exchange T(T+1) shape" if h1 else
                  "H4 holds: the Wigner SU(4) T(T+4) shape" if h4 else
                  "neither H1 nor H4 meets the preregistered criterion (scope a)")
out["per_A"] = {A: {"n": v["n"], "c2": dec(v["c2"]), "cusp": dec(v["cusp"]), "x": dec(v["x"]),
                    "nearest": v["nearest"]} for A, v in per.items()}
w = {"probe": "qve5_exchange_cusp", "workItem": "qou-qve5", "engine": "exact rational (fractions.Fraction)",
     "status": "preregistered diagnostic, scope (a); nothing wired", "scriptFile": os.path.basename(__file__),
     "data": out}
with open(os.path.join(HERE, "qve5-exchange-cusp.witness.json"), "w") as f:
    json.dump(_WB.stamp_staleness_metadata(q0_stamped(w, "proton"), script_path=__file__, engine=None, q0_anchor="proton"), f, indent=1)
print(json.dumps({k: v for k, v in out.items() if k != "per_A"}, indent=1))
