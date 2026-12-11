"""Exact probe: what the spectrum of the braid (Hecke) algebra can and cannot say
about colour values.  Issue/PR: see docs/audits/2026-12-05-colour-flavour-spectral-labels.md.

Arithmetic: sympy Rational only (no float64).  No measured values enter.

Setting: W = C^3 with the Jimbo Hecke braiding  R e_i⊗e_i = q e_i⊗e_i,
R e_i⊗e_j = e_j⊗e_i (i<j),  R e_j⊗e_i = e_i⊗e_j + (q-1/q) e_j⊗e_i (i<j).
sigma_1 = R⊗1, sigma_2 = 1⊗R on W^{⊗3} (dim 27).  Jucys–Murphy: L2=s1^2, L3=s2 s1^2 s2.
"""
import itertools, sys
from sympy import Rational, Matrix, eye, zeros, kronecker_product as kp, symbols, simplify

def R_matrix(q, N=3):
    idx = {(i, j): i * N + j for i in range(N) for j in range(N)}
    M = zeros(N * N, N * N)
    h = q - 1 / q
    for i in range(N):
        M[idx[(i, i)], idx[(i, i)]] = q
        for j in range(i + 1, N):
            M[idx[(j, i)], idx[(i, j)]] = 1          # e_i⊗e_j -> e_j⊗e_i
            M[idx[(i, j)], idx[(j, i)]] = 1          # e_j⊗e_i -> e_i⊗e_j + h e_j⊗e_i
            M[idx[(j, i)], idx[(j, i)]] = h
    return M

def check(name, ok):
    print(("PASS " if ok else "FAIL ") + name)
    return ok

