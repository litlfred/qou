"""D and C of the 2026-12-19 preregistration (docs/audits/hydrogen-spectral-algebra/
2026-12-19-all-four-attacks-preregistration.md, commit 8635fec919, before this run).
D: higher-order QED baseline on the NIST H I levels (comparison only).
C: the one-loop anomaly coefficient s in A40 (l >= 1) under the g-2 vertex readings.
Every formula and table value: CODATA 2022, Rev. Mod. Phys. 97, 025002, eqs. 28-64 and
Tables V-X (library/revmodphys97025002pdf/, sections 24-32). Units m_e c^2 = 1. mpmath only."""
import json, os, sys
import mpmath as mp
ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", ".."))
sys.path.insert(0, os.path.join(ROOT, "tools", "qou-substrate", "python"))
from qou_substrate.precision import set_compute_dps
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table (bean qou-q5pf)
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
set_compute_dps()
M = mp.mpf
LV = json.load(open(os.path.join(ROOT, "computations/data/nist-asd-h-i/levels-labelled.json")))["levels"]
LL = {"s": 0, "p": 1, "d": 2}
a = 1 / M("137.035999177")              # CODATA 2022
mN = M(_codata_value("proton-electron mass ratio"))                # m_p/m_e
mmu = M("206.7682827")                  # m_mu/m_e
lamC = M("386.15926744")                # reduced Compton wavelength, fm
rF = M("1.947")                         # Friar radius, fm (eq. 52)
mr = mN / (1 + mN); Mt = 1 + mN
z3, g, ln2, pi = mp.zeta(3), mp.euler, mp.log(2), mp.pi
a4 = mp.polylog(4, M(1) / 2)
q0 = M("1.1099785827513808075916690956107688798744991218736")
T = lambda d: {k: M(v) for k, v in d.items()}
# Tables, keyed (n, l, j2)
LNK0 = T({(1,0,1):"2.984128556",(2,0,1):"2.811769893",(3,0,1):"2.767663612",(4,0,1):"2.749811840",(6,0,1):"2.735664207",(8,0,1):"2.730267261",
          (2,1,1):"-0.030016709",(2,1,3):"-0.030016709",(4,1,1):"-0.041954895",(4,1,3):"-0.041954895",
          (4,2,3):"-0.006740939",(4,2,5):"-0.006740939",(6,2,5):"-0.008147204",(8,2,3):"-0.008785043",(8,2,5):"-0.008785043",(12,2,3):"-0.009342954",(12,2,5):"-0.009342954"})
GSE = T({(1,0,1):"-30.290240",(2,0,1):"-31.185150",(3,0,1):"-31.04770",(4,0,1):"-30.9120",(6,0,1):"-30.711",(8,0,1):"-30.606",
         (2,1,1):"-0.97350",(2,1,3):"-0.48650",(4,1,1):"-1.1640",(4,1,3):"-0.6090",
         (4,2,5):"0.03163",(6,2,5):"0.03417",(8,2,3):"0.007940",(8,2,5):"0.03484",(12,2,3):"0.009130",(12,2,5):"0.03512"})
GVP = T({(1,0,1):"-0.618724",(2,0,1):"-0.808872",(3,0,1):"-0.814530",(4,0,1):"-0.806579",(6,0,1):"-0.791450",(8,0,1):"-0.781197",
         (2,1,1):"-0.064006",(2,1,3):"-0.014132",(4,1,1):"-0.080007",(4,1,3):"-0.017666"})
PIGREC = T({(1,0,1):"9.720",(2,0,1):"14.899",(3,0,1):"15.242",(4,0,1):"15.115",(6,0,1):"14.8",(8,0,1):"14.7",(2,1,1):"1.5097",(2,1,3):"-2.1333"})
NS = T({1:"17.85567203",2:"12.03214158",3:"10.449809",4:"9.722413",6:"9.031832",8:"8.697639"}); NP = T({2:"0.003300635",4:"-0.000394332"})
B60 = T({(1,0,1):"-78.7",(2,0,1):"-63.6",(3,0,1):"-60.5",(4,0,1):"-58.9",(6,0,1):"-56.9",(8,0,1):"-55.9",(2,1,1):"-1.8",(2,1,3):"-1.8",(4,1,1):"-2.5",(4,1,3):"-2.5",
         (4,2,5):"0.178",(6,2,5):"0.207",(8,2,3):"0.245",(8,2,5):"0.221",(12,2,3):"0.259",(12,2,5):"0.235"})
