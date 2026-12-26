"""Front F17: relax the orientation (feed f the fidelity R^ instead of 1/R^) and rerun the cluster ratio test.

Pre-registered in briefs/f17_relaxation_register.md (committed before this file). Probe only.

Inputs: the R^_k values already on main in f3d_cluster_kappa_probe.out.txt (F7 fusion engine, 90 dps, printed to 15
significant digits). Parsed as decimal strings into mpmath (dps 90); no float64 anywhere. q0 is F6b's (70 digits).

Cells (B = binding under the cluster baseline, colour k = 1 for whole words; w_1 = 1):
  C0  (current S):  B = f(1/Pi R_Y) - f(1/R_W)      binds iff kappa = Pi R_Y / R_W < 1
  CD  (current D):  B = f(1/R_W) - f(1/Pi R_Y)      binds iff kappa > 1
  H17 (primary):    B = f(R_W) - f(Pi R_Y)          binds iff kappa < 1 (stretch sign kept)
  C*D:              B = f(Pi R_Y) - f(R_W)          binds iff kappa > 1 (compression sign)

Run from the repository root:  python3 computations/probes/mtower/f17_orientation_relax_probe.py
"""
import re
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.argv = sys.argv[:1] + ["1"]
sys.path.insert(0, str(Path(__file__).resolve().parents[3] / "computations" / "substrate"))  # registry
from codata_constants import (AME_B_DEUTERON_MEV_VALIDATION, AME_B_TRITIUM_MEV_VALIDATION,  # noqa: E402
                              AME_B_HE3_MEV_VALIDATION, AME_B_HE4_MEV_VALIDATION)
import f6b_colour_tower_probe as T  # noqa: E402  (q0, h)
from mpmath import mp  # noqa: E402

with mp.workdps(max(90, mp.dps)):
    q = mp.mpf(mp.nstr(T.q, 70))
    h = q - 1 / q
    QB = mp.mpf("0.78233")
AME = {"2H": AME_B_DEUTERON_MEV_VALIDATION, "3H": AME_B_TRITIUM_MEV_VALIDATION, "3He": AME_B_HE3_MEV_VALIDATION, "4He": AME_B_HE4_MEV_VALIDATION}  # registry, AME2020
PIECES = {"2H": "pn", "3H": "pnn", "3He": "ppn", "4He": "ppnn"}


def f(x):
    """f(x) = h Sum_m ln(1 + x q^{-(2m+1)}); the product converges for every x > 0."""
    tot, t, step = mp.mpf(0), x / q, q ** -2
    while True:
        term = mp.log1p(t)
        tot += term
        if term < mp.mpf(10) ** -88:
            return h * tot
        t *= step


def br(m):
    return (q ** m - q ** -m) / h


def w(k):
    return br(k + 1) / br(2) ** k


def parse():
    txt = (HERE / "f3d_cluster_kappa_probe.out.txt").read_text()
    R = {}
    for name, k, val in re.findall(r"^\s+(\S+) \(n=\d+\) k=(\d+): R\^ = ([0-9.e+-]+)", txt, re.M):
        R[(name, int(k))] = mp.mpf(val)
    return R


def cells(RW, RY):
    kap = RY / RW
    return kap, {
        "C0 (S, 1/R)": f(1 / RY) - f(1 / RW),
        "CD (D, 1/R)": f(1 / RW) - f(1 / RY),
        "H17 (S, R)": f(RW) - f(RY),
        "C*D (D, R)": f(RY) - f(RW),
    }


def main():
    with mp.workdps(max(90, mp.dps)):
        _run_main()


