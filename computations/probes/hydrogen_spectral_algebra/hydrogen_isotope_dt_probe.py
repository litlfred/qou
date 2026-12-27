"""H / D / T isotope relations read off NIST ASD level tables.
Preregistered: docs/audits/hydrogen-spectral-algebra/2026-12-13-isotope-dt-preregistration.md (8da103e36, before this run).
Scope (a): empirical comparison only; mpmath throughout. Mass ratios are read from the CODATA 2022 table
(qou_substrate.codata), entering the comparison only. Energy model = the F2 model of hydrogen_fine_structure_lamb_probe."""
import json, os, sys
import mpmath as mp
ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", ".."))
sys.path.insert(0, os.path.join(ROOT, "tools", "qou-substrate", "python"))
from qou_substrate.precision import set_compute_dps
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
set_compute_dps()
S = lambda x: mp.nstr(x, 6)
L = {"s": 0, "p": 1, "d": 2, "f": 3, "g": 4, "h": 5}
# reference-literal-intentional: framework Form-B value of 1/alpha (Conditional row, as preregistered), not a CODATA copy.
ALPHA = 1 / mp.mpf("137.035999127")
MASS = {"H": mp.mpf(_codata_value("proton-electron mass ratio")),
        "D": mp.mpf(_codata_value("deuteron-electron mass ratio")),
        "T": mp.mpf(_codata_value("triton-electron mass ratio"))}
BL = {0: [None, "2.984128556", "2.811769893", "2.767663612", "2.749811840", "2.740823727", "2.735664207", "2.732429129", "2.730267261"],
      1: [None, None, "-0.030016709", "-0.038190229", "-0.041954895", "-0.044034695", "-0.045312274", "-0.046155789", "-0.046741190"],
      2: [None, None, None, "-0.005232148", "-0.006740939", "-0.007600729", "-0.008147204", "-0.008519631", "-0.008785490"]}
lnk0 = lambda n, l: mp.mpf(0) if l >= 3 else mp.mpf(BL[l][min(n, 8)])
kap = lambda l, j2: -(l + 1) if j2 == 2 * l + 1 else l
def energy(n, l, j2, MU, alpha=ALPHA):
    k = abs(kap(l, j2)); gam = mp.sqrt(k**2 - alpha**2)
    f = (1 + (alpha / (n - k + gam))**2) ** mp.mpf(-0.5)
    M = 1 + MU; mr = MU / M
    E = mr * (f - 1) - mr**2 * (f - 1)**2 / (2 * M)
    if l != 0: E += alpha**4 * mr**3 / (2 * n**3 * MU**2) / (kap(l, j2) * (2 * l + 1))
    d0 = 1 if l == 0 else 0
    A40 = -mp.mpf(4) / 3 * lnk0(n, l) + mp.mpf(10) / 9 * d0 - (1 - d0) / (2 * mp.mpf(kap(l, j2)) * (2 * l + 1)) - mp.mpf(4) / 15 * d0
    A50 = (4 * mp.pi * (mp.mpf(139) / 128 - mp.log(2) / 2) + 5 * mp.pi / 48) * d0
    E += alpha / mp.pi * alpha**4 / n**3 * mr**3 * (mp.mpf(4) / 3 * d0 * mp.log(alpha**-2) + A40 + A50 * alpha)
    return E
def load(f):
    return {(x["n"], x["l"], x["j2"]): x for x in json.load(open(os.path.join(ROOT, f)))["levels"]}
H = load("computations/data/nist-asd-h-i/levels-labelled.json")
Dl = load("computations/data/nist-asd-d-i-levels.json"); Tl = load("computations/data/nist-asd-t-i-levels.json")
E = lambda tab, key: mp.mpf(tab[key]["E"])
ref = (2, "p", 1)
mr = lambda X: MASS[X] / (1 + MASS[X])
out = {}
# I1: D full model
E1 = energy(1, 0, 1, MASS["D"]); Dp = energy(2, 1, 1, MASS["D"]) - E1
rows = []
for key, x in Dl.items():
    if key == ref or not 2 <= key[0] <= 12: continue
    Rp = (energy(key[0], L[key[1]], key[2], MASS["D"]) - E1) / Dp
    rows.append({"level": f"{key[0]}{key[1]}{key[2]}/2", "flag": x["flag"], "dev": (E(Dl, key) / E(Dl, ref)) / Rp - 1})
