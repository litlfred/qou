"""T6 rank-2 (A2 / sl_3) analogue of o = tanh lambda. Exact sympy / Fraction. See PREREGISTRATION.md."""
import sympy as sp
from fractions import Fraction

res = {}


def chk(name, cond):
    res[name] = bool(cond)
    print(name, 'PASS' if cond else 'FAIL')


# ---- C0 sl_2 control: o = Delta/chi with x=(q,1/q) ----
q, qp = sp.symbols('q qp', positive=True)
o2 = lambda x: (x - 1 / x) / (x + 1 / x)
chk('C0a_sl2_Delta_over_chi_is_tanh', sp.simplify(o2(q) - (q**2 - 1) / (q**2 + 1)) == 0)
chk('C0b_sl2_addition_law', sp.simplify(o2(q * qp) - (o2(q) + o2(qp)) / (1 + o2(q) * o2(qp))) == 0)
c0 = sp.symbols('c0')
sols = sp.solve(sp.Eq(o2(q), c0), q)
chk('C0c_sl2_o_injective_on_torus_(one_solution_with_q>0)', len([s_ for s_ in sols if sp.simplify(s_.subs(c0, sp.Rational(1, 3))).is_positive]) == 1)

# ---- sl_3 ----
A, B, Ap, Bp = sp.symbols('A B Ap Bp')


def xs(a_, b_): return (a_, b_, 1 / (a_ * b_))


def Delta(a_, b_):
    x1, x2, x3 = xs(a_, b_)
    return (x1 / x3) * (1 - x2 / x1) * (1 - x3 / x2) * (1 - x3 / x1)


def chi1(a_, b_): return sum(xs(a_, b_))
def chi2(a_, b_): return sum(1 / x for x in xs(a_, b_))


O1 = lambda a_, b_: sp.together(Delta(a_, b_) / chi1(a_, b_))
O2 = lambda a_, b_: sp.together(Delta(a_, b_) / chi2(a_, b_))
# W-sign sanity: Delta antisymmetric under swapping x1<->x2 (A,B)->(B,A) is NOT a swap of x1,x2 with x3 fixed? it is (x3=1/(AB) symmetric)
chk('C_sanity_Delta_antisym_transposition', sp.simplify(Delta(A, B) + Delta(B, A)) == 0)
chk('C_sanity_chi_symmetric', sp.simplify(chi1(A, B) - chi1(B, A)) == 0)
# sl_2-limit sanity (principal subtorus)
print('O1 on principal subtorus x=(q^2,1,q^-2), A=q^2,B=1:', sp.factor(O1(q**2, 1)))

F1 = lambda: O1(A * Ap, B * Bp)
F2 = lambda: O2(A * Ap, B * Bp)
vars4 = [A, B, Ap, Bp]


def rank_at(funcs, pt):
    J = sp.Matrix([[sp.diff(f, v) for v in vars4] for f in funcs]).subs(pt)
    return J.rank()


pt = {A: sp.Rational(2), B: sp.Rational(3), Ap: sp.Rational(5), Bp: sp.Rational(7, 2)}
pt2 = {A: sp.Rational(3, 2), B: sp.Rational(5, 7), Ap: sp.Rational(11, 3), Bp: sp.Rational(2, 9)}
# C1 dominant
J2 = sp.Matrix([[sp.diff(f, v) for v in (A, B)] for f in (O1(A, B), O2(A, B))])
chk('C1_O_dominant_rank2', J2.subs({A: 2, B: 3}).rank() == 2 and J2.subs({A: sp.Rational(3, 2), B: sp.Rational(5, 7)}).rank() == 2)
# C2 NOT componentwise
r_main = [rank_at([F1(), O1(A, B), O1(Ap, Bp)], p_) for p_ in (pt, pt2)]
r_main2 = [rank_at([F2(), O2(A, B), O2(Ap, Bp)], p_) for p_ in (pt, pt2)]
print('rank (O1(nu nu\'), O1(nu), O1(nu\')) at 2 pts:', r_main, ' for O2:', r_main2)
chk('C2_not_componentwise_rank3', all(r == 3 for r in r_main + r_main2))
# decoy: naive Cayley coordinates on simple-root values
def cay(a_, b_):
    x1, x2, x3 = xs(a_, b_)
    y1, y2 = x1 / x2, x2 / x3
    return ((y1 - 1) / (y1 + 1), (y2 - 1) / (y2 + 1))
