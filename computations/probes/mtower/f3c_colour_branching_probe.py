"""F3c: E_k as colour branching (Wenzl/Bratteli) -> closed colour forms of every R_k, A <= 12.

Owner ruling 2026-11-30 ("Both, in parallel"): write E_k in q-invariant colour characters.

Branching rule (from tau(y x) = tau(y E x), y in H_{k-1}, multiplicity-free restriction, GT basis):
    rho_mu(E_{k-1} x) = Sum_{lambda > mu} (w_lambda / w_mu) [rho_lambda(x)]_{mu mu},
w_mu = s_mu(1,q^2)/(q^2+1)^|mu| (corpus Lean OcneanuWeightWenzl), [.]_{mu mu} the diagonal
GT block. Every nucleus word is a product of 3-strand nucleon pieces and 2-strand bond pieces,
and the R-list factorises over pieces, so for a 3-strand piece with colour matrices
a = rho_(3)(x) (1x1), B = rho_(2,1)(x) (2x2, GT basis: s0 = diag(q, -1/q)):
    N_3 = w3 a^2 + w21 ||B||^2
    N_2 = w2 u^2 + w11 v^2,   u = (w3 a + w21 B_11)/w2,   v = (w21 B_22)/w11
    N_1 = tau(x)^2 = (w3 a + w21 tr B)^2,     R_2 = N_2/N_1, R_3 = N_3/N_2,
and for a 2-strand piece with colour eigenvalues l+, l-:  1/R = (w2 l+ + w11 l-)^2/(w2 l+^2 + w11 l-^2).
Checked against the algebraic R-lists (R_factored) for p, n and all 11 nuclei, atom and free.

Run from the repository root:
    python3 computations/probes/mtower/f3c_colour_branching_probe.py
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import f3b_slot_sum_variants_probe as G  # noqa: E402
import f3c_colour_characters_probe as C  # noqa: E402

mp, X, M = G.mp, G.X, G.M
q, h = X.q, X.h
f1 = G.f(mp.mpf(1))
g = lambda x: G.f(x) - f1
w3, w21, w2, w11 = C.wt((3,)), C.wt((2, 1)), C.wt((2,)), C.wt((1, 1))
S0, S1 = C.rep21()


def colour_R3(word):
    """Closed colour form of the local R-list of a 3-strand piece."""
    a = mp.mpf(1); B = mp.eye(2)
    for c, d, gi in word:
        a = a * (c * q + d)
        B = B * (c * (S0 if gi == 0 else S1) + d * mp.eye(2))
    N3 = w3 * a ** 2 + w21 * C.hs2(B)
    u = (w3 * a + w21 * B[0, 0]) / w2
    v = (w21 * B[1, 1]) / w11
    N2 = w2 * u ** 2 + w11 * v ** 2
    N1 = (w3 * a + w21 * (B[0, 0] + B[1, 1])) ** 2
    return [mp.mpf(1), N2 / N1, N3 / N2], dict(chi3=a, chi21=B[0, 0] + B[1, 1])


def colour_R2(word):
    lp = mp.mpf(1); lm = mp.mpf(1)
    for c, d, _ in word:
        lp *= c * q + d; lm *= d - c / q
    return [mp.mpf(1), (w2 * lp ** 2 + w11 * lm ** 2) / (w2 * lp + w11 * lm) ** 2]


def colour_Rlist(word, n):
    R = [mp.mpf(1)] * n
    for p in X.pieces(word):
        s, m = X.shift(p)
        k = X.strands(s)
        Rl = colour_R3(s)[0] if k == 3 else colour_R2(s)
        for j in range(2, k + 1):
            R[m + j - 1] = Rl[j - 1]
    return R


def main():
    print(f"dps = {mp.mp.dps}; weights w3 {mp.nstr(w3, 12)} w21 {mp.nstr(w21, 12)} w2 {mp.nstr(w2, 12)} w11 {mp.nstr(w11, 12)}")
    worst = mp.mpf(0)
    print("| nucleus | max|R_colour - R_algebra| (atom, free) | Sum g(1/R) atom (colour form) |")
    print("|---|---|---|")
    for nm, Z_, N_ in [("p", 1, 0), ("n", 0, 1)] + list(X.NUCLEI):
        n = 3 * (Z_ + N_)
        d = []
        for inter in (True, False):
            w = M.atom_braid_word_3A(Z_, N_, q=q, include_inter=inter)
            Rc, Ra = colour_Rlist(w, n), G.R_factored(w, n)
            d.append(max(abs(a - b) for a, b in zip(Rc, Ra)))
            if inter:
                sg = mp.fsum(g(1 / r) for r in Rc)
        worst = max(worst, *d)
        print(f"| {nm} | {mp.nstr(d[0], 3)}, {mp.nstr(d[1], 3)} | {mp.nstr(sg, 18)} |")
    print(f"max deviation over p, n and 11 nuclei: {mp.nstr(worst, 3)}")
    for nm, Z_, N_ in (("p", 1, 0), ("n", 0, 1)):
        R, ch = colour_R3(M.atom_braid_word_3A(Z_, N_, q=q))
        print(f"  {nm}: chi_(3) = {mp.nstr(ch['chi3'], 15)}  chi_(2,1) = {mp.nstr(ch['chi21'], 15)}  "
              f"R_2, R_3 = {mp.nstr(R[1], 15)}, {mp.nstr(R[2], 15)}")


if __name__ == "__main__":
    main()