B71S = T({1:"-116",2:"-100",3:"-94",4:"-91",6:"-88",8:"-86"})
def kap(l, j2): return -(l + 1) if j2 == 2 * l + 1 else l
def Hn(n): return mp.fsum(M(1) / i for i in range(1, n + 1))
def E(n, l, j2, rp, s=M(1), terms=None):
    k = kap(l, j2); d0 = 1 if l == 0 else 0; d1 = 1 if l == 1 else 0; dj = 1 if j2 == 1 else 0; key = (n, l, j2)
    out = {}
    dl = abs(k) - mp.sqrt(k * k - a * a)
    f = (1 + (a / (n - dl)) ** 2) ** M(-0.5)
    out["dirac_recoil"] = (f - 1) * mr - (f - 1) ** 2 * mr ** 2 / (2 * Mt) + (1 - d0) / (M(k) * (2 * l + 1)) * a ** 4 * mr ** 3 / (2 * n ** 3 * mN ** 2)
    lk = LNK0[key]; L = mp.log(a ** -2 / mr); La = mp.log(a ** -2); pre = a ** 4 / n ** 3 * mr ** 3
    an = (-2 * mp.log(M(2) / n) - 2 * Hn(n) - 2 + M(1) / n) if l == 0 else 1 / M(l * (l + 1) * (2 * l + 1))
    out["rel_recoil_S"] = mr ** 3 / mN * a ** 5 / (pi * n ** 3) * (M(1) / 3 * d0 * La - M(8) / 3 * lk - M(1) / 9 * d0 - M(7) / 3 * an
                          - 2 / (mN ** 2 - 1) * d0 * (mN ** 2 * mp.log(1 / mr) - mp.log(mN / mr)))
    tail = (4 * ln2 - M(7) / 2) * d0 + (3 - M(l * (l + 1)) / n ** 2) * 2 * (1 - d0) / M((2 * l - 1) * (2 * l + 1) * (2 * l + 3)) if l else (4 * ln2 - M(7) / 2)
    out["rel_recoil_R"] = a ** 6 / n ** 3 / mN * (tail + a * PIGREC.get(key, M(0)) / pi)
    A41 = M(4) / 3 * d0
    A40 = -M(4) / 3 * lk + M(10) / 9 * d0 - s * (1 - d0) / (mr * 2 * M(k) * (2 * l + 1))
    A50 = (M(139) / 32 - 2 * ln2) * pi * d0
    A61 = (4 * Hn(n) + M(28) / 3 * ln2 - 4 * mp.log(n) - M(601) / 180 - M(77) / (45 * n ** 2)) * d0 + M(n * n - 1) / n ** 2 * (M(2) / 15 + M(dj) / 3) * d1 \
          + (96 * n ** 2 - 32 * l * (l + 1)) * (1 - d0) / M(3 * n ** 2 * (2 * l - 1) * (2 * l) * (2 * l + 1) * (2 * l + 2) * (2 * l + 3)) if l else \
          (4 * Hn(n) + M(28) / 3 * ln2 - 4 * mp.log(n) - M(601) / 180 - M(77) / (45 * n ** 2))
    out["SE_leading"] = a / pi * pre * (A41 * L + A40 + a * A50)
    out["SE_higher"] = a / pi * pre * a ** 2 * (-d0 * L ** 2 + A61 * L + GSE[key])
    GR = (M(19) / 45 - pi ** 2 / 27 + (M(1) / 16 - 31 * pi ** 2 / 2880) * pi * a) * d0
    out["VP_leading"] = a / pi * pre * (-M(4) / 15 * d0 + a * 5 * pi / 48 * d0)
    out["VP_higher"] = a / pi * pre * a ** 2 * (-M(2) / 15 * d0 * L + GVP.get(key, M(0)) + GR)
    muvp = a / pi * a ** 4 / n ** 3 * (-M(4) / 15 * d0) * (1 / mmu) ** 2 * mr ** 3
    out["VP_mu_had"] = muvp * (1 + M("0.671"))
    psi = mp.digamma(n)
    b40 = (3 * pi ** 2 / 2 * ln2 - 10 * pi ** 2 / 27 - M(2179) / 648 - M(9) / 4 * z3) * d0 \
          + (pi ** 2 * ln2 / 2 - pi ** 2 / 12 - M(197) / 144 - 3 * z3 / 4) / mr * (1 - d0) / (M(k) * (2 * l + 1))
    b62 = M(16) / 9 * (M(71) / 60 - ln2 + psi + g - mp.log(n) - M(1) / n + M(1) / (4 * n ** 2)) * d0 + M(4) / 27 * M(n * n - 1) / n ** 2 * d1
    b61S = (M(413581) / 64800 + 4 * NS.get(n, M(0)) / 3 + 2027 * pi ** 2 / 864 - 616 * ln2 / 135 - 2 * pi ** 2 * ln2 / 3 + 40 * ln2 ** 2 / 9 + z3
            + (M(304) / 135 - 32 * ln2 / 9) * (M(3) / 4 + g + psi - mp.log(n) - M(1) / n + M(1) / (4 * n ** 2)) - M(43) / 36 + 709 * pi ** 2 / 3456) if l == 0 else M(0)
    b61P = (M(4) / 3 * NP.get(n, M(0)) + M(n * n - 1) / n ** 2 * (M(31) / 405 + M(dj) / 3 - M(8) / 27 * ln2)) * d1
    b72 = (-M(427) / 144 + M(4) / 3 * ln2) * pi * d0
    b71 = B71S[n] if l == 0 else (pi * (M(427) / 432 - M(4) / 9 * ln2) * (1 - M(1) / n ** 2) if l == 1 else M(0))
    G4 = B60[key] + a * (b72 * La ** 2 + b71 * La)
    out["two_photon"] = (a / pi) ** 2 * pre * (b40 + a * M("-21.55447") * d0 + a ** 2 * (-M(8) / 27 * d0 * L ** 3 + b62 * L ** 2 + (b61S + b61P) * L + G4))
    br = (-M(2179) / 648 - 10 * pi ** 2 / 27 + M(3) / 2 * pi ** 2 * ln2 - M(9) / 4 * z3)
    c40S = (-568 * a4 / 9 + 85 * mp.zeta(5) / 24 - 121 * pi ** 2 * z3 / 72 - M(84071) * z3 / 2304 - 71 * ln2 ** 4 / 27 - 239 * pi ** 2 * ln2 ** 2 / 135
            + 4787 * pi ** 2 * ln2 / 108 + 1591 * pi ** 4 / 3240 - 252251 * pi ** 2 / 9720 + M(679441) / 93312)
    c40L = (-100 * a4 / 3 + 215 * mp.zeta(5) / 24 - 83 * pi ** 2 * z3 / 72 - 139 * z3 / 18 - 25 * ln2 ** 4 / 18 + 25 * pi ** 2 * ln2 ** 2 / 18
            + 298 * pi ** 2 * ln2 / 9 + 239 * pi ** 4 / 2160 - 17101 * pi ** 2 / 810 - M(28259) / 5184)
    c40 = c40S * d0 + c40L / mr * (1 - d0) / (M(k) * (2 * l + 1))
    out["three_photon"] = (a / pi) ** 3 * pre * (c40 + a * M("-3.3") * d0 + a ** 2 * (-M(2) / 3 * br * d0 * L ** 2 + M(2) / 9 * M(n * n - 1) / n ** 2 * br * d1 * L))
    x = rp / lamC; r2 = M("1.068497") * rp
    nuc = M(2) / 3 * pre * x ** 2 * d0 - M(1) / 3 * a ** 5 / n ** 3 * mr ** 3 * (rF / lamC) ** 3 * d0
    nuc += a ** 6 / n ** 3 * mr ** 3 * x ** 2 * (-M(2) / 3 * (M(9) / (4 * n ** 2) - 3 - M(1) / n + 2 * g - mp.log(M(n) / 2) + psi + mp.log(mr * r2 / lamC * a)) * d0
                                            + M(1) / 6 * (1 - M(1) / n ** 2) * (1 if k == 1 else 0))
    nuc += M("0.393e3") / M("1.23558996e20") * d0 / n ** 3
    nuc += M(2) / 3 * a * a ** 5 / n ** 3 * mr ** 3 * x ** 2 * (4 * ln2 - 5) * d0
    out["nuclear"] = nuc
    out["rad_recoil"] = mr ** 3 / mN * a * a ** 5 / (pi ** 2 * n ** 3) * (6 * z3 - 2 * pi ** 2 * ln2 + 35 * pi ** 2 / 36 - M(448) / 27 + M(2) / 3 * pi * a * La ** 2) * d0
    out["nucleus_SE"] = 4 * a * a ** 4 / (3 * pi * n ** 3) * mr ** 3 / mN ** 2 * (mp.log(mN / (mr * a ** 2)) * d0 - lk)
    if terms is not None: return sum(out[t] for t in terms)
    return mp.fsum(out.values()), out