m1 = max(abs(r["dev"]) for r in rows)
out["I1"] = {"n": len(rows), "max_abs_dev": S(m1), "held": bool(m1 < mp.mpf("3e-9")),
             "max_by_flag": {fl: S(max(abs(r["dev"]) for r in rows if r["flag"] == fl)) for fl in {r["flag"] for r in rows}},
             "rows": [{"level": r["level"], "flag": r["flag"], "dev": mp.nstr(r["dev"], 4)} for r in rows]}
# I2: R_D/R_H for common levels
common = [k for k in Dl if k in H and k != ref and k[0] >= 2]
r2 = {f"{k[0]}{k[1]}{k[2]}/2": (E(Dl, k) / E(Dl, ref)) / (E(H, k) / E(H, ref)) - 1 for k in common}
m2 = max(abs(v) for v in r2.values())
out["I2"] = {"n": len(common), "max_abs": S(m2), "held": bool(m2 < mp.mpf("1e-7")), "rows": {k: mp.nstr(v, 4) for k, v in r2.items()}}
# I3: absolute 2P1/2 isotope ratio vs reduced mass
i3 = (E(Dl, ref) / E(H, ref)) / (mr("D") / mr("H")) - 1
out["I3"] = {"dev": S(i3), "held": bool(abs(i3) < mp.mpf("1e-8"))}
# I4, I5: y-class interval 3p - 2s
def iv(tab, a, b=(2, "s", 1)): return E(tab, a) - E(tab, b)
out["I4"] = {}; out["I5"] = {}
Rmass = (1 / MASS["H"] - 1 / MASS["D"]) / (1 / MASS["D"] - 1 / MASS["T"])
for up in [(3, "p", 1), (3, "p", 3)]:
    nm = f"3p{up[2]}/2-2s1/2"
    eH, eD, eT = iv(H, up), iv(Dl, up), iv(Tl, up)
    d4 = (eT / eH) / (mr("T") / mr("H")) - 1
    out["I4"][nm] = {"dev": S(d4), "held": bool(abs(d4) < mp.mpf("2e-8"))}
    R = (1 / eH - 1 / eD) / (1 / eD - 1 / eT)
    uT = mp.sqrt(2) * mp.mpf("0.00005") / eT  # relative unc of T interval
    uR = R * (1 / eT) * uT / abs(1 / eD - 1 / eT)  # dR/d(1/eT) = R/(1/eD - 1/eT); T dominates the error
    out["I5"][nm] = {"R_iso": mp.nstr(R, 8), "mass_value": mp.nstr(Rmass, 8), "minus_mass": S(R - Rmass), "minus_3": S(R - 3),
                     "approx_sigma_R": S(uR), "minus_mass_in_sigma": S((R - Rmass) / uR), "minus_3_in_sigma": S((R - 3) / uR), "held": bool(abs(R - Rmass) < mp.mpf("5e-4") and abs(R - 3) > mp.mpf("2e-3"))}
# I6: z-class over y-class ratio for T, vs model with triton mass
num = E(Tl, (3, "d", 5)) - E(Tl, (2, "p", 3)); den = iv(Tl, (3, "p", 1))
Mt = MASS["T"]
pr = (energy(3, 2, 5, Mt) - energy(2, 1, 3, Mt)) / (energy(3, 1, 1, Mt) - energy(2, 0, 1, Mt))
d6 = (num / den) / pr - 1
u6 = mp.sqrt(2) * mp.mpf("0.00005") * mp.sqrt(1 / num**2 + 1 / den**2)
out["I6"] = {"dev": S(d6), "rel_unc": S(u6), "in_sigma": S(d6 / u6), "held": bool(abs(d6) < 3 * u6)}
json.dump(out, open(os.path.splitext(os.path.abspath(__file__))[0] + ".out.json", "w"), indent=1, default=_mpf_strict_json_default)
print(json.dumps({k: {a: b for a, b in v.items() if a != "rows"} if isinstance(v, dict) else v for k, v in out.items()}, indent=1, default=_mpf_strict_json_default))
