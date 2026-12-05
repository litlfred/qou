"""M_tower F1 follow-up: pair-term options side by side (owner 2026-11-30: "keep toptions open and explore").

Owner rulings in play: "Ursell-connected" (F1 card), "Combine" (connected principle, moments from the
ordered word, F2b) and "No pair term" (F2b card). Nothing is chosen here; every option is computed on
the same slots, same f = -Li_2^q(-|.|), same convention-D z, no fitting.

  O1 code      |prod V| + sum f(V_i)        + z^2 sum_{i<j} f(V_iV_j)     (mass_from_tower_safe, full)
  O2 conn      |prod V| + sum g(V_i)        + z^2 sum_{i<j} u_ij          (TowerUrsellConnected.towerConn)
  O3 nopair    |prod V| + sum g(V_i)                                       (towerConn with w = 0)
  O4 conn+J    O2 with g(V_i) -> t+ g(|lam+|) + t- g(|lam-|)               (G3 eigenvalue split, abs)
  O5 nopair+J  O3 with the same split
g = f - f(1), u_ij = g(V_iV_j) - g(V_i) - g(V_j). B = T_free - T_atom.

Reported per option: B/A in tower units for A = 2..12; the ratio B/A(12C)/B/A(4He) (growth with A,
descriptive only); the increment of T when one identity slot is appended to the 4He atom (Lean:
tower_cons_one / towerConn_cons_one); Spearman rank of B/A against AME2020 B/A (ordering only, no
value of AME enters any option).
Run from the repository root: python3 computations/probes/mtower/f1_pair_options_probe.py
"""
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(Path(__file__).resolve().parent))
import f1_qbase_jensen_vacuum_probe as P  # noqa: E402  (slots, f, t+, z at COMPUTE_DPS)

mp, z, q, qi, tp, tm, f, F1 = P.mp, P.z, P.q, P.qi, P.tp, P.tm, P.f, P.F1
s = P.s


def g(x):
    return f(abs(x)) - F1


def tower(ab, opt):
    V = [z * a + b for a, b in ab]
    n = len(V)
    prod = abs(mp.fprod(V))
    if opt == "O1":
        return (prod + mp.fsum(f(abs(v)) for v in V)
                + z ** 2 * mp.fsum(f(abs(V[i] * V[j])) for i in range(n) for j in range(i + 1, n)))
    if opt in ("O4", "O5"):
        single = mp.fsum(tp * g(a * q + b) + tm * g(b - a * qi) for a, b in ab)
    else:
        single = mp.fsum(g(v) for v in V)
    if opt in ("O3", "O5"):
        return prod + single
    pair = mp.fsum(g(V[i] * V[j]) - g(V[i]) - g(V[j]) for i in range(n) for j in range(i + 1, n))
    return prod + single + z ** 2 * pair


BA_REF = {"2H": _NI.AME2020_BA_H2_MEV_3DP, "3H": _NI.AME2020_BA_H3_MEV, "3He": _NI.AME2020_BA_He3_MEV_3DP, "4He": _NI.AME2020_BA_He4_MEV_3DP, "6Li": _NI.AME2020_BA_Li6_MEV_3DP, "7Li": _NI.AME2020_BA_Li7_MEV_3DP,
          "8Be": _NI.AME2020_BA_Be8_MEV, "9Be": _NI.AME2020_BA_Be9_MEV_3DP, "10B": _NI.AME2020_BA_B10_MEV_3DP, "11B": _NI.AME2020_BA_B11_MEV_3DP, "12C": 7.680}  # AME2020, ordering only


def spearman(a, b):
    ra = {k: i for i, k in enumerate(sorted(a, key=a.get))}
    rb = {k: i for i, k in enumerate(sorted(b, key=b.get))}
    n = len(a)
    return 1 - mp.mpf(6) * sum((ra[k] - rb[k]) ** 2 for k in a) / (n * (n * n - 1))


def main():
    opts = ["O1", "O2", "O3", "O4", "O5"]
    names = {"O1": "code all-pairs", "O2": "Ursell-connected", "O3": "no pair term",
             "O4": "connected + Jensen split", "O5": "no pair + Jensen split"}
    print(f"q0 = {s(q, 15)}  z = {s(z, 15)}  f(1) = {s(F1, 15)}  dps = {mp.mp.dps}")
    print("B/A in tower units (multiply by E0 for MeV; E0 is a CAL constant and is not used here)")
    print(f"{'nuc':>4} {'A':>2} " + " ".join(f"{o:>14}" for o in opts))
    BA = {o: {} for o in opts}
    for name, Z, N in P.NUCLEI[2:]:
        A = Z + N
        ab_a, ab_f = P.slots(Z, N, True), P.slots(Z, N, False)
        row = []
        for o in opts:
            b = (tower(ab_f, o) - tower(ab_a, o)) / A
            BA[o][name] = b
            row.append(b)
        print(f"{name:>4} {A:>2} " + " ".join(f"{s(b, 9):>14}" for b in row))
    print()
    ab4 = P.slots(2, 2, True)
    print(f"{'option':>4} {'name':>26} {'B/A 12C / 4He':>14} {'dT(+1 identity slot, 4He)':>26} {'Spearman vs AME':>16}")
    for o in opts:
        growth = BA[o]["12C"] / BA[o]["4He"]
        dT = tower([(mp.mpf(0), mp.mpf(1))] + ab4, o) - tower(ab4, o)
        rho = spearman({k: float(v) for k, v in BA[o].items()}, BA_REF)
        print(f"{o:>6} {names[o]:>26} {s(growth, 8):>14} {s(dT, 10):>26} {s(rho, 4):>16}")
    print()
    print("Lean cross-checks (TowerUrsellConnected.lean): dT for O1 must equal f(1) + z^2 sum f(|V_i|);")
    V4 = [z * a + b for a, b in ab4]
    print(f"  f(1) + z^2 sum f(|V_i|) on 4He = {s(F1 + z ** 2 * mp.fsum(f(abs(v)) for v in V4), 10)}")
    print("  dT for O2..O5 must be 0 (towerConn_cons_one; the Jensen split of an identity slot is g(1) = 0).")


if __name__ == "__main__":
    main()