F2_TERMS = ["dirac_recoil", "SE_leading", "VP_leading"]
TEST = {(2,0,1),(3,0,1),(4,0,1),(6,0,1),(8,0,1),(4,1,1),(4,1,3),(8,2,3),(12,2,3),(4,2,5),(6,2,5),(8,2,5),(12,2,5)}
ref = [x for x in LV if x["n"] == 2 and x["l"] == "p" and x["j2"] == 1][0]
Dm, uD = M(ref["E"]), M(ref["unc"])
lev = [x for x in LV if (x["n"], LL.get(x["l"], 9), x["j2"]) in TEST]
assert len(lev) == len(TEST), len(lev)
def run(rp, s=M(1), terms=None):
    full = terms is None
    e = lambda n, l, j2: E(n, l, j2, rp, s)[0] if full else E(n, l, j2, rp, s, terms)
    E1 = e(1, 0, 1); Dp = e(2, 1, 1) - E1; rows = []
    for x in lev:
        n, l, j2 = x["n"], LL[x["l"]], x["j2"]
        Rp = (e(n, l, j2) - E1) / Dp; Rm = M(x["E"]) / Dm
        uR = Rm * mp.sqrt((M(x["unc"]) / M(x["E"])) ** 2 + (uD / Dm) ** 2)
        rows.append({"level": f"{n}{x['l']}{j2}/2", "l": l, "dev": Rm / Rp - 1, "sig": (Rm - Rp) / uR})
    return rows