# group law for y: y_i multiply; so componentwise by construction; test function-of-own-coordinate:
Cf = [cay(A * Ap, B * Bp)[0], cay(A, B)[0], cay(Ap, Bp)[0]]
r_dec = [rank_at(Cf, p_) for p_ in (pt, pt2)]
print('decoy Cayley rank:', r_dec)
chk('C2_decoy_cayley_componentwise_rank2', all(r == 2 for r in r_dec))
# also decoy must satisfy the exact hyperbolic law
y1f = lambda a_, b_: xs(a_, b_)[0] / xs(a_, b_)[1]
c1 = lambda a_, b_: (y1f(a_, b_) - 1) / (y1f(a_, b_) + 1)
chk('C2_decoy_cayley_satisfies_hyperbolic_law_exactly',
    sp.simplify(c1(A * Ap, B * Bp) - (c1(A, B) + c1(Ap, Bp)) / (1 + c1(A, B) * c1(Ap, Bp))) == 0)

# C3 deck transformation: cyclic perm g of (x1,x2,x3): (A,B) -> (B, 1/(AB))
g = lambda a_, b_: (b_, 1 / (a_ * b_))
ok = True
for p_ in (pt, pt2):
    a0, b0 = p_[A], p_[B]
    ga, gb = g(a0, b0)
    ok &= sp.simplify(O1(ga, gb) - O1(a0, b0)) == 0 and sp.simplify(O2(ga, gb) - O2(a0, b0)) == 0
chk('C3a_O_invariant_under_cyclic_perm_exact', ok)
vals = []
for p_ in (pt, pt2):
    a0, b0, a1, b1 = p_[A], p_[B], p_[Ap], p_[Bp]
    ga, gb = g(a0, b0)
    v_plain = O1(a0 * a1, b0 * b1)
    v_g = O1(ga * a1, gb * b1)
    vals.append((sp.nsimplify(v_plain), sp.nsimplify(v_g)))
    print('   O1(nu.nu\') =', v_plain, '  O1(g nu.nu\') =', v_g)
chk('C3b_addition_law_multivalued_(same_O(nu)_different_O(nu.nu\'))', all(sp.simplify(x - y_) != 0 for x, y_ in vals))
# C3 decoy: Cayley / sl_2 o have no such deck: check cay(g nu) != cay(nu)
a0, b0 = pt[A], pt[B]
ga, gb = g(a0, b0)
chk('C3_decoy_cayley_distinguishes_g_nu_from_nu', sp.simplify(cay(ga, gb)[0] - cay(a0, b0)[0]) != 0)

# C4 degree of O: count solutions of O(A,B)=O(a0,b0) over C via Groebner basis at rational point
a0, b0 = sp.Rational(2), sp.Rational(3)
c1v, c2v = O1(a0, b0), O2(a0, b0)
n1, d1 = sp.fraction(sp.together(O1(A, B) - c1v))
n2, d2 = sp.fraction(sp.together(O2(A, B) - c2v))
tt = sp.symbols('tt')
G = sp.groebner([sp.numer(sp.together(O1(A, B) - c1v)), sp.numer(sp.together(O2(A, B) - c2v)), tt * A * B * sp.denom(sp.together(chi1(A, B))) * sp.denom(sp.together(chi2(A, B))) - 1], tt, A, B, order='grevlex')
# count solutions = dimension of quotient (zero-dimensional radical?) compute via lex groebner + counting monomials not in leading ideal
from sympy.polys.orderings import grevlex
lms = [sp.Poly(p_, tt, A, B).monoms(order='grevlex')[0] for p_ in G.exprs]
# standard monomials count (zero-dimensional ideal)
def count_std(lms, bound=40):
    cnt = 0
    import itertools
    for e in itertools.product(range(bound), repeat=3):
        if not any(all(e[i] >= m[i] for i in range(3)) for m in lms):
            cnt += 1
            if cnt > 5000:
                return None
    return cnt
nstd = count_std(lms)
print('C4: dim of quotient (solutions of O(nu)=O(nu0) counted with multiplicity) =', nstd)
sols_rat = [(sp.Rational(2), sp.Rational(3))]
# list explicit roots
Gl = sp.groebner(G.exprs, tt, A, B, order='lex')
print('C4: lex basis last poly (in B):', sp.factor(Gl.exprs[-1]))
print('SUMMARY', res)
print('ALL PASS' if all(res.values()) else 'SOME FAIL')
