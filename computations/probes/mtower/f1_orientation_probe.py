"""M_tower F1: orientation options that the sign lemma leaves open (owner 2026-11-30: "signs follow from
chiral choice somewhere"; "keep toptions open and explore").

TowerRatioSign.lean proves that with a positive trace every telescoping ratio R_k >= 1, so with g
increasing the derived binding Sum g(R)[free] - Sum g(R)[atom] <= 0 for every word (all 8 chiral word
choices in f1_chiral_sign_probe.out.txt confirm it). The sign can only come from an orientation:

  Q0  as built        mass = Sum g(R_k)                      B = -Sum_bonds g(R_b)           (<= 0)
  Q1  ratio reversed  mass = Sum g(1/R_k)  (E_{k-1} over E_k; the conditional expectation read downward)
                                                            B = -Sum_bonds g(1/R_b)         (>= 0)
  Q2  f reversed      mass = -Sum g(R_k)   (the slot term as a mass DEFECT)
                                                            B = +Sum_bonds g(R_b)           (>= 0)
  Q3  log-odd         mass = Sum [g(R_k) - g(1/R_k)]/2 (the bar-odd part of g o exp, chirality-odd)
                                                            B = -Sum_bonds [g(R_b) - g(1/R_b)]/2 (<= 0)

Nothing is chosen. g = f - f(1), f = -Li_2^q(-.), live word (C0), no fitting; AME only as rank order.
Run from the repository root: python3 computations/probes/mtower/f1_orientation_probe.py
"""
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f1_derived_pair_probe as D  # noqa: E402

mp, P, M, X, s = D.mp, D.P, D.M, D.X, D.s
g = D.g
OPTS = {
    "Q0": lambda r: g(r),
    "Q1": lambda r: g(1 / r),
    "Q2": lambda r: -g(r),
    "Q3": lambda r: (g(r) - g(1 / r)) / 2,
}
BA_REF = {"2H": _NI.AME2020_BA_H2_MEV_3DP, "3H": _NI.AME2020_BA_H3_MEV, "3He": _NI.AME2020_BA_He3_MEV_3DP, "4He": _NI.AME2020_BA_He4_MEV_3DP, "6Li": _NI.AME2020_BA_Li6_MEV_3DP, "7Li": _NI.AME2020_BA_Li7_MEV_3DP,
          "8Be": _NI.AME2020_BA_Be8_MEV, "9Be": _NI.AME2020_BA_Be9_MEV_3DP, "10B": _NI.AME2020_BA_B10_MEV_3DP, "11B": _NI.AME2020_BA_B11_MEV_3DP, "12C": 7.680}


def main():
    print(f"q0 = {s(X.q, 15)}  dps = {mp.mp.dps}")
    print("bond constants (C0): R_pp = 3.005138306, R_pn = 3.9140896, R_nn = 5.620203731")
    for nm, r in (("pp", mp.mpf("3.005138306")), ("pn", mp.mpf("3.9140896")), ("nn", mp.mpf("5.620203731"))):
        print(f"  {nm}: g(R) = {s(g(r), 10)}   g(1/R) = {s(g(1 / r), 10)}")
    print()
    print(f"{'nuc':>4} " + " ".join(f"{o + ' B/A':>14}" for o in OPTS))
    BA = {o: {} for o in OPTS}
    for name, Z, N in P.NUCLEI[2:]:
        A = Z + N
        n = 3 * A
        Ra = D.R_pieces(D.word(Z, N, True), n)
        Rf = D.R_pieces(D.word(Z, N, False), n)
        for o, F in OPTS.items():
            BA[o][name] = (mp.fsum(F(r) for r in Rf) - mp.fsum(F(r) for r in Ra)) / A
        print(f"{name:>4} " + " ".join(f"{s(BA[o][name], 8):>14}" for o in OPTS))
    print()
    rb = {k: i for i, k in enumerate(sorted(BA_REF, key=BA_REF.get))}
    for o in OPTS:
        ra = {k: i for i, k in enumerate(sorted(BA[o], key=BA[o].get))}
        nn = len(ra)
        rho = 1 - mp.mpf(6) * sum((ra[k] - rb[k]) ** 2 for k in ra) / (nn * (nn * nn - 1))
        print(f"  {o}: all B>0 {all(v > 0 for v in BA[o].values())}  12C/4He {s(BA[o]['12C'] / BA[o]['4He'], 6)}"
              f"  Spearman (order only) {s(rho, 4)}")


if __name__ == "__main__":
    main()