mx = lambda rows, pick=lambda r: True: max(abs(r["dev"]) for r in rows if pick(r))
S = lambda v: mp.nstr(v, 5)
fmt = lambda rows: [{"level": r["level"], "dev": mp.nstr(r["dev"], 4), "sigma": mp.nstr(r["sig"], 3)} for r in rows]
F2 = run(M("0.84075"), terms=F2_TERMS)
D22, D06 = run(M("0.84075")), run(M("0.8768"))
f2, d22, d06 = mx(F2), mx(D22), mx(D06)
best = min(d22, d06)
out = {"n_test_levels": len(lev), "F2_on_test_set": S(f2),
       "D1": {"max_dev_r2022": S(d22), "max_dev_r2006": S(d06), "improvement_vs_F2": S(f2 / best), "held": bool(best < M("3e-11") and f2 / best >= 10)},
       "D2": {"held": bool(d06 < d22)},
       "rows_r2022": fmt(D22), "rows_r2006": fmt(D06)}
# term sizes at 1S and 2S relative to the 2P1/2-1S gap
_, t1 = E(1, 0, 1, M("0.84075")); _, t2 = E(2, 0, 1, M("0.84075")); gap = E(2, 1, 1, M("0.84075"))[0] - E(1, 0, 1, M("0.84075"))[0]
out["term_size_1S_over_gap"] = {k: S(v / gap) for k, v in t1.items()}
out["term_size_2S_over_gap"] = {k: S(v / gap) for k, v in t2.items()}
rp_best = M("0.8768") if d06 < d22 else M("0.84075")
C = {}
pl = lambda r: r["l"] >= 1
for name, s in [("+1 per-cup q=1", M(1)), ("[2]_q0^2/4 per-cup q0", (q0 + 1 / q0) ** 2 / 4), ("-1/2 Markov vs tree", M(-1) / 2), ("-1 spin-1/2 vs tree", M(-1)), ("0 no anomaly", M(0))]:
    C[name] = mx(run(rp_best, s), pl)
c1 = C["+1 per-cup q=1"]
out["C"] = {"radius_used_fm": S(rp_best), "max_dev_P_D_levels": {k: S(v) for k, v in C.items()},
            "C1_held": bool(all(C[k] > 10 * c1 for k in ["-1/2 Markov vs tree", "-1 spin-1/2 vs tree", "0 no anomaly"]) and c1 == min(C.values())),
            "C2": ("undecided" if abs(C["[2]_q0^2/4 per-cup q0"] - c1) < best else ("held" if c1 <= C["[2]_q0^2/4 per-cup q0"] else "failed"))}
json.dump(out, open(os.path.splitext(os.path.abspath(__file__))[0] + ".out.json", "w"), indent=1, default=_mpf_strict_json_default)
print(json.dumps({k: v for k, v in out.items() if not k.startswith("rows")}, indent=1, default=_mpf_strict_json_default))
