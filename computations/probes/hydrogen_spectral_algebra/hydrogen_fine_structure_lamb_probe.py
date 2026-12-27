"""Fine structure and leading Lamb shift as the residue of the integer-square ladder (H I), plus the T2 1:2:3 test.
Preregistered: docs/audits/hydrogen-spectral-algebra/2026-12-13-fine-structure-lamb-preregistration.md
(fbf9e3e4e, amendment 1 in 45c84a47e, both committed before this run). Scope (a): empirical comparison only.
mpmath throughout. Ratios R = [E(nlj)-E(1S)]/[E(2P1/2)-E(1S)], so no Rydberg constant enters.
Textbook formulas (Dirac-Coulomb + Barker-Glover recoil; leading self-energy + vacuum polarisation) are cited from memory."""
import json, os, sys
import mpmath as mp
ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", ".."))
sys.path.insert(0, os.path.join(ROOT, "tools", "qou-substrate", "python"))
from qou_substrate.precision import set_compute_dps
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
set_compute_dps()
S = lambda x: mp.nstr(x, 6)
LV = json.load(open(os.path.join(ROOT, "computations/data/nist-asd-h-i/levels-labelled.json")))["levels"]
L = {"s": 0, "p": 1, "d": 2, "f": 3, "g": 4, "h": 5}
# reference-literal-intentional: framework Form-B value of 1/alpha (Conditional row, as preregistered), not a CODATA copy.
ALPHA_CORPUS = 1 / mp.mpf("137.035999127")   # Form B, Conditional row
ALPHA_CODATA = 1 / mp.mpf("137.035999177")   # CODATA 2022
MU = mp.mpf(_codata_value("proton-electron mass ratio"))  # m_p/m_e, CODATA 2022; units of m_e
q0 = mp.mpf("1.1099785827513808075916690956107688798744991218736")
# Bethe logs ln k0 (Drake-Swainson 1990, recalled from memory). n>=9 uses the n=8 value; l>=3 uses 0 (bounded below).
BL = {0: [None, "2.984128556", "2.811769893", "2.767663612", "2.749811840", "2.740823727", "2.735664207", "2.732429129", "2.730267261"],
      1: [None, None, "-0.030016709", "-0.038190229", "-0.041954895", "-0.044034695", "-0.045312274", "-0.046155789", "-0.046741190"],
      2: [None, None, None, "-0.005232148", "-0.006740939", "-0.007600729", "-0.008147204", "-0.008519631", "-0.008785490"]}
def lnk0(n, l):
    if l >= 3: return mp.mpf(0)
    return mp.mpf(BL[l][min(n, 8)])
def kap(l, j2):  # Dirac kappa
    return -(l + 1) if j2 == 2 * l + 1 else l
def energy(n, l, j2, alpha, lamb=True, qdef=False):
    k = abs(kap(l, j2)); kk = mp.mpf(k)
    if qdef: kk = (q0**k - q0**-k) / (q0 - 1 / q0)
    gam = mp.sqrt(kk**2 - alpha**2)
    nr = n - k
    f = (1 + (alpha / (nr + gam))**2) ** mp.mpf(-0.5)
    M = 1 + MU; mr = MU / M
    E = mr * (f - 1) - mr**2 * (f - 1)**2 / (2 * M)
    if l != 0:
        E += alpha**4 * mr**3 / (2 * n**3 * MU**2) * 1 / (kap(l, j2) * (2 * l + 1))
    if lamb:
        d0 = 1 if l == 0 else 0
        A41 = mp.mpf(4) / 3 * d0
        A40 = -mp.mpf(4) / 3 * lnk0(n, l) + mp.mpf(10) / 9 * d0 - (1 - d0) / (2 * mp.mpf(kap(l, j2)) * (2 * l + 1)) - mp.mpf(4) / 15 * d0
        A50 = (4 * mp.pi * (mp.mpf(139) / 128 - mp.log(2) / 2) + 5 * mp.pi / 48) * d0
        E += alpha / mp.pi * alpha**4 / n**3 * mr**3 * (A41 * mp.log(alpha**-2) + A40 + A50 * alpha)
    return E
