"""P1-P3 of PREREG.md: N-dimensional representation of the two-triangle quantum torus at a root of unity,
and the Chebyshev identity T_N(rho(T_ab)) = classical trace at the N-th powers (Bonahon-Wong).
Exact: entries in Q(zeta_{2N})(alpha, beta, gamma), reduced modulo the cyclotomic polynomial."""
import sympy as sp

def run(N):
    z = sp.symbols('z')                      # z = h, primitive 2N-th root of unity
    Phi = sp.cyclotomic_poly(2*N, z)
    def red(e):
        e = sp.expand(e)
        e = e.replace(lambda t: t.is_Pow and t.base == z, lambda t: z**(int(t.exp) % (2*N)))
        e = sp.expand(e)
        n, d = sp.fraction(sp.together(e))
        return sp.rem(sp.expand(n), Phi, z) / d
    al, be, ga = sp.symbols('alpha beta gamma', nonzero=True)
    q = z**2
    C = sp.diag(*[q**k for k in range(N)])                      # clock
    S = sp.Matrix(N, N, lambda i, j: 1 if i == (j + 1) % N else 0)   # shift
    U, V = al*C, be*S
    W = ga*U.inv()*V.inv()
    redM = lambda M: M.applyfunc(lambda e: sp.factor(red(e)))
    def iszero(M):
        return all(sp.expand(sp.fraction(sp.together(red(e)))[0]) == 0 or
                   sp.rem(sp.expand(sp.fraction(sp.together(red(e)))[0]), Phi, z) == 0 for e in M)
    chk = [redM(U*V - q*V*U), redM(V*W - q*W*V), redM(W*U - q*U*W)]
    print(f"N={N} P1 relations UV=qVU, VW=qWV, WU=qUW:", [iszero(M) for M in chk])
    # Weyl monomial [i,j,k] = h^{-(i j - ... )} U^i V^j W^k: [m] with product [m][n] = h^{omega}[m+n].
    # For a two-letter monomial [x X, y Y] with omega(X,Y) = 1:  [X + Y] = h^{-1} X Y.
    h = z
    def mono(i, j, k):
        M = sp.eye(N)
        for P, e in ((U, i), (V, j), (W, k)):
            M = M * (P**e if e >= 0 else P.inv()**(-e))
        # Weyl correction: [m] = h^{-(om(U,V) i j + om(U,W) i k + om(V,W) j k)} U^i V^j W^k, om(U,W) = -1
        return h**(-(i*j - i*k + j*k)) * M
    Tab = mono(1, 1, 0) + mono(-1, -1, 0) + mono(-1, 1, 0)
    Tbc = mono(0, 1, 1) + mono(0, -1, -1) + mono(0, -1, 1)
    Tca = mono(1, 0, 1) + mono(-1, 0, -1) + mono(1, 0, -1)
    x = sp.symbols('x')
    TN = sp.chebyshevt(N, x/2)*2                                # T_N(x + 1/x) = x^N + x^-N
    def cheb(M):
        P = sp.Poly(TN, x)
        out = sp.zeros(N, N)
        for (k,), c in P.terms():
            out += c * M**k
        return redM(out)
    # classical traces at the N-th powers: u^N etc. are the central values of [N,0,0] ...
    res = {}
    for name, M, (e, f) in (("ab", Tab, (0, 1)), ("bc", Tbc, (1, 2)), ("ca", Tca, (2, 0))):
        def cen(se, sf):
            v = [0, 0, 0]; v[e] += se*N; v[f] += sf*N
            Mm = redM(mono(*v))
            assert iszero(Mm - Mm[0, 0]*sp.eye(N)), "not central scalar"
            return Mm[0, 0]
        classical = cen(1, 1) + cen(-1, -1) + cen(-1, 1)
        lhs = cheb(M)
        res[name] = iszero(lhs - classical*sp.eye(N))
    print(f"N={N} P2 Chebyshev T_N(rho(T)) = classical(N-th powers) * I:", res)
    Om = -h**-1*Tab*Tbc*Tca + h**-2*Tab*Tab + h**2*Tbc*Tbc + h**-2*Tca*Tca
    Mb = redM(mono(2, 2, 2))
    print(f"N={N} Casimir scalar = (h^2+h^-2) - (M + 1/M), M = [2,2,2] =", sp.factor(Mb[0, 0]),
          ":", iszero(Om - ((h**2 + h**-2) - Mb[0, 0] - 1/Mb[0, 0])*sp.eye(N)))
    cv = {v: sp.factor(redM(mono(*v))[0, 0]) for v in [(N, 0, 0), (0, N, 0), (0, 0, N), (2*N, 2*N, 2*N)]}
    print(f"N={N} P3 central values:", cv)
    # P3 (corrected 2026-12-07): in terms of the single-letter central values x, y, z,
    # T_N(rho(T_ef)) = -(x_e x_f + 1/(x_e x_f) + x_f/x_e) for odd N (h^{N^2} = -1), i.e. the classical
    # shear trace with the Kauffman-bracket sign (A = -1 gives -tr).
    xs = [cv[(N, 0, 0)], cv[(0, N, 0)], cv[(0, 0, N)]]
    for name, M, (e, f) in (("ab", Tab, (0, 1)), ("bc", Tbc, (1, 2)), ("ca", Tca, (2, 0))):
        xe, xf = xs[e], xs[f]
        print(f"N={N} P3 T_N(rho(T_{name})) = -(x_e x_f + 1/(x_e x_f) + x_f/x_e) * I:",
              iszero(cheb(M) + (xe*xf + 1/(xe*xf) + xf/xe)*sp.eye(N)))
    return al, be, ga, mono, redM

for N in (3, 5):
    run(N)

