"""Front F6b (epic qou-mtwr): full Markov invariance (conjugation) via the character/spectral route.

Owner rulings 2026-11-30 (docs/coordination/owner-rulings.md): "c for now as an alternative, but full
markov invariance needs to be pursued" and the character/spectral route: "Build the slot sum from
conjugation-invariant data".

Pre-registered (posted to the owner before computing):
  A  spectral trace Phi_F(x) = Sum_lambda w_lambda Tr F(rho_lambda(x)) = tau(F(x)) (functional calculus),
     F = f = -Li_2^q(-.) (product form h Sum_m log(1 + x q^{-1-2m})) and the F3c log chart
     L(x) = h ln tau(E_q(x)), E_q(x) = prod_m (1 + x q^{-1-2m}).
     Prediction: conjugation and braid-rewrite exact; S+- NOT exact for nonlinear F.
  B  average of F_c over the cyclic cut points; C canonical cut (min/max): labelled choices.
  D  component slot sum (slots = components of the closure).
  (lead's (ii), the Casimir categorical trace: mass-identity.md:20 already states it is the regular
   trace, not a Markov trace -> refuted-(b) by the corpus, not recomputed.)

Method for A: x in H_n (n <= 4) as its left-regular matrix L_x on the T_w basis; F(L_x) via the
eigendecomposition at COMPUTE_DPS; F(x) = F(L_x) e_1; tau linear. tau(F(x)) = Sum_lambda w_lambda
Tr F(rho_lambda(x)) because H_n is split semisimple at generic q and tau = Sum w_lambda chi_lambda.

Run from the repository root:
    python3 computations/probes/mtower/f6b_spectral_slot_probe.py
"""
import sys
from itertools import permutations
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f3_presentation_invariance_probe as F  # noqa: E402
import f3b_slot_sum_variants_probe as B  # noqa: E402
import f6_markov_invariant_rk_probe as S  # noqa: E402

mp, X, M = F.mp, F.X, F.M
q, h, z = X.q, X.h, X.z
zb = z - h
MMAX = int(mp.mp.dps * mp.log(10) / (2 * mp.log(q))) + 10      # q^{-2m} below 10^-dps


def e(v, d=18):
    return mp.nstr(v, d)


def basis(n):
    return sorted(permutations(range(n)))


def Lmat(x, n):
    bs = basis(n); idx = {w: i for i, w in enumerate(bs)}
    L = mp.matrix(len(bs), len(bs))
    for j, v in enumerate(bs):
        y = F.mul(x, {v: mp.mpf(1)})
        for w, c in y.items():
            L[idx[w], j] += c
    return L, bs


def fq(mu):
    """f(mu) = h Sum_m log(1 + mu q^{-1-2m}) (principal branch per factor), complex mu."""
    return h * mp.fsum(mp.log(1 + mu * q ** (-1 - 2 * m)) for m in range(MMAX))


def Eq(mu):
    return mp.exp(fq(mu) / h)


def spectral(x, n, g):
    """tau(g(x)) via the eigendecomposition of the left-regular matrix; returns (value, eigvals)."""
    L, bs = Lmat(x, n)
    ev, V = mp.eig(L)
    Vi = V ** -1
    e1 = bs.index(tuple(range(n)))
    tv = [X.tau_basis(w) for w in bs]
    # tau(g(x)) = Sum_i tv_i [V diag(g(ev)) V^-1]_{i, e1}
    val = mp.mpc(0)
    gev = [g(mu) for mu in ev]
    for i in range(len(bs)):
        s = mp.mpc(0)
        for k in range(len(bs)):
            s += V[i, k] * gev[k] * Vi[k, e1]
        val += tv[i] * s
    return val, ev


def PhiF(x, n):
    return spectral(x, n, fq)[0]


def PhiL(x, n):
    """h ln tau(E_q(x)), E_q(x) = prod_m (1 + x q^{-1-2m}) as an element (matrix product, no eig)."""
    L, bs = Lmat(x, n)
    N = len(bs); I = mp.eye(N)
    E = mp.eye(N)
    for m in range(MMAX):
        E = E * (I + L * q ** (-1 - 2 * m))
    e1 = bs.index(tuple(range(n)))
    return h * mp.log(mp.fsum(X.tau_basis(w) * E[i, e1] for i, w in enumerate(bs)))


