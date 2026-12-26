"""Front F10 (epic qou-mfx2, PR #10489): verify the owner-pasted SU_q(2) / Jackson / pentagon
claims S1, S2, S3, S9, S12 of docs/external/2026-11-30-su2-lattice-network-paste-triage.md.

Pre-registered (posted to the owner and the lead before computing; nothing tuned):
  q = q0 proton pin (q_parameter.Q_MP via exact_atom_trace), mpmath at COMPUTE_DPS, h = q - 1/q,
  convention D z = q^3/(q^2+1). Woronowicz with the small parameter mu = 1/q. Code term
  f(x) = towerTerm = -Li_2^q(-x) (mass_at_3A_proper.tower_term_li2q), symmetric [n]_q.

  S1  Haar state on functions of zeta = gamma*gamma (Woronowicz 1987, a cited theorem, used as a
      named hypothesis): H(g) = (1 - q^-2) Sum_k q^-2k g(q^-2k). Moments
      H(zeta^n) = (1 - q^-2)/(1 - q^-2(n+1)) = 1/[n+1]_{q^-2} (polynomial q-integer).
  S2  Compare f with the paste's Sum_k ln(1 + x q^-2k), with the Haar-weighted H(ln(1 + x zeta)),
      and with the hypothesis that f is the SYMMETRIC Jackson integral of ln(1+t)/t:
          f(x) = (q - 1/q) Sum_m t_m g(t_m),  t_m = x q^-(2m+1),  g(t) = ln(1+t)/t,
      i.e. f solves the symmetric q-difference equation f(qx) - f(x/q) = h ln(1+x), f(0) = 0,
      equivalently f(x) = q H(zeta^-1 ln(1 + x zeta / q)).
  S3  z_D = q - 1/[2]; tau(P_-) = 1/[2]^2? tau(P_+) = [3]/[2]^2? w_(3) = [4]/[2]^3? on H_2, H_3.
  S12 Pentagon E(U)E(V) = E(V)E(c UV)E(U) for E(x) = prod_m (1 + x q^-(2m+1)): first a q-Weyl
      control (U V = p V U realised on C^N) to pin c and p for this E; then two ADJACENT Hecke
      letters X_i = x s_i (and x P_{+,i}) in H_3: q-commutator, pentagon defect, and the
      connected ln-trace of the ordered words, against F2b's kappa_4 = -tau(P_+).
  S9  little q-Jacobi (a = b = 1, base q^-2): orthogonality under H for degrees <= 3 (report only;
      the general statement is already Lean, OqSU2LittleQJacobiBasis.lean:307).

Run from the repository root:
    python3 computations/probes/mtower/f10_suq2_haar_probe.py
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT / "computations" / "probes" / "local_hamiltonian"))
import exact_atom_trace as X  # noqa: E402  (sets COMPUTE_DPS; q0; H_n; Ocneanu tau, conv. D)

sys.path.insert(0, str(HERE))
import f3_presentation_invariance_probe as F  # noqa: E402  (mul, add on H_n)

mp, M = X.mp, X.M
q, h, z = X.q, X.h, X.z
qi = 1 / q
p = qi ** 2
TOL = mp.mpf(10) ** (10 - mp.mp.dps)


def e(v, d=20):
    return mp.nstr(v, d)


def qint(n):
    return (q ** n - q ** -n) / (q - qi)


def f_code(x):
    return M.tower_term_li2q(x)


def ssum(term, cap=None):
    """Sum_{k>=0} term(k) with proved geometric remainder bound at base p = q^-2.

    If `cap` is supplied (so |term(k)| <= cap * p^k for all k >= 0), stop once
    cap * p^{k+1} / (1 - p) < tol. Otherwise `term` is a nonnegative series
    satisfying 0 <= term(k+1) <= p * term(k) for all k >= 0, so the remainder
    after index k is bounded by term(k) * p / (1 - p) < tol.
    """
    tol = mp.mpf(10) ** (-(mp.mp.dps + 5))
    total = mp.mpf(0)
    k = 0
    pk = mp.mpf(1)
    while True:
        tk = term(k)
        total += tk
        pk *= p
        if cap is not None:
            if cap * pk / (1 - p) < tol:
                break
        else:
            if tk >= 0 and tk * p / (1 - p) < tol:
                break
        k += 1
    return total


def H(g, cap=None):
    """Haar state on functions of zeta (Woronowicz spectral form, mu = 1/q)."""
    return (1 - p) * ssum(lambda k: p ** k * g(p ** k), cap=cap)


XS = [mp.mpf("0.3"), mp.mpf(1), mp.mpf("2.5")]


def s1():
    print("== S1: Haar moments H(zeta^n) = (1 - q^-2)/(1 - q^-2(n+1)) = 1/[n+1]_{q^-2} ==")
    worst = 0
    for n in range(6):
        lhs = H(lambda t: t ** n)
        rhs = (1 - p) / (1 - p ** (n + 1))
        poly = 1 / sum(p ** i for i in range(n + 1))
        worst = max(worst, abs(lhs - rhs), abs(rhs - poly))
        print(f"  n = {n}: H = {e(lhs)}   closed form = {e(rhs)}")
    print(f"  max diff {e(worst, 3)}  (corpus: haarMoment q k = (-q)^k/[k+1]_{{q^2}}, "
          "OqSU2HaarState.lean, same moments up to the q <-> 1/q and beta-gamma normalisation)")


def s2():
    print("\n== S2: which object is the code's f = -Li_2^q(-x)? ==")
    for x in XS:
        fc = f_code(x)
        A = h * ssum(lambda m: mp.log(1 + x * q ** -(2 * m + 1)))
        paste = ssum(lambda k: mp.log(1 + x * p ** k))
        haarw = H(lambda t: mp.log(1 + x * t))
        symJ = (q - qi) * ssum(lambda m: (lambda t: t * mp.log(1 + t) / t)(x * q ** -(2 * m + 1)))
        haar_inv = q * H(lambda t: mp.log(1 + x * t / q) / t)
        qdiff = (f_code(q * x) - f_code(x / q)) - h * mp.log(1 + x)
        print(f"  x = {x}")
        print(f"    code f                         = {e(fc)}")
        print(f"    h Sum ln(1 + x q^-(2m+1))      = {e(A)}   diff {e(A - fc, 3)}")
        print(f"    symmetric Jackson of ln(1+t)/t = {e(symJ)}   diff {e(symJ - fc, 3)}")
        print(f"    q H(zeta^-1 ln(1 + x zeta/q))  = {e(haar_inv)}   diff {e(haar_inv - fc, 3)}")
        print(f"    f(qx) - f(x/q) - h ln(1+x)     = {e(qdiff, 3)}")
        print(f"    paste Sum_k ln(1 + x q^-2k)    = {e(paste)}   (x h: {e(h * paste)})   NOT f")
        print(f"    Haar-weighted H(ln(1 + x zeta)) = {e(haarw)}   NOT f")
    print("  coefficients: 1/(n [n]_q) vs q^(1-n) H(zeta^(n-1))/n")
    w = max(abs(1 / (n * qint(n)) - q ** (1 - n) * (1 - p) / (1 - p ** n) / n) for n in range(1, 30))
    print(f"    max diff n < 30: {e(w, 3)}")
    print("  uniqueness: a power series f with f(0) = 0 solving f(qx) - f(x/q) = h ln(1+x) has")
    print("  a_n (q^n - q^-n) = h (-1)^(n+1)/n, so a_n = (-1)^(n+1)/(n [n]_q): forced, = the code's f.")
    print("  classical limit: the symmetric q-derivative D f(x) = (f(qx) - f(x/q))/((q - 1/q) x)")
    print("  -> d/dx, so f -> int_0^x ln(1+t)/t dt = -Li_2(-x). Nodes x q^-(2m+1) are the geometric")
    print("  midpoints of the right-endpoint Jackson cells [x q^-2(m+1), x q^-2m]; weight")
    print("  (cell width)/(node) = q (1 - q^-2) = h.")
    # right-endpoint (standard) Jackson q^-2 integral of ln(1+t)/t, for contrast
    x = mp.mpf(1)
    J = (1 - p) * ssum(lambda k: mp.log(1 + x * p ** k))
    print(f"  contrast: right-endpoint Jackson J(1) = {e(J)}; q J(1/q) = "
          f"{e(q * (1 - p) * ssum(lambda k: mp.log(1 + x / q * p ** k)))} = f(1) = {e(f_code(x))}")


def tauw(word, n):
    return X.tr_word(word, n)


def s3():
    print("\n== S3: Markov weights as quantum dimensions (convention D) ==")
    print(f"  z - (q - 1/[2]) = {e(z - (q - 1 / qint(2)), 3)}")
    Pp = lambda g: (1 / (q + qi), qi / (q + qi), g)    # (s + 1/q)/(q + 1/q), s P+ = q P+
    Pm = X.P_minus
    print(f"  tau(P-) = {e(tauw([Pm(0)], 2))}   1/[2]^2 = {e(1 / qint(2) ** 2)}")
    print(f"  tau(P+) = {e(tauw([Pp(0)], 2))}   [3]/[2]^2 = {e(qint(3) / qint(2) ** 2)}")
    # symmetriser of H_3: P+_0 P+_1 P+_0 ... use the standard q-symmetriser (rank-one on V^3)
    sym3 = {}
    import itertools
    for w in itertools.permutations(range(3)):
        x = {tuple(range(3)): mp.mpf(1)}
        for g in F.reduced_word(w):
            x = X.rmul_gen(x, g)
        coef = q ** X.inv(w)
        sym3 = F.add(sym3, {k: coef * v for k, v in x.items()})
    norm = sum(q ** (2 * X.inv(w)) for w in itertools.permutations(range(3)))
    tS3 = X.tau(sym3) / norm
    print(f"  tau(Sym_3) = {e(tS3)}   [4]/[2]^3 = {e(qint(4) / qint(2) ** 3)}")
    alt = {}
    for w in itertools.permutations(range(3)):
        x = {tuple(range(3)): mp.mpf(1)}
        for g in F.reduced_word(w):
            x = X.rmul_gen(x, g)
        coef = (-qi) ** X.inv(w)
        alt = F.add(alt, {k: coef * v for k, v in x.items()})
    normA = sum(q ** (-2 * X.inv(w)) for w in itertools.permutations(range(3)))
    print(f"  tau(Alt_3) = {e(X.tau(alt) / normA, 3)}  (0: the fundamental of SU_q(2) has no Lambda^3)")


# ------------------------------------------------------------------ S12 -------------------------

def E_series(x_pow, nmax):
    """E(X) = Sum_n X^n q^-n^2/(q^-2; q^-2)_n (= prod_m (1 + X q^-(2m+1)), F3f R2)."""
    out, poch = None, mp.mpf(1)
    for n in range(nmax + 1):
        if n:
            poch *= (1 - p ** n)
        c = q ** (-n * n) / poch
        term = x_pow(n)
        out = term * c if out is None else out + term * c
    return out


def weyl_control():
    print("\n== S12 control: pentagon for E on a q-Weyl pair (U nilpotent shift, V = diag(r^k)) ==")
    N = 7
    best = None
    for r_name, r in (("q^-2", p), ("q^2", q ** 2)):
        U = mp.matrix(N, N)
        V = mp.matrix(N, N)
        for k in range(N - 1):
            U[k + 1, k] = mp.mpf("0.37")
        for k in range(N):
            V[k, k] = mp.mpf("0.21") * r ** k
        E = lambda A: E_series(lambda n: A ** n, 60)
        for c_name, c in (("q^-1", qi), ("q", q), ("1", mp.mpf(1)), ("-q^-1", -qi)):
            L = E(U) * E(V)
            R = E(V) * E(c * U * V) * E(U)
            d = mp.mnorm(L - R, 1)
            print(f"  V U = {r_name} U V, c = {c_name:6s}: |E(U)E(V) - E(V)E(cUV)E(U)| = {e(d, 3)}")
            if best is None or d < best[0]:
                best = (d, r_name, c_name, r, c)
    print(f"  -> pentagon holds for VU = {best[1]} UV with c = {best[2]} (defect {e(best[0], 3)})")
    return best


def s12(best):
    print("\n== S12: two adjacent Hecke letters in H_3 (s_0, s_1 do not q-commute) ==")
    n = 3
    one = {tuple(range(n)): mp.mpf(1)}

    def letter(c, d, g):
        return X.mul_letter(one, c, d, g)

    def scal(a, x):
        return {w: a * v for w, v in x.items()}

    def pw(x, k):
        out = one
        for _ in range(k):
            out = F.mul(out, x)
        return out

    def E(x, nmax=40):
        return E_series(lambda k: pw(x, k), nmax)

    def Eh(x):  # dict-valued series
        out, poch = {}, mp.mpf(1)
        xp = one
        for k in range(41):
            if k:
                poch *= (1 - p ** k)
                xp = F.mul(xp, x)
            out = F.add(out, scal(q ** (-k * k) / poch, xp))
        return out

    def nrm(x):
        return max([abs(v) for v in x.values()] + [mp.mpf(0)])

    r, c = best[3], best[4]
    for label, (c1, d1) in (("s_i", (mp.mpf(1), mp.mpf(0))),
                            ("P+_i", (1 / (q + qi), qi / (q + qi)))):
        X0, X1 = letter(c1, d1, 0), letter(c1, d1, 1)
        comm = F.add(F.mul(X1, X0), scal(r, F.mul(X0, X1)), -1)
        print(f"  X_i = x {label}: |X1 X0 - r X0 X1| = {e(nrm(comm), 6)}  (r = {best[1]}; 0 needed)")
        for x in (mp.mpf("0.1"), mp.mpf("0.5")):
            U, V = scal(x, X0), scal(x, X1)
            L = F.mul(Eh(U), Eh(V))
            R = F.mul(F.mul(Eh(V), Eh(scal(c, F.mul(U, V)))), Eh(U))
            tL, tR = X.tau(L), X.tau(R)
            tU, tV = X.tau(Eh(U)), X.tau(Eh(V))
            conn_L = mp.log(tL) - mp.log(tU) - mp.log(tV)
            conn_R = mp.log(tR) - mp.log(tU) - mp.log(tV)
            W = F.mul(F.mul(L, Eh(U)), Eh(V))           # ordered word E(U)E(V)E(U)E(V)
            Wg = F.mul(F.mul(Eh(U), Eh(U)), F.mul(Eh(V), Eh(V)))   # grouped
            conn_W = mp.log(X.tau(W)) - mp.log(X.tau(Wg))
            print(f"    x = {x}: pentagon defect |L - R| = {e(nrm(F.add(L, R, -1)), 6)}")
            print(f"      connected ln tau, LHS E(U)E(V)        = {e(conn_L, 6)}  (F2: 0)")
            print(f"      connected ln tau, pentagon RHS        = {e(conn_R, 6)}  (what the paste would force)")
            print(f"      word order: ln tau(EUEVEUEV) - ln tau(EU^2 EV^2) = {e(conn_W, 10)}")
    # leading-order comparison with F2b kappa_4 for X_i = x s_i
    k4 = X.tr_word([(1, 0, 0), (1, 0, 1), (1, 0, 0), (1, 0, 1)], 3) - \
        X.tr_word([(1, 0, 0), (1, 0, 0)], 3) * X.tr_word([(1, 0, 1), (1, 0, 1)], 3)
    tPp = qint(3) / qint(2) ** 2
    print(f"  kappa_4 = tau(s0 s1 s0 s1) - tau(s0^2) tau(s1^2) = {e(k4)};  -tau(P+) = {e(-tPp)}")
    # word-order connected term at small x, divided by x^4: leading coefficient
    xs = mp.mpf(10) ** -8
    U, V = scal(xs, letter(1, 0, 0)), scal(xs, letter(1, 0, 1))
    W = F.mul(F.mul(F.mul(Eh(U), Eh(V)), Eh(U)), Eh(V))
    Wg = F.mul(F.mul(Eh(U), Eh(U)), F.mul(Eh(V), Eh(V)))
    lead = (mp.log(X.tau(W)) - mp.log(X.tau(Wg))) / xs ** 4
    e1 = q ** -1 / (1 - p)  # E(x) = 1 + e1 x + ...
    print(f"  word-order connected / x^4 at x = 1e-8: {e(lead)};  e1^4 kappa_4 = {e(e1 ** 4 * k4)}")
    # pentagon-forced term at small x: leading order x^2 coefficient
    Lh = F.mul(Eh(U), Eh(V))
    Rh = F.mul(F.mul(Eh(V), Eh(scal(c, F.mul(U, V)))), Eh(U))
    lead2 = (mp.log(X.tau(Rh)) - mp.log(X.tau(Lh))) / xs ** 2
    print(f"  pentagon-RHS connected / x^2 at x = 1e-8: {e(lead2)};  c e1 z^2 = {e(c * e1 * z ** 2)}")


def s9():
    print("\n== S9: little q-Jacobi (a = b = 1, base P = q^-2) under H, degrees <= 3 ==")
    P = p

    def poch(a, k):
        out = mp.mpf(1)
        for i in range(k):
            out *= 1 - a * P ** i
        return out

    def pj(n, t):  # 2phi1(P^-n, P^(n+1); P; P, P t)  with a = b = 1
        return sum(poch(P ** -n, k) * poch(P ** (n + 1), k) / (poch(P, k) * poch(P, k))
                   * (P * t) ** k for k in range(n + 1))

    def pj_cap(n):
        return sum(abs(poch(P ** -n, k) * poch(P ** (n + 1), k) / (poch(P, k) * poch(P, k)))
                   * P ** k for k in range(n + 1))

    caps = [pj_cap(i) for i in range(4)]
    G = [[H(lambda t: pj(i, t) * pj(j, t), cap=caps[i] * caps[j]) for j in range(4)] for i in range(4)]
    off = max(abs(G[i][j]) for i in range(4) for j in range(4) if i != j)
    print(f"  max |<p_i, p_j>_H|, i != j: {e(off, 3)};  norms: " +
          ", ".join(e(G[i][i], 12) for i in range(4)))
    print("  (general n: Lean haarState_jacobiPoly_orthogonal, OqSU2LittleQJacobiBasis.lean:307)")


def lead():
    print("\n== Lead synthesis (1)-(3) ==")
    S = ssum(lambda m: q ** -(2 * m + 1))
    print(f"  (1) Tr_M(-1) K = Sum q^-(2m+1) = {e(S, 30)};  1/h = {e(1 / h, 30)};  diff {e(S - 1 / h, 3)}")
    for x in XS:
        ratio = ssum(lambda m: mp.log(1 + x * q ** -(2 * m + 1))) / S
        print(f"      x = {x}: Tr ln(1+xK)/Tr K = {e(ratio)}  f = {e(f_code(x))}  diff {e(ratio - f_code(x), 3)}")
    print("  (2) dot action w.l = -l - 2: fixed point l = -1 = -rho (Lean dot_action_fixed_iff).")
    print("      Lowest weight -1 <=> nodes x q^-(2m+1) <=> geometric midpoints <=> symmetric q-derivative;")
    print("      the right-endpoint (Woronowicz) nodes q^-2k are lowest weight 0 (M(0)).")
    print("  (3) U(x) = Sum_k ln(1 + x p^k) (dzeta/zeta, unweighted), W(x) = H(ln(1 + x zeta)) (dzeta, Haar):")
    for x in XS:
        U = ssum(lambda k: mp.log(1 + x * p ** k))
        W = H(lambda t: mp.log(1 + x * t))
        jd = (1 - p) * x * ssum(lambda k: p ** k * mp.log(1 + x * p ** k))   # int_0^x ln(1+t) d_p t
        jl = (1 - p) * x * ssum(lambda k: p ** k * mp.log(1 + x * p ** k) / (x * p ** k))
        # Jackson derivative D_p g(x) = (g(x) - g(px))/((1-p) x)
        Wp = H(lambda t: mp.log(1 + p * x * t))
        Up = ssum(lambda k: mp.log(1 + p * x * p ** k))
        dW = (x * W - p * x * Wp) / ((1 - p) * x)
        dU = ((1 - p) * U - (1 - p) * Up) / ((1 - p) * x)
        print(f"      x = {x}: x W = {e(jd)} (= int ln(1+t) d_p t, diff {e(x * W - jd, 3)});"
              f"  (1-p) U = {e(jl)} (= int ln(1+t) d_p t/t, diff {e((1 - p) * U - jl, 3)})")
        print(f"        D_p[x W] = {e(dW)}   x D_p[(1-p) U] = {e(x * dU)}   ln(1+x) = {e(mp.log(1 + x))}")
    print("      => both are Jackson antiderivatives of ln(1+x): W against dt (Haar = area measure),")
    print("         U against dt/t (dilation-invariant). Not Legendre duals. f = symmetric-node U, x -> x/q, times h.")


def main():
    print(f"q = {e(q, 25)}  h = {e(h)}  z = {e(z)}  dps = {mp.mp.dps}")
    s1()
    s2()
    s3()
    best = weyl_control()
    s12(best)
    s9()
    lead()


if __name__ == "__main__":
    main()