def main():
    allok = True
    for q in (Rational(2), Rational(3, 2)):
        N = 3
        R = R_matrix(q)
        I3 = eye(N)
        s1, s2 = kp(R, I3), kp(I3, R)
        d = N ** 3
        allok &= check(f"q={q}: Hecke (s-q)(s+1/q)=0", (s1 - q * eye(d)) * (s1 + eye(d) / q) == zeros(d, d))
        allok &= check(f"q={q}: braid s1 s2 s1 = s2 s1 s2", s1 * s2 * s1 == s2 * s1 * s2)
        L2 = s1 * s1
        L3 = s2 * s1 * s1 * s2
        allok &= check(f"q={q}: JM elements commute", L2 * L3 == L3 * L2)
        # weight of basis vector (i1,i2,i3)
        basis = list(itertools.product(range(N), repeat=3))
        def wt(b):
            return tuple(sum(1 for x in b if x == c) for c in range(N))
        # candidate joint eigenvalues (L2, L3) = (q^{2 c2}, q^{2 c3}) with contents c2 in {1,-1}, c3 in {2,0,-2}
        cands = {
            "(3)   contents 0,1,2 ": (q**2, q**4),
            "(2,1) contents 0,1,-1": (q**2, q**-2),
            "(2,1) contents 0,-1,1": (q**-2, q**2),
            "(1^3) contents 0,-1,-2": (q**-2, q**-4),
        }
        tot = 0
        print(f"  joint JM eigenspaces on W^⊗3 at q={q}, split by colour weight (n_1,n_2,n_3):")
        for lab, (a, b) in cands.items():
            row = {}
            dim = 0
            for mu in sorted({wt(x) for x in basis}):
                ids = [k for k, x in enumerate(basis) if wt(x) == mu]
                sub = lambda M: M.extract(ids, ids)
                A = (sub(L2) - a * eye(len(ids))).col_join(sub(L3) - b * eye(len(ids)))
                m = len(ids) - A.rank()
                if m:
                    row[mu] = m
                    dim += m
            tot += dim
            print(f"    {lab}: dim {dim}; weight multiplicities {row}")
            if lab.startswith("(1^3)"):
                allok &= check("(1^3): one state, weight (1,1,1)", dim == 1 and row == {(1, 1, 1): 1})
            if lab.startswith("(3)"):
                allok &= check("(3): dim 10 (Sym^3 W)", dim == 10)
            if lab.startswith("(2,1)"):
                allok &= check("(2,1) tableau: dim 8", dim == 8)
        allok &= check("joint eigenspaces exhaust W^⊗3 (27)", tot == 27)
        # sign character: sigma acts by -1/q on the antisymmetric vector
        K = (s1 - q * eye(d)).col_join(s2 - q * eye(d))
        ker_sym = d - K.rank()
        K2 = (s1 + eye(d) / q).col_join(s2 + eye(d) / q)
        ker_asym = d - K2.rank()
        allok &= check(f"q={q}: dim ker(s+1/q) common = 1 (colour singlet Λ^3 W, sign character -1/q)", ker_asym == 1)
        allok &= check(f"q={q}: dim ker(s-q) common = 10 (Sym^3 W)", ker_sym == 10)

    # Commutant argument, exact: Cartan K_c acts as q^{n_c} on weight vectors and commutes with sigma.
    q = Rational(2)
    R = R_matrix(q); I3 = eye(3)
    s1 = kp(R, I3)
    basis = list(itertools.product(range(3), repeat=3))
    Kc = []
    for c in range(3):
        Kc.append(Matrix.diag(*[q ** sum(1 for x in b if x == c) for b in basis]))
    allok &= check("Cartan K_c commute with sigma_1 (weights live on the commutant side)",
                   all(k * s1 == s1 * k for k in Kc))

    # Product labelling quark = W⊠V: sigma acts as R_W(a) ⊗ R_V(b) on pairs; its spectrum.
    print("product label: eigenvalues of one sigma on a quark pair are {a,-1/a}×{b,-1/b}")
    a, b = symbols("a b")
    ev = [a * b, -a / b, -b / a, 1 / (a * b)]
    for (x, y, nm) in [(Rational(2), Rational(3), "a=2,b=3 (different parameters)"),
                       (Rational(2), Rational(2), "a=b=2 (same parameter)")]:
        vals = [e.subs({a: x, b: y}) for e in ev]
        distinct = len(set(vals)) == 4
        print(f"  {nm}: {vals}  distinct={distinct}")
    allok &= check("a≠±b: four (colour,weak) pair channels are separated by sigma alone",
                   len({e.subs({a: Rational(2), b: Rational(3)}) for e in ev}) == 4)
    allok &= check("a=b: the two mixed channels (S,A),(A,S) coincide at eigenvalue -1",
                   len({e.subs({a: Rational(2), b: Rational(2)}) for e in ev}) == 3)

    # Annular (type-B) relation: can a diagonal colour operator X=diag(Q1,Q2,Q3) on W satisfy
    # X1 sigma X1 sigma = sigma X1 sigma X1 with the corpus braiding?  (symbolic q)
    from sympy import factor, solve, symbols as _sy
    qs = _sy("q", positive=True)
    Rs = R_matrix(qs)
    Qs = _sy("Q1:4")
    X1 = kp(Matrix.diag(*Qs), eye(3))
    E = X1 * Rs * X1 * Rs - Rs * X1 * Rs * X1
    eqs = sorted({str(factor(e)) for e in E if e != 0})
    print("annular relation residuals:", eqs)
    from sympy import sympify
    sols = solve([sympify(e) for e in eqs], Qs, dict=True)
    print("solutions:", sols)
    invertible = [t for t in sols if all(t.get(Q, Q) != 0 for Q in Qs)]
    allok &= check("every invertible diagonal solution has Q1=Q2=Q3 (scalar): annular X cannot split colours on W",
                   all(len({t.get(Q, Q) for Q in Qs}) == 1 for t in invertible) and len(invertible) >= 1)
    allok &= check("non-invertible solutions exist only with zero eigenvalues (projector-type, not group elements)",
                   all(any(t.get(Q, Q) == 0 for Q in Qs) for t in sols if t not in invertible))

    print("ALL PASS" if allok else "SOME FAIL")
    return 0 if allok else 1

if __name__ == "__main__":
    sys.exit(main())
