"""Front F10h (epic qou-mfx2, PR #10489): the per-colour fidelity chart R^_k (owner "1\\n2", 2026-11-30).

Pre-registered (sent to the lead before computing; no fitting; AME diagnostic only):
  Markov state omega^_k = J_k/[k+1]^n (link chart). R^_k(y) = omega^_k(y^+ y)/omega^_k(y)^2 >= 1 (CS, F10e);
  only 1/R^_k in (0, 1] is forced. omega^ is multiplicative over connected-sum pieces, so g is applied per
  piece. S(Y) = Sum_(k<=K) g(1/R^_k(Y)), g = f - f(1), f = -Li_2^q(-.). b(Y) = S(Y) - S(bond.Y).
  Nuclei as F11b (cells P and G, production nucleon order), B in MeV with E0. K = 1..4.
  Prediction: S <= 0 on every piece. Sign of b: no prediction.

Run from the repository root:
    python3 computations/probes/mtower/f10h_fidelity_chart_probe.py
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f11b_derived_form_probe as B  # noqa: E402

mp, X, F2C = B.mp, B.X, B.F2C
g, E0, AME = B.g, B.E0, B.AME
KMAX = 4


def e(v, d=10):
    return mp.nstr(v, d)


def Rhat(w):
    n = X.strands(X.shift(w)[0])
    pw = X.dag(w) + w
    out = []
    for k in range(1, KMAX + 1):
        nk = B.br(k + 1) ** n
        a = B.Jw(w, k, n) / nk
        b = B.Jw(pw, k, n) / nk
        out.append(b / a ** 2)
    return out


def main():
    print(f"q0 = {e(B.q, 25)}  dps = {mp.mp.dps}  KMAX = {KMAX}  E0 = {E0} MeV  (Markov state J_k/[k+1]^n)")
    pieces = {"p": B.WP, "n": B.WN, "G": B.WG,
              "bond.p": B.bond(0) + B.shifted(B.WP, 1), "bond.n": B.bond(0) + B.shifted(B.WN, 1),
              "bond.G": B.bond(0) + B.shifted(B.WG, 1)}
    R, S = {}, {}
    print("\n== R^_k per piece, and S(Y) = cumulative Sum_k g(1/R^_k) ==")
    for nm, w in pieces.items():
        R[nm] = Rhat(w)
        tot, cum = mp.mpf(0), []
        for r in R[nm]:
            tot += g(1 / r); cum.append(tot)
        S[nm] = cum
        print(f"  {nm:>7}: R^_k = " + " ".join(e(r, 8) for r in R[nm]) + "   S = " + " ".join(e(v, 8) for v in cum))
    allneg = all(v <= 0 for c in S.values() for v in c)
    print(f"  S <= 0 on every piece and K: {allneg}")
    raises = all(R["bond." + Y][k] >= R[Y][k] for Y in ("p", "n", "G") for k in range(KMAX))
    print(f"  bond raises every R^_k (premise of F11 orientation_tension): {raises}")
    for Y in ("p", "n", "G"):
        print(f"    R^(bond.{Y})/R^({Y}) = " + " ".join(e(R['bond.' + Y][k] / R[Y][k], 8) for k in range(KMAX)))

    print("\n== per-bond binding b(Y) = S(Y) - S(bond.Y), K = 1..4 ==")
    for Y in ("p", "n", "G"):
        print(f"  b({Y}) = " + " ".join(e(a - c, 10) for a, c in zip(S[Y], S["bond." + Y])))

    print("\n== nuclei: B = Sum_(i>=2) b(Y_i); MeV with E0; AME diagnostic only ==")
    print("| nucleus | cell | B (MeV) at K = 1..4 | B/A at K=4 | nucleon mass Sum S(Y_i) at K=4 | AME B |")
    print("|---|---|---|---|---|---|")
    for nm, Z, N in (("2H", 1, 1), ("3H", 1, 2), ("3He", 2, 1), ("4He", 2, 2), ("12C", 6, 6)):
        A = Z + N
        order = F2C.flavours(Z, N)
        for cell in ("P", "G"):
            Bk = [mp.mpf(0)] * KMAX
            for Y in order[1:]:
                YY = "G" if cell == "G" else Y
                Bk = [s + a - c for s, a, c in zip(Bk, S[YY], S["bond." + YY])]
            mass = mp.fsum(S["G" if cell == "G" else Y][-1] for Y in order)
            print(f"| {nm} | {cell} | " + " ".join(e(v * E0, 8) for v in Bk)
                  + f" | {e(Bk[-1] * E0 / A, 8)} | {e(mass * E0, 8)} | {AME[nm]} |")


if __name__ == "__main__":
    main()
