"""Front F10h (epic qou-mfx2, PR #10489): the per-colour fidelity chart R^_k (owner "1\\n2", 2026-11-30).

Pre-registered (sent to the lead before computing; no fitting; AME diagnostic only):
  Markov state omega^_k = J_k/[k+1]^n (link chart). R^_k(y) = omega^_k(y^+ y)/omega^_k(y)^2 >= 1 (CS, F10e);
  only 1/R^_k in (0, 1] is forced. omega^ is multiplicative over connected-sum pieces, so g is applied per
  piece. S(Y) = Sum_(k<=K) g(1/R^_k(Y)), g = f - f(1), f = -Li_2^q(-.). b(Y) = S(Y) - S(bond.Y).
  Nuclei as F11b (cells P and G, production nucleon order), B in MeV with the multiplier 0.78233340931 = Q_beta(n) (CAL-2 proxy; not E_0 = m_e/(q0(q0-1)) ~ 4.19 MeV). K = 1..4.
  Prediction: S <= 0 on every piece. Sign of b: no prediction.

Base ring (lead cross-feed, 2026-11-30: "categorical R" = the commutative ground ring, QouUniversalInput R).
At (Z/13, q = 4) the inputs q, q - 1, q^2 + 1 are units but [3]_q = 0, so [k+1]^-1 is NOT in the base ring.
  - tau(P_k) = [k+1]/[2]^k: divides only by [2] = q^-1 (q^2+1), a unit: in R.
  - J~_k = J_k/[k+1] (F11b), omega^_k = J_k/[k+1]^n and the ladder ratio r~_k = J_k [k]/(J_(k-1) [k+1]) need [k+1]^-1.
  - the fidelity R^_k = [k+1]^n J_k(x^+ x)/J_k(x)^2 has [k+1] only in the NUMERATOR: it needs J_k(x)^-1 only
    (any ratio does), not [k+1]^-1. So the CS-forced chart is also the one compatible with the base ring.
  - f's coefficients 1/(n [n]_q) are outside R too; f enters only after the comparison map (def:mass-identity).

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
    print(f"q0 = {e(B.q, 25)}  dps = {mp.mp.dps}  KMAX = {KMAX}  Q_beta(n) = {E0} MeV [CAL-2 proxy; F11b names it E0]  (Markov state J_k/[k+1]^n)")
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

    print("\n== nuclei: B = Sum_(i>=2) b(Y_i); MeV with Q_beta(n); AME diagnostic only ==")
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