def PhiF_safe(x, n):
    try:
        v, ev = spectral(x, n, fq)
    except RuntimeError:
        return None, "eig n/a"
    bad = [mu for mu in ev if abs(mp.im(mu)) < mp.mpf(10) ** -40 and mp.re(mu) < -q]
    return v, ("branch cut hit" if bad else "")


def conj(x, g, sign, n):
    """sigma_g^{sign} x sigma_g^{-sign}."""
    sp_ = {tuple(range(n)): mp.mpf(1)}
    a = X.mul_letter(sp_, mp.mpf(1), mp.mpf(0) if sign > 0 else -h, g)
    ai = X.mul_letter(sp_, mp.mpf(1), -h if sign > 0 else mp.mpf(0), g)
    return F.mul(F.mul(a, x), ai)


def main():
    print(f"q0 = {e(q, 25)}  dps = {mp.mp.dps}  product terms = {MMAX}")
    one = {tuple(range(3)): mp.mpf(1)}
    print(f"sanity: tau(f(1)) on H_3 = {e(PhiF(one, 3).real)}  f(1) = {e(M.tower_term_li2q(mp.mpf(1)))}")
    xs = {
        "p": X.word_elem(M.atom_braid_word_3A(1, 0, q=q), 3),
        "n": X.word_elem(M.atom_braid_word_3A(0, 1, q=q), 3),
        "e = s0 s1 s0": X.word_elem([(1, 0, 0), (1, 0, 1), (1, 0, 0)], 3),
        "Bor (s0 s1^-1)^3": X.word_elem([(1, 0, 0), (1, -h, 1)] * 3, 3),
        "random": S.tests_random() if hasattr(S, "tests_random") else
        X.word_elem([(mp.mpf(1), mp.mpf(3) / 10, 0), (mp.mpf(2), -mp.mpf(7) / 13, 1),
                     (mp.mpf(1), mp.mpf(1) / 7, 0), (mp.mpf(1), -h, 1), (mp.mpf(1) / 2, mp.mpf(1), 0)], 3),
    }
    print("\n== A: spectral trace forms, exactness checks ==")
    print("  (conjugation by s_0^{+1} and s_1^{-1}: must be 0 up to round-off)")
    for nm in ("p", "random"):
        x = xs[nm]
        for cn, fn in (("Phi_f", PhiF), ("Phi_log", lambda y, k: mp.mpc(PhiL(y, k)))):
            v0 = fn(x, 3)
            d1 = fn(conj(x, 0, 1, 3), 3) - v0
            d2 = fn(conj(x, 1, -1, 3), 3) - v0
            if cn == "Phi_f":
                _, ev = spectral(x, 3, fq)
                print(f"  {nm:>8} eigenvalues of L_x: {[mp.nstr(mu, 6) for mu in ev]}")
            print(f"  {nm:>8} {cn:<8} value {e(v0.real, 16)} (Im {mp.nstr(v0.imag, 3)})  "
                  f"conj s0: {mp.nstr(abs(d1), 3)}  conj s1^-1: {mp.nstr(abs(d2), 3)}")

    print("\n== A: Markov moves x -> x s_3^{+-1} (H_3 -> H_4). Invariant (up to a universal constant)")
    print("   iff Delta is the same for every x. Linear control: tau(x s) / tau(x) = z for every x. ==")
    rows = []
    for nm, x in xs.items():
        x4 = B.lift(x, 4)
        r = [nm]
        for mv, (cl, dl) in (("S+", S.SP), ("S-", S.SM)):
            xm = X.mul_letter(x4, cl, dl, 2)
            lin = X.tau(xm) / X.tau(x)
            a1, t1 = PhiF_safe(xm, 4); a0, t0 = PhiF_safe(x, 3)
            dF = (a1 - a0) if (a1 is not None and a0 is not None and not t1 and not t0) else mp.mpc(mp.nan)
            dL = PhiL(xm, 4) - PhiL(x, 3)
            r += [lin, dF, dL]
        rows.append(r)
        print(f"  {nm:>17}: S+ tau ratio {e(r[1], 12)}  dPhi_f {e(r[2].real, 12):>16}  dPhi_log {e(r[3].real, 12):>16} | "
              f"S- tau ratio {e(r[4], 12)}  dPhi_f {e(r[5].real, 12):>16}  dPhi_log {e(r[6].real, 12):>16}")
    for j, lab in ((2, "Phi_f S+"), (3, "Phi_log S+"), (5, "Phi_f S-"), (6, "Phi_log S-")):
        vals = [r[j].real for r in rows if not mp.isnan(r[j].real)]
        if len(vals) < 2:
            print(f"  {lab:<10}: defined on {len(vals)} of {len(rows)} elements only (spectrum meets the cut (-inf, -q] of f)")
            continue
        print(f"  spread of Delta over the {len(vals)} elements, {lab:<10}: {e(max(vals) - min(vals), 10)}")
    lin = [r[1] for r in rows]
    print(f"  control, linear tau: spread of tau(xs)/tau(x) = {mp.nstr(max(lin) - min(lin), 3)} (= z exactly)")

    # power moments: tau((x s)^m) vs tau(x^m), m = 2
    print("\n== A, why: second moment. tau((x s)^2) / tau(x^2) is not universal ==")
    for nm, x in xs.items():
        x4 = B.lift(x, 4)
        xm = X.mul_letter(x4, 1, 0, 2)
        r2 = X.tau(F.mul(xm, xm)) / X.tau(F.mul(x, x))
        print(f"  {nm:>17}: tau((xs)^2)/tau(x^2) = {e(r2, 14)}")


