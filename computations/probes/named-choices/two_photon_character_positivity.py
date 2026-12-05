# Character positivity of the two-photon solutions gamma(phi)gamma(psi)=V^3 in H3(q), on the faithful rep
# triv+sign+2-dim. Exact route: all solutions at each rational q come from the lex Groebner basis (FGLM)
# of the system, eliminant factored over QQ, roots exact (CRootOf); see two_photon_exact.py. Replaces the
# random-start Newton search (old version retired to fsh-guts retired-probes/two-photon-numeric).
# Numbers below are display-only evaluations of exact algebraic numbers.
import sympy as sp
import two_photon_exact as T

for qq in [sp.Integer(2), sp.Rational(111, 100)]:
    S = T.ExactSolutions(qq)
    print('q=', qq, '(%d solutions, exact)' % len(S.sols))
    # real solutions first, ordered by p01, as in a deterministic listing
    for sol in sorted(S.sols, key=lambda s: (not S.is_real(s), sp.N(sp.re(s[1]), 30), sp.N(sp.im(s[1]), 30))):
        co = sol[2]
        if S.is_real(sol):
            neutral = all(S.is_zero(sol, co[i]) for i in (0, 1, 3, 4))
            ca = T.chars(qq, *co[0:3]); cb = T.chars(qq, *co[3:6])
            print('real', 'neutral' if neutral else 'non-neutral',
                  [sp.N(x, 5) for x in ca], [sp.N(x, 5) for x in cb])
        else:
            print('complex')
