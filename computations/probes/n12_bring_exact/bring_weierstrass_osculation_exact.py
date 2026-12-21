"""N12 / O1 round 2, probe B: exact osculation data at Bring's Weierstrass points.

PREREGISTRATION (written 2026-12-18 before the first run).
Bring's curve C: p1 = p2 = p3 = 0 in P^4 (p_m = sum x_k^m); canonical, so H^0(K) = linear forms
mod p1 and div(l) = the hyperplane section l = 0 (degree 6).  tau = (12).
Claims to check exactly:
 B1. The tau-fixed points of C are the six points W = (1,1,b,c,d), (b,c,d) an ordering of the roots of
     f(t) = t^3 + 2t^2 + 3t + 4; f is irreducible over Q with discriminant -200 (not a square), so the
     splitting algebra Q[b,c,d]/(e1+2, e2-3, e3+4) is a field of degree 6 (Galois group S3).
     The 10 transpositions give 60 pairwise distinct fixed points (no point is fixed by two transpositions).
 B2. At W, T = (1,-1,0,0,0) spans the tangent direction, and the osculating plane is
     H_W = 2W - W^2 (componentwise), i.e.  x1 + x2 + sum_{k>=3} (2 w_k - w_k^2) x_k = 0.
     It is tau-invariant.  Exact local series in s (x1 = 1+s, x2 = 1-s) over the splitting field:
     H_W restricted to C has order exactly 4 at W (coefficients of s^0..s^3 vanish, s^4 does not).
 B3. The residual divisor D = H_W.C - 4W (degree 2, tau-invariant) contains no tau-fixed point:
     H_W(W') != 0 for each of the 5 other tau-fixed points W' (exact, nonzero normal form in the
     degree-6 field).  Hence D = Q + tau(Q) with Q != tau(Q): the zero profile of H_W is [4,1,1].
 B4. Bring's curve is smooth (exact: the singular locus of the cone in A^5 is the origin only).
Pass = B1..B4 all hold.  Together with the theoretical argument (tau-invariant forms have even order at
a tau-fixed point, so the 3-dim invariant subspace has orders {0,2,>=4}: every W is Weierstrass; the
Pluecker total weight g^3 - g = 60 then forces weight exactly 1 at each W and 0 elsewhere), this
excludes the profiles {6}, {1,5} (contact >= 5 nowhere) and {2,4} (the only contact-4 plane at W is H_W,
whose residual is reduced).
"""
import sympy as sp, json, sys, subprocess, itertools
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-rlqb)
b, c, d, s = sp.symbols('b c d s')
f = sp.Poly(sp.Symbol('t')**3 + 2*sp.Symbol('t')**2 + 3*sp.Symbol('t') + 4)
res = {}
res['f_irreducible'] = f.is_irreducible
res['disc_f'] = int(sp.discriminant(f.as_expr()))
res['disc_not_square'] = not sp.sqrt(sp.Integer(abs(res['disc_f']))).is_integer or res['disc_f'] < 0
GB = sp.groebner([b + c + d + 2, b*c + b*d + c*d - 3, b*c*d + 4], d, c, b, order='lex')
res['splitting_algebra_basis'] = [str(g) for g in GB.exprs]
def nf(e):
    num, den = sp.fraction(sp.together(sp.expand(e)))
    rn = GB.reduce(sp.expand(num))[1]; rd = GB.reduce(sp.expand(den))[1]
    return rn, rd
W = [1, 1, b, c, d]
# B1: W lies on C
res['B1_W_on_C'] = all(nf(sum(w**m for w in W))[0] == 0 for m in (1, 2, 3))
res['B1_one_not_root'] = f.eval(1) != 0
# B2
H = [2*w - w**2 for w in W]
res['B2_H_W(W)=0'] = nf(sum(h*w for h, w in zip(H, W)))[0] == 0
T = [1, -1, 0, 0, 0]
res['B2_T_tangent'] = all(nf(sum(m*w**(m-1)*t for w, t in zip(W, T)))[0] == 0 for m in (1, 2, 3))
# local series: x = (1+s, 1-s, y3, y4, y5), y = (b,c,d) + sum_{n>=1} Y_n s^n
N = 6
Y = [sp.symbols(f'y{n}_3:6') for n in range(1, N + 1)]
ys = [W[k] + sum(Y[n-1][k-2]*s**n for n in range(1, N + 1)) for k in (2, 3, 4)]
X = [1 + s, 1 - s] + ys
eqs = [sp.expand(sum(x**m for x in X)) for m in (1, 2, 3)]
sol = {}
for n in range(1, N + 1):
    lin = [sp.expand(e.coeff(s, n).subs(sol)) for e in eqs]
    A, rhs = sp.linear_eq_to_matrix(lin, list(Y[n-1]))
    v = A.LUsolve(rhs)
    for k in range(3):
        sol[Y[n-1][k]] = sp.simplify(v[k])