ref = [x for x in LV if x["n"] == 2 and x["l"] == "p" and x["j2"] == 1][0]
Dm = mp.mpf(ref["E"]); uD = mp.mpf(ref["unc"])
tested = [x for x in LV if 2 <= x["n"] <= 12 and not (x is ref)]
def run(alpha, lamb=True, qdef=False):
    E1 = energy(1, 0, 1, alpha, lamb, qdef); Dp = energy(2, 1, 1, alpha, lamb, qdef) - E1
    rows = []
    for x in tested:
        n, l, j2 = x["n"], L[x["l"]], x["j2"]
        Rp = (energy(n, l, j2, alpha, lamb, qdef) - E1) / Dp
        Rm = mp.mpf(x["E"]) / Dm
        uR = Rm * mp.sqrt((mp.mpf(x["unc"]) / mp.mpf(x["E"]))**2 + (uD / Dm)**2)
        dev = Rm / Rp - 1
        rows.append({"level": f"{n}{x['l']}{j2}/2", "dev": dev, "sig": (Rm - Rp) / uR if uR > 0 else None})
    return rows
mx = lambda rows: max(abs(r["dev"]) for r in rows)
F1 = run(ALPHA_CORPUS, lamb=False); F2 = run(ALPHA_CORPUS); F2c = run(ALPHA_CODATA)
F4 = run(ALPHA_CORPUS, lamb=False, qdef=True)
f1, f2 = mx(F1), mx(F2)
f3 = max(abs(a["dev"] - b["dev"]) for a, b in zip(F2, F2c))
f4 = [r for r in F4 if r["level"] == "2p3/2"][0]["dev"]
fmt = lambda rows: [{"level": r["level"], "dev": mp.nstr(r["dev"], 4), "sigma": mp.nstr(r["sig"], 3) if r["sig"] is not None else None} for r in rows]
out = {"n_levels": len(tested),
       "F1": {"max_abs_dev": S(f1), "held": bool(f1 < mp.mpf("1e-6")), "rows": fmt(F1)},
       "F2": {"max_abs_dev": S(f2), "improvement": S(f1 / f2), "held": bool(f2 < mp.mpf("3e-9") and f1 / f2 > 30), "rows": fmt(F2)},
       "F3": {"max_abs_change": S(f3), "held": bool(f3 < mp.mpf("1e-12"))},
       "F4": {"podles_2p3_dev": S(f4), "held": bool(abs(f4) > mp.mpf("1e-3"))}}
# l>=3 Bethe-log bound: |ln k0| <= 0.01 shifts a ratio by at most this much (n>=4)
a = ALPHA_CORPUS; out["bethe_l3_bound"] = S(mp.mpf(4) / 3 * mp.mpf("0.01") * a / mp.pi * a**4 / 64 / (energy(2, 1, 1, a) - energy(1, 0, 1, a)))
# F5: T2 1:2:3 (T2 constants are Cashion 1966 THEORY)
def load(k, key):
    c = json.load(open(os.path.join(ROOT, f"computations/data/nist-webbook-{k}/constants.json")))
    return c if key is None else (c.get("X_state") or c[key])
H2, D2 = load("h2", "X_1Sigma_g_plus"), load("deuterium", "X_1Sigma_g_plus"); T2 = load("tritium", None)
g = lambda c, k: mp.mpf(str(c[k]))
Z = {"B_e": lambda c: g(c, "B_e"), "omega_e^2": lambda c: g(c, "omega_e")**2, "omega_e x_e": lambda c: g(c, "omega_e_x_e")}
out["F5"] = {}
for k, fz in Z.items():
    R = (fz(H2) - fz(D2)) / (fz(D2) - fz(T2))
    out["F5"][k] = {"R": S(R), "dev_from_3": S(R / 3 - 1), "held": bool(abs(R / 3 - 1) < mp.mpf("0.02")),
                    "closer_to_mass_3.00556": bool(abs(R - mp.mpf("3.00556")) < abs(R - 3))}
json.dump(out, open(os.path.splitext(os.path.abspath(__file__))[0] + ".out.json", "w"), indent=1, default=_mpf_strict_json_default)
print(json.dumps({k: (v if k in ("F5", "F3", "F4", "bethe_l3_bound", "n_levels") else {a: b for a, b in v.items() if a != "rows"}) for k, v in out.items()}, indent=1, default=_mpf_strict_json_default))
