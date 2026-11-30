"""F6b: framed (ribbon) mass (owner 2026-11-30: "explore Framed (ribbon) mass w/ others as backup").

Ribbon value of colour k with blackboard framing: J^fr_k(x) = [2]^(kn) W_k(x) (no writhe correction),
= Sum_beta c_beta theta_k^wr(beta) J_k(beta), theta_k = q^(k(k+1)) (inverse of the framing factor
b_k = q^-(k(k+1)) measured in f6b_colour_tower_probe). Symmetries tested:
  conjugation (exact: trace), framed Markov move x -> x s_n^(+-1) with compensating twist theta_k^(-+1)
  (exact by construction of b_k), plain S+- (NOT a symmetry: factor theta_k^(+-1)).
Bonds: single-crossing bond l = a s + b s^-1 (a + b = 1, sign-weighted lift) between pieces gives, by the
connected-sum lemma plus additivity of the writhe,
  J^fr_k(A . l . B) = J^fr_k(A) J^fr_k(B) / [k+1] * beta_k(l),  beta_k(l) = a theta_k + b theta_k^-1,
checked directly below. So pp (s): theta_k, nn (s^-1): theta_k^-1, pn: the weighted mean: bonds are SEEN.
Colour tower Sum_k f(J^fr_k / J^fr_(k-1)) per nucleon and the binding sign, K = 1..KMAX.
Free-nucleus convention: the "free" rows are the original DISJOINT UNION (one tower on prod J), which the
F2b correction superseded; they are kept and labelled. The "(sep -atom)/A" rows use SEPARATE nucleon
towers, Z S_p + N S_n (F11 consistency audit I9, 2026-11-30).

Run from the repository root:
    python3 computations/probes/mtower/f6b_framed_mass_probe.py [KMAX]
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f3_presentation_invariance_probe as F  # noqa: E402
import f6b_colored_trace_probe as C  # noqa: E402
import f6b_growth_probe as G  # noqa: E402

mp, X, M = F.mp, F.X, F.M
q, h = X.q, X.h
ONE, ZERO = mp.mpf(1), mp.mpf(0)
f = M.tower_term_li2q
KMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 4
EN = G.Engine(q)


def e(v, d=16):
    return mp.nstr(v, d)


def theta(k):
    return q ** (k * (k + 1))


def qint(k):
    return (q ** k - q ** (-k)) / h


def Jfr(terms, n, k):
    a = (q + 1 / q) ** k
    return mp.fsum(c * a ** n * EN.W(w, n, k) for c, w in terms)


def main():
    print(f"q0 = {e(q, 25)}  dps = {mp.mp.dps}  KMAX = {KMAX}")
    print("\n== symmetry checks on p, colours 1..3 ==")
    Tp = C.lift(M.atom_braid_word_3A(1, 0, q=q))
    for k in (1, 2, 3):
        v = Jfr(Tp, 3, k)
        vc = Jfr([(c, [(1, 1)] + w + [(1, -1)]) for c, w in Tp], 3, k)
        vp = Jfr([(c, w + [(2, 1)]) for c, w in Tp], 4, k)
        vm = Jfr([(c, w + [(2, -1)]) for c, w in Tp], 4, k)
        print(f"  k = {k}: J^fr = {e(v):>20}  conj {mp.nstr(abs(vc - v), 3)}  "
              f"framed S+ {mp.nstr(abs(vp / theta(k) - v), 3)}  framed S- {mp.nstr(abs(vm * theta(k) - v), 3)}  "
              f"plain S+ ratio {e(vp / v, 10)} (= theta_k {e(theta(k), 10)})")

    print("\n== bond lemma: J^fr(A . l . B) = J^fr(A) J^fr(B) beta_k(l)/[k+1] (A, B 2-braids, l on the shared pair) ==")
    A = [(ONE, [(0, 1)] * 3)]
    Bw = [(ONE, [(2, -1), (2, 1), (2, -1), (2, -1)])]
    Bsh = [(ONE, [(0, -1), (0, 1), (0, -1), (0, -1)])]
    pnw = M.atom_braid_word_3A(1, 1, q=q, include_inter=True)
    lpn = [L for L in pnw if L[2] == 2][0]
    for k in (1, 2):
        for nm, (c, d) in (("pp s", (ONE, ZERO)), ("nn s^-1", (ONE, -h)), ("pn", lpn[:2])):
            lt = C.lift([(c, d, 1)])
            full = [(ca * cl * cb, wa + wl + wb) for ca, wa in A for cl, wl in lt for cb, wb in Bw]
            a_ = 1 + d / h; b_ = -d / h
            beta = a_ * theta(k) + b_ / theta(k)
            lhs = Jfr(full, 4, k)
            rhs = Jfr(A, 2, k) * Jfr(Bsh, 2, k) * beta / qint(k + 1)
            print(f"  k = {k} {nm:<8} beta_k = {e(beta, 14):>18}  lhs {e(lhs, 16):>20}  dev {mp.nstr(abs(lhs - rhs), 3)}")

    # nuclei
    print(f"\n== colour tower on the framed mass, nuclei via the bond lemma (exact), K = 1..{KMAX} ==")
    Jp = [ONE] + [Jfr(Tp, 3, k) for k in range(1, KMAX + 1)]
    Jn = [ONE] + [Jfr(C.lift(M.atom_braid_word_3A(0, 1, q=q)), 3, k) for k in range(1, KMAX + 1)]
    for k in range(1, KMAX + 1):
        print(f"  k = {k}: J^fr(p) = {e(Jp[k], 18):>24}  J^fr(n) = {e(Jn[k], 18):>24}  "
              f"ratios p {e(Jp[k] / Jp[k - 1], 12)}  n {e(Jn[k] / Jn[k - 1], 12)}")
    print(f"  {'nuc':>4} {'tag':>4} | " + " ".join(f"{'S_' + str(k) + '/A':>14}" for k in range(1, KMAX + 1)) + "   bonds")
    SEP = {}
    for nm, Z, N in (("p", 1, 0), ("n", 0, 1), ("2H", 1, 1), ("4He", 2, 2), ("12C", 6, 6)):
        A_ = Z + N
        w = M.atom_braid_word_3A(Z, N, q=q, include_inter=True)
        bonds = [(c, d) for c, d, g in w if g % 3 == 2]
        assert len(bonds) == A_ - 1
        res = {}
        for tag in ("atom", "free"):
            Jk = [ONE]
            for k in range(1, KMAX + 1):
                v = Jp[k] ** Z * Jn[k] ** N
                if tag == "atom":
                    for c, d in bonds:
                        v *= ((1 + d / h) * theta(k) + (-d / h) / theta(k)) / qint(k + 1)
                Jk.append(v)
            S = []; tot = ZERO
            for k in range(1, KMAX + 1):
                tot += f(Jk[k] / Jk[k - 1]); S.append(tot)
            res[tag] = S
            bl = "".join("+" if abs(d) < 1e-30 else ("-" if abs(d + h) < mp.mpf(10) ** -30 else "a") for c, d in bonds) if tag == "atom" else ""
            print(f"  {nm:>4} {tag:>4} | " + " ".join(f"{e(v / A_, 10):>14}" for v in S) + f"   {bl}")
        if A_ == 1:
            SEP[nm] = res["atom"]
        if A_ > 1:
            print(f"  {nm:>4} (free-atom)/A | " + " ".join(f"{e((b - a) / A_, 10):>14}" for a, b in zip(res['atom'], res['free']))
                  + "   SUPERSEDED: free = disjoint union (one tower on prod J)")
            sep = [Z * a + N * b for a, b in zip(SEP["p"], SEP["n"])]
            print(f"  {nm:>4} (sep -atom)/A | " + " ".join(f"{e((b - a) / A_, 10):>14}" for a, b in zip(res['atom'], sep))
                  + "   free = SEPARATE nucleon towers (F2b correction; F11 audit I9)")


if __name__ == "__main__":
    main()