Hs = sp.expand(sum(h*x for h, x in zip(H, X)).subs(sol))
coeffs = []
for n in range(0, 6):
    cn = Hs.coeff(s, n)
    rn, rd = nf(cn)
    coeffs.append({'n': n, 'numerator_nf': str(rn), 'nonzero': rn != 0})
res['B2_series_coeffs'] = coeffs
res['B2_contact_exactly_4'] = all(not coeffs[n]['nonzero'] for n in range(4)) and coeffs[4]['nonzero']
# check odd order vanishing of x3..x5 (tau-invariance): Y_n = 0 for odd n
res['B2_invariant_coords_even'] = all(nf(sol[Y[n-1][k]])[0] == 0 for n in (1, 3, 5) for k in range(3))
# B3: other fixed points
vals = {}
for perm in itertools.permutations([b, c, d]):
    if perm == (b, c, d):
        continue
    Wp = [1, 1] + list(perm)
    rn, _ = nf(sum(h*w for h, w in zip(H, Wp)))
    vals[str(perm)] = {'H_W(W\')_nf': str(rn), 'nonzero': rn != 0}
    # exact rational norm as a second witness: product over the 6 embeddings = resultant chain
res['B3_values_at_other_fixed_points'] = vals
res['B3_no_fixed_point_in_residual'] = all(v['nonzero'] for v in vals.values())
# norms (exact rationals) of the 5 values, via numerical roots -> exact integer check by resultant
tt = sp.Symbol('t')
def norm(expr):
    # expr in b,c (after nf, d eliminated); N = Res_b(f(b), Res_c(q(b,c), expr))
    q = c**2 + (b + 2)*c + b**2 + 2*b + 3
    r1 = sp.resultant(q, expr, c)
    return sp.resultant(f.as_expr().subs(tt, b), r1, b)
res['B3_norms'] = {k: str(sp.factor(norm(sp.sympify(v["H_W(W')_nf"])))) for k, v in vals.items()}
# 60 distinct points: a point fixed by (12) and another transposition would have a repeated root or root 1
res['B1_60_distinct'] = res['B1_one_not_root'] and res['disc_f'] != 0
# B4 smoothness via Singular (exact over Q)
sing = '''ring r=0,(x1,x2,x3,x4,x5),dp; ideal I=x1+x2+x3+x4+x5, x1^2+x2^2+x3^2+x4^2+x5^2, x1^3+x2^3+x3^3+x4^3+x5^3;
ideal J=I+minor(jacob(I),3); ideal S=std(J); dim(S); quit;'''
out = subprocess.run(['Singular', '-q'], input=sing, capture_output=True, text=True).stdout.strip()
res['B4_singular_locus_affine_dim'] = out
res['B4_smooth'] = out.strip() == '0'
res['pass'] = all(res[k] for k in ['f_irreducible', 'disc_not_square', 'B1_W_on_C', 'B1_60_distinct', 'B2_H_W(W)=0',
                                   'B2_T_tangent', 'B2_contact_exactly_4', 'B2_invariant_coords_even',
                                   'B3_no_fixed_point_in_residual', 'B4_smooth'])
json.dump(q0_stamped(res, "independent", 'exact algebra on the Bring curve (sympy/flint); reads no q0'), open(sys.argv[1] if len(sys.argv) > 1 else 'bring-weierstrass-osculation-exact.witness.json', 'w'),
          indent=1, default=str)
print(json.dumps(res, indent=1, default=str))