def _run_main():
    R = parse()
    print(f"q0 = {mp.nstr(q, 25)}  h = {mp.nstr(h, 20)}  f(1) = {mp.nstr(f(mp.mpf(1)), 15)}")
    # asymptote check: f(x) ~ h (ln x)^2 / (4 ln q) + O(ln x)
    for x in (mp.mpf(10), mp.mpf(1000), mp.mpf(10) ** 6):
        print(f"  f({mp.nstr(x, 3)}) = {mp.nstr(f(x), 10)}   h ln^2 x/(4 ln q) = {mp.nstr(h * mp.log(x) ** 2 / (4 * mp.log(q)), 10)}")
    nuc = {"p": R[("p", 1)], "n": R[("n", 1)]}
    res = {}
    print("\n## Whole-nucleus words, colour k = 1 (w_1 = 1)\n")
    print("| nucleus | coupler | R_W | Pi R_Y | kappa_1 | C0 (S,1/R) | CD (D,1/R) | H17 (S,R) | C*D (D,R) |")
    print("|---|---|---|---|---|---|---|---|---|")
    for cpl in ("T1", "T2", "R33-chain"):
        for N in ("2H", "3H", "3He", "4He"):
            RW = R[(f"{N}.{cpl}", 1)]
            RY = mp.fprod(nuc[c] for c in PIECES[N])
            kap, B = cells(RW, RY)
            res[(cpl, N)] = B
            print(f"| {N} | {cpl} | {mp.nstr(RW, 10)} | {mp.nstr(RY, 10)} | {mp.nstr(kap, 8)} | "
                  + " | ".join(mp.nstr(B[c], 8) for c in B) + " |")
    print("\n## Ratio test (K = 1), AME 3.81 / 3.47 / 12.72; PASS iff 2H binds and each ratio within factor 2\n")
    print("| cell | coupler | B(2H) | 3H/2H | 3He/2H | 4He/2H | B(4He) x Q_beta (MeV) | verdict |")
    print("|---|---|---|---|---|---|---|---|")
    tgt = {"3H": mp.mpf("3.81"), "3He": mp.mpf("3.47"), "4He": mp.mpf("12.72")}
    for cell in ("C0 (S, 1/R)", "CD (D, 1/R)", "H17 (S, R)", "C*D (D, R)"):
        for cpl in ("T1", "T2", "R33-chain"):
            b2 = res[(cpl, "2H")][cell]
            rat = {N: res[(cpl, N)][cell] / b2 for N in tgt}
            binds_all = all(res[(cpl, N)][cell] > 0 for N in PIECES)
            ok = b2 > 0 and all(tgt[N] / 2 <= rat[N] <= 2 * tgt[N] for N in tgt)
            v = "PASS" if ok else ("FAIL (2H anti-binds)" if b2 <= 0 else
                                   "FAIL" + ("" if binds_all else " (a nucleus anti-binds)"))
            print(f"| {cell} | {cpl} | {mp.nstr(b2, 6)} | " + " | ".join(mp.nstr(rat[N], 5) for N in tgt)
                  + f" | {mp.nstr(res[(cpl, '4He')][cell] * QB, 5)} | {v} |")
    print("\n## 2H truncation check (pair words, k = 1..4): partial sums Sum_{k<=K} w_k B_k\n")
    print("| pair word | K | kappa_K | C0 partial | H17 partial | C*D partial |")
    print("|---|---|---|---|---|---|")
    for word in ("pn.R33^2", "pn.R33"):
        s = {"C0 (S, 1/R)": 0, "H17 (S, R)": 0, "C*D (D, R)": 0}
        for k in range(1, 5):
            RY = R[("p", k)] * R[("n", k)]
            kap, B = cells(R[(word, k)], RY)
            for c in s:
                s[c] += w(k) * B[c]
            print(f"| {word} | {k} | {mp.nstr(kap, 8)} | " + " | ".join(mp.nstr(s[c], 8) for c in s) + " |")
    print("\n## Cap check: the no-go's cap U = Sum_Y-product bound vs H17 binding (k = 1)\n")
    for N in PIECES:
        RY = mp.fprod(nuc[c] for c in PIECES[N])
        print(f"  {N}: S-cap f(1/Pi R_Y) = {mp.nstr(f(1 / RY), 8)}   baseline f(Pi R_Y) under H17 = {mp.nstr(f(RY), 8)}")


if __name__ == "__main__":
    main()
