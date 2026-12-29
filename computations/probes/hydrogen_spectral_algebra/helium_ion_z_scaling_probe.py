"""H -> He+ (adding a proton): Z-scaling of the ladder residue, read off NIST He II levels.
Preregistered: docs/audits/hydrogen-spectral-algebra/2026-12-13-helium-ion-preregistration.md (23bae6eb6, before data).
Scope (a). mpmath. CAUTION: every NIST He II value is QED theory (Yerokhin & Shabaev 2015, Erickson 1977), so
Z1-Z4 compare this model with another model, not with experiment. Formulas as in hydrogen_fine_structure_lamb_probe.py,
with alpha -> Z alpha, the 4He nuclear mass, and the leading finite-size term."""
import json, os, sys
import mpmath as mp
ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", ".."))
sys.path.insert(0, os.path.join(ROOT, "tools", "qou-substrate", "python"))
from qou_substrate.precision import set_compute_dps
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
set_compute_dps()
S = lambda x: mp.nstr(x, 6)
Lc = {"s": 0, "p": 1, "d": 2, "f": 3, "g": 4, "h": 5, "i": 6, "k": 7}
# reference-literal-intentional: framework Form-B value of 1/alpha (Conditional row, as preregistered), not a CODATA copy.
ALPHA = 1 / mp.mpf("137.035999127")          # Form B, Conditional row (same as the H probe)
M_P = mp.mpf(_codata_value("proton-electron mass ratio"))  # m_p/m_e, CODATA 2022
M_A = mp.mpf("7294.29954171")                # m_alpha/m_e, CODATA 2022
LAMBDA_C = mp.mpf("386.15926744")            # reduced Compton wavelength of the electron, fm, CODATA 2022
R_A = mp.mpf("1.67824")                      # alpha rms charge radius, fm, CODATA 2022
R_P = mp.mpf("0.84075")                      # proton rms charge radius, fm, CODATA 2022
BL = {0: [None, "2.984128556", "2.811769893", "2.767663612", "2.749811840", "2.740823727", "2.735664207", "2.732429129", "2.730267261"],
      1: [None, None, "-0.030016709", "-0.038190229", "-0.041954895", "-0.044034695", "-0.045312274", "-0.046155789", "-0.046741190"],
      2: [None, None, None, "-0.005232148", "-0.006740939", "-0.007600729", "-0.008147204", "-0.008519631", "-0.008785490"]}
def lnk0(n, l): return mp.mpf(0) if l >= 3 else mp.mpf(BL[l][min(n, 8)])
def kap(l, j2): return -(l + 1) if j2 == 2 * l + 1 else l
def bracket(n, l, j2, Z):  # leading Lamb bracket A41 ln((Z a)^-2) + A40
    d0 = 1 if l == 0 else 0
    return (mp.mpf(4) / 3 * d0 * mp.log((Z * ALPHA)**-2) - mp.mpf(4) / 3 * lnk0(n, l) + mp.mpf(10) / 9 * d0
            - (1 - d0) / (2 * mp.mpf(kap(l, j2)) * (2 * l + 1)) - mp.mpf(4) / 15 * d0)
def energy(n, l, j2, Z, M, rN, lamb=True, size=True):
    za = Z * ALPHA; k = abs(kap(l, j2))
    gam = mp.sqrt(k**2 - za**2)
    f = (1 + (za / (n - k + gam))**2) ** mp.mpf(-0.5)
    Mt = 1 + M; mr = M / Mt
    E = mr * (f - 1) - mr**2 * (f - 1)**2 / (2 * Mt)
    if l != 0: E += za**4 * mr**3 / (2 * n**3 * M**2) / (kap(l, j2) * (2 * l + 1))
    if lamb:
        A50 = (4 * mp.pi * (mp.mpf(139) / 128 - mp.log(2) / 2) + 5 * mp.pi / 48) * (1 if l == 0 else 0)
        E += ALPHA / mp.pi * za**4 / n**3 * mr**3 * (bracket(n, l, j2, Z) + A50 * za)
    if size and l == 0: E += mp.mpf(2) / 3 * za**4 * mr**3 / n**3 * (rN / LAMBDA_C)**2
    return E
