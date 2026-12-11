# Exchange-symmetry test of the two-photon system gamma(phi)gamma(psi)=V^3 in H3(q): is the solution set
# closed under (phi <-> psi)? Exact route: all solutions at each rational q from the lex Groebner basis
# (FGLM), roots exact (CRootOf); the swapped point is tested against the equations EXACTLY (numerators
# reduced modulo the minimal polynomial of the root). See two_photon_exact.py. Replaces the random-start
# Newton search (retired to fsh-guts).
import sympy as sp
import two_photon_exact as T

for qq in [sp.Integer(2), sp.Rational(111, 100)]:
    S = T.ExactSolutions(qq)
    n = sum(1 for sol in S.sols if S.residuals_vanish(sol, sol[2][3:] + sol[2][:3]))
    print(qq, len(S.sols), 'closed under exchange:', n, flush=True)