if __name__ == "__main__":
    main()


def cut_average_tests():
    """B / C: average, min and max of F_c over the cyclic cut points of a WORD. A conjugation by a
    letter outside the word gives the same element class but a longer word with different cut points."""
    print("\n== B/C: cut-point average / min / max of F_c (functions of the WORD) ==")
    for nm, Z, N in (("p", 1, 0), ("n", 0, 1)):
        w = M.atom_braid_word_3A(Z, N, q=q)
        for lab, ww in (("word", w),
                        ("s1 word s1^-1", [(mp.mpf(1), mp.mpf(0), 1)] + w + [(mp.mpf(1), -h, 1)]),
                        ("s0^-1 word s0", [(mp.mpf(1), -h, 0)] + w + [(mp.mpf(1), mp.mpf(0), 0)])):
            vals = []
            for s in range(len(ww)):
                R = S.R_dir(X.word_elem(ww[s:] + ww[:s], 3), 3)
                vals.append(S.cand_c(R))
            avg = mp.fsum(vals) / len(vals)
            print(f"  {nm} {lab:<15} ({len(ww):>2} cuts): tau = {e(X.tr_word(ww, 3), 14)}  avg F_c = {e(avg, 14)}  "
                  f"min {e(min(vals), 12)}  max {e(max(vals), 12)}")


if __name__ == "__main__":
    cut_average_tests()


def casimir_regular_trace_test():
    """Owner 2026-11-30: "corpus may be inaccurate unless lean verified and QA checked". Recompute the
    claim of mass-identity.md:20 (Casimir categorical trace = regular trace, not Markov) instead of citing it.
    Regular trace Tr(L_x) on the T_w basis (= Sum_lambda d_lambda chi_lambda(x)), normalised by n!.
    Markov test: Tr_reg(x s_n^{+-1}) / Tr_reg(x) must be one constant for all x in H_n."""
    print("\n== Casimir / categorical trace = regular trace: Markov test (recomputed, not cited) ==")
    xs = {"1": {tuple(range(3)): mp.mpf(1)},
          "s0": X.word_elem([(1, 0, 0)], 3),
          "s0 s1": X.word_elem([(1, 0, 0), (1, 0, 1)], 3),
          "p": X.word_elem(M.atom_braid_word_3A(1, 0, q=q), 3),
          "n": X.word_elem(M.atom_braid_word_3A(0, 1, q=q), 3)}
    for nm, x in xs.items():
        L3, _ = Lmat(x, 3)
        t3 = mp.fsum(L3[i, i] for i in range(L3.rows)) / 6
        out = []
        for cl, dl in (S.SP, S.SM):
            L4, _ = Lmat(X.mul_letter(B.lift(x, 4), cl, dl, 2), 4)
            t4 = mp.fsum(L4[i, i] for i in range(L4.rows)) / 24
            out.append(t4 / t3 if abs(t3) > mp.mpf(10) ** -50 else None)
        print(f"  {nm:>6}: Tr_reg/n! = {e(t3, 14):>18}   S+ ratio {mp.nstr(out[0], 12) if out[0] is not None else 'n/a (0)':>16}"
              f"   S- ratio {mp.nstr(out[1], 12) if out[1] is not None else 'n/a (0)':>16}   (Ocneanu: z = {e(z, 12)}, zbar = {e(zb, 12)})")


if __name__ == "__main__":
    casimir_regular_trace_test()