def table(f): return {(x["n"], x["l"], x["j2"]): x for x in json.load(open(os.path.join(ROOT, f)))["levels"]}
HE = table("computations/data/nist-asd-he-ii-levels.json"); H = table("computations/data/nist-asd-h-i/levels-labelled.json")
ref = HE[(2, "p", 1)]; Dm = mp.mpf(ref["E"]); uD = mp.mpf(ref["unc"])
tested = [x for k, x in HE.items() if 2 <= k[0] <= 8 and k != (2, "p", 1)]
def run(lamb, size):
    E1 = energy(1, 0, 1, 2, M_A, R_A, lamb, size); Dp = energy(2, 1, 1, 2, M_A, R_A, lamb, size) - E1; rows = []
    for x in tested:
        Rp = (energy(x["n"], Lc[x["l"]], x["j2"], 2, M_A, R_A, lamb, size) - E1) / Dp
        Rm = mp.mpf(x["E"]) / Dm
        uR = Rm * mp.sqrt((mp.mpf(x["unc"]) / mp.mpf(x["E"]))**2 + (uD / Dm)**2)
        rows.append({"level": f"{x['n']}{x['l']}{x['j2']}/2", "dev": Rm / Rp - 1, "sig": (Rm - Rp) / uR})
    return rows
mx = lambda r: max(abs(a["dev"]) for a in r)
Z1 = run(False, False); Z2 = run(True, True); Z2ns = run(True, False)
fmt = lambda rows: [{"level": r["level"], "dev": mp.nstr(r["dev"], 4), "sigma": mp.nstr(r["sig"], 3)} for r in rows]
# Z3: 2S1/2 - 2P1/2 ratio He+/H
Lm = lambda T: mp.mpf(T[(2, "s", 1)]["E"]) - mp.mpf(T[(2, "p", 1)]["E"])
ratio = Lm(HE) / Lm(H)
mu = lambda M: M / (1 + M)
B = lambda Z: bracket(2, 0, 1, Z) - bracket(2, 1, 1, Z)
pred = 16 * (mu(M_A) / mu(M_P))**3 * B(2) / B(1); pure = 16 * (mu(M_A) / mu(M_P))**3
# Z4: n^3 L_n for nS, n = 2..6
pts = [(n, mp.mpf(HE[(n, "s", 1)]["E"]) - mp.mpf(HE[(n, "p", 1)]["E"])) for n in range(2, 7)]
n3 = [n**3 * L for n, L in pts]; mean = sum(n3) / len(n3)
x = [mp.log(n) for n, _ in pts]; y = [mp.log(L) for _, L in pts]; xb = sum(x) / 5; yb = sum(y) / 5
slope = sum((a - xb) * (b - yb) for a, b in zip(x, y)) / sum((a - xb)**2 for a in x)
out = {"caveat": "all NIST He II values are QED theory, not measurement", "n_levels": len(tested),
       "Z1": {"max_abs_dev": S(mx(Z1)), "held": bool(mx(Z1) < mp.mpf("4e-6")), "rows": fmt(Z1)},
       "Z2": {"max_abs_dev": S(mx(Z2)), "held": bool(mx(Z2) < mp.mpf("1e-8")), "rows": fmt(Z2),
              "without_size_max_abs_dev": S(mx(Z2ns))},
       "Z3": {"L_He_cm-1": S(Lm(HE)), "L_H_cm-1": S(Lm(H)), "measured_ratio": S(ratio), "predicted": S(pred),
              "rel_dev": S(ratio / pred - 1), "pure_16mu3": S(pure), "pure_rel_dev": S(ratio / pure - 1),
              "held": bool(abs(ratio / pred - 1) < mp.mpf("0.03") and abs(ratio / pure - 1) > mp.mpf("0.10"))},
       "Z4": {"n3L": [S(v) for v in n3], "max_rel_dev": S(max(abs(v / mean - 1) for v in n3)), "slope": S(slope),
              "held": bool(max(abs(v / mean - 1) for v in n3) < mp.mpf("0.01") and mp.mpf(-3) <= slope <= mp.mpf("-2.98"))}}
json.dump(out, open(os.path.splitext(os.path.abspath(__file__))[0] + ".out.json", "w"), indent=1, default=_mpf_strict_json_default)
print(json.dumps({k: ({kk: vv for kk, vv in v.items() if kk != "rows"} if isinstance(v, dict) else v) for k, v in out.items()}, indent=1, default=_mpf_strict_json_default))
