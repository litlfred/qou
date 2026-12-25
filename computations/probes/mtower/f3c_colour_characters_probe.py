"""F3c: the slot term in q-invariant (coloured) characters.

Owner, 2026-11-30: "is there something here on q-invatraint charaters we can use?",
"can we were interms of hese?", "color charaacteds?".

Corpus input (Lean, HeckeTemperleyLieb/OcneanuWeightWenzl.lean:130,160): at convention D the
Ocneanu weights are w_mu = s_mu(1, q^2)/(q^2+1)^|mu| (principal Schur specialisation =
U_q(sl2) quantum dimension of colour j = (mu_1 - mu_2)/2), zero for > 2 rows. So
tau = Sum_mu w_mu chi_mu, a sum over colours. With the orthogonal (seminormal) form the dagger
T_w -> T_{w^-1} is the transpose, so the Frobenius pairing is colour-diagonal:
    tau(x^+ x) = Sum_mu w_mu ||rho_mu(x)||_HS^2 .
Hence, per layer k (mu |- k),
    N_k(x) = Sum_{mu |- k} w_mu ||rho_mu(E_k x)||^2,   1/R_k = N_{k-1}/N_k,
    Z = |Sum_mu w_mu chi_mu(x)|^2 / Sum_mu w_mu ||rho_mu(x)||^2,
and for a 2-strand (bond) slot X = a + b sigma with colour eigenvalues l_+ = a + bq, l_- = a - b/q:
    1/R = (w_+ l_+ + w_- l_-)^2 / (w_+ l_+^2 + w_- l_-^2),  w_+ = [3]/[2]^2, w_- = 1/[2]^2.
Checked exactly below on p, n (3 strands: colours (3), (2,1); (1,1,1) has weight 0).

Run from the repository root:
    python3 computations/probes/mtower/f3c_colour_characters_probe.py
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import f3b_slot_sum_variants_probe as G  # noqa: E402

mp, X, M, F = G.mp, G.X, G.M, G.F
q, h, z = X.q, X.h, X.z
Q = q * q


def wt(mu):
    """w_mu = s_mu(1, Q)/(1+Q)^|mu| for a <= 2-row partition: s_mu(1,Q) = Q^{mu2} (1-Q^{mu1-mu2+1})/(1-Q)."""
    m1, m2 = (mu + (0,))[:2]
    s = Q ** m2 * (1 - Q ** (m1 - m2 + 1)) / (1 - Q)
    return s / (1 + Q) ** sum(mu)


# orthogonal 2-dim rep of H_3 on colour (2,1): s0 = diag(q, -1/q), s1 symmetric, Hecke + braid
def rep21():
    s0 = mp.matrix([[q, 0], [0, -1 / q]])
    def resid(al):
        be2 = al * (h - al) + 1
        s1 = mp.matrix([[al, mp.sqrt(be2)], [mp.sqrt(be2), h - al]])
        return (s0 * s1 * s0 - s1 * s0 * s1)[0, 0]
    # Exact algebraic solution of (s0*s1*s0 - s1*s0*s1)[0,0] = 0:
    # (alpha - q)*((q^2 + 1)*alpha + 1/q) = 0; orthogonal (2,1) branch is alpha = -1/(q*(q^2+1)).
    al = -mp.mpf(1) / (q * (q * q + 1))
    assert abs(resid(al)) < mp.mpf("1e-60")
    be = mp.sqrt(al * (h - al) + 1)
    s1 = mp.matrix([[al, be], [be, h - al]])
    return s0, s1


def rho(x, gens, dim):
    """rho of an element {perm: coeff} via reduced words."""
    out = mp.matrix(dim)
    for w, c in x.items():
        m = mp.eye(dim)
        for g in G.F.reduced_word(w):
            m = m * gens[g]
        out += c * m
    return out


def hs2(m):
    return mp.fsum(m[i, j] ** 2 for i in range(m.rows) for j in range(m.cols))


def tr(m):
    return mp.fsum(m[i, i] for i in range(m.rows))


def main():
    s0, s1 = rep21()
    print(f"dps = {mp.mp.dps}; rep (2,1): |s1^2 - h s1 - 1| = {mp.nstr(mp.mnorm(s1*s1 - h*s1 - mp.eye(2), 1), 3)}, "
          f"|braid| = {mp.nstr(mp.mnorm(s0*s1*s0 - s1*s0*s1, 1), 3)}")
    reps = {3: {(3,): ([mp.matrix([[q]]), mp.matrix([[q]])], 1), (2, 1): ([s0, s1], 2)},
            2: {(2,): ([mp.matrix([[q]])], 1), (1, 1): ([mp.matrix([[-1 / q]])], 1)},
            1: {(1,): ([], 1)}}
    print("weights: " + ", ".join(f"w{mu} = {mp.nstr(wt(mu), 15)}" for k in reps for mu in reps[k]))
    print(f"  w(3) + 2 w(2,1) = {mp.nstr(wt((3,)) + 2 * wt((2, 1)), 20)} (= tau(1)); w(2) = [3]/[2]^2: "
          f"{mp.nstr(wt((2,)) - (Q*Q + Q + 1) / (1 + Q) ** 2, 3)}")
    for nm, Z_, N_ in (("p", 1, 0), ("n", 0, 1)):
        w = M.atom_braid_word_3A(Z_, N_, q=q)
        x = X.word_elem(w, 3)
        devs = []
        Ncol = []
        for k in (1, 2, 3):
            Ek = F.E(x, k, 3)
            Nk_alg = F.norm2(Ek)
            # restrict E_k x (supported on S_k x id) to H_k
            Ekk = {wp[:k]: c for wp, c in Ek.items()}
            Nk_col = mp.fsum(wt(mu) * hs2(rho(Ekk, gens, d)) for mu, (gens, d) in reps[k].items())
            devs.append(abs(Nk_alg - Nk_col)); Ncol.append(Nk_col)
        tau_col = mp.fsum(wt(mu) * tr(rho(x, gens, d)) for mu, (gens, d) in reps[3].items())
        Zcol = tau_col ** 2 / Ncol[-1]
        R = G.R_direct(x, 3, w)
        print(f"  {nm}: max_k |N_k(algebra) - Sum_mu w_mu ||rho_mu(E_k x)||^2| = {mp.nstr(max(devs), 3)};"
              f"  |tau - Sum w chi| = {mp.nstr(abs(X.tau(x) - tau_col), 3)};"
              f"  |Z_colour - prod 1/R| = {mp.nstr(abs(Zcol - mp.fprod(1 / r for r in R)), 3)}")
        chis = {mu: tr(rho(x, gens, d)) for mu, (gens, d) in reps[3].items()}
        print(f"      colour characters chi_(3) = {mp.nstr(chis[(3,)], 15)}, chi_(2,1) = {mp.nstr(chis[(2,1)], 15)}")
    # bond slot formula
    v = h * z + 1 - z * z
    wp_, wm_ = wt((2,)), wt((1, 1))
    worst = mp.mpf(0)
    for a, b in ((0, 1), (-h, 1), (mp.mpf("0.3"), mp.mpf("-1.2"))):
        lp, lm = a + b * q, a - b / q
        inv_col = (wp_ * lp + wm_ * lm) ** 2 / (wp_ * lp ** 2 + wm_ * lm ** 2)
        Rd = G.R_direct(X.word_elem([(b, a, 0)], 2), 2)[1]
        worst = max(worst, abs(inv_col - 1 / Rd))
    print(f"  bond slot: 1/R = (w+ l+ + w- l-)^2/(w+ l+^2 + w- l-^2) on sigma, sigma^-1, 0.3 - 1.2 sigma: max dev {mp.nstr(worst, 3)}")


if __name__ == "__main__":
    main()
