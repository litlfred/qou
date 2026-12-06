"""T5 two-parameter Hecke, exact sympy. See PREREGISTRATION.md (written before this ran)."""
import itertools
import sympy as sp

t1, t2, z, lam, r, a, b, s, ep = sp.symbols('t1 t2 z lam r a b s ep')
res = {}


def chk(name, cond):
    res[name] = bool(cond)
    print(name, 'PASS' if cond else 'FAIL')


# ---------- H_3(t1,t2): basis T_w, w in S3 as permutation tuples ----------
def length(p):
    return sum(1 for i in range(3) for j in range(i + 1, 3) if p[i] > p[j])


def rmul_perm(p, i):  # p * s_i (swap positions i-1,i)
    q = list(p)
    q[i - 1], q[i] = q[i], q[i - 1]
    return tuple(q)


ID = (0, 1, 2)
BASIS_WORDS = {(): ID}
for wd in [(1,), (2,), (1, 2), (2, 1), (1, 2, 1)]:
    p = ID
    for g in wd:
        p = rmul_perm(p, g)
    BASIS_WORDS[wd] = p
PERM2WORD = {p: wd for wd, p in BASIS_WORDS.items()}


def make_alg(T1, T2):
    S, P = T1 + T2, T1 * T2

    def rgen(x, i):  # x * sigma_i
        out = {}
        for p, c in x.items():
            pp = rmul_perm(p, i)
            if length(pp) > length(p):
                out[pp] = out.get(pp, 0) + c
            else:
                out[p] = out.get(p, 0) + S * c
                out[pp] = out.get(pp, 0) - P * c
        return {k: sp.expand(v) for k, v in out.items() if sp.expand(v) != 0}

    def mul(x, y):
        tot = {}
        for pv, cv in y.items():
            cur = dict(x)
            for g in PERM2WORD[pv]:
                cur = rgen(cur, g)
            for k, v in cur.items():
                tot[k] = tot.get(k, 0) + cv * v
        return {k: sp.expand(v) for k, v in tot.items() if sp.expand(v) != 0}

    def gen(i, sign):
        if sign > 0:
            return {BASIS_WORDS[(i,)]: sp.Integer(1)}
        return {ID: S / P, BASIS_WORDS[(i,)]: -1 / P}

    def word(wd):
        x = {ID: sp.Integer(1)}
        for g in wd:
            x = mul(x, gen(abs(g), 1 if g > 0 else -1))
        return x

    return mul, gen, word


def tr_basis(Z, T1, T2):
    S, P = T1 + T2, T1 * T2
    return {ID: 1, BASIS_WORDS[(1,)]: Z, BASIS_WORDS[(2,)]: Z, BASIS_WORDS[(1, 2)]: Z**2,
            BASIS_WORDS[(2, 1)]: Z**2, BASIS_WORDS[(1, 2, 1)]: Z * (S * Z - P)}


def tr(x, Z, T1, T2):
    tb = tr_basis(Z, T1, T2)
    return sp.simplify(sum(c * tb[p] for p, c in x.items()))


mul, gen, word = make_alg(t1, t2)
# A1: relations + cyclicity
sg = {i: gen(i, 1) for i in (1, 2)}
quad = lambda x: sp.simplify  # noqa
ok = True
for i in (1, 2):
    sq = mul(sg[i], sg[i])
    rhs = {}
    for k, v in sg[i].items():
        rhs[k] = rhs.get(k, 0) + (t1 + t2) * v
    rhs[ID] = rhs.get(ID, 0) - t1 * t2
    ok &= all(sp.simplify(sq.get(k, 0) - rhs.get(k, 0)) == 0 for k in set(sq) | set(rhs))
    inv = mul(sg[i], gen(i, -1))
    ok &= (inv == {ID: 1})
chk('A1a_quadratic_and_inverse', ok)
b1 = mul(mul(sg[1], sg[2]), sg[1]); b2 = mul(mul(sg[2], sg[1]), sg[2])
chk('A1b_braid_relation', all(sp.simplify(b1.get(k, 0) - b2.get(k, 0)) == 0 for k in set(b1) | set(b2)))
basis_elems = [{p: sp.Integer(1)} for p in BASIS_WORDS.values()]
cyc = True
for x, y in itertools.product(basis_elems, repeat=2):
    cyc &= sp.simplify(tr(mul(x, y), z, t1, t2) - tr(mul(y, x), z, t1, t2)) == 0
chk('A1c_trace_is_cyclic_all_36_pairs', cyc)

W = ((t1 + t2) - z) / (t1 * t2)


def writhe(wd): return sum(1 if g > 0 else -1 for g in wd)


def Y(wd, n, Z, T1, T2):
    mul_, gen_, word_ = make_alg(T1, T2)
    e = writhe(wd)
    Wv = ((T1 + T2) - Z) / (T1 * T2)
    return sp.simplify(tr(word_(wd), Z, T1, T2) * Z**sp.Rational(-(n - 1 + e), 2) * Wv**sp.Rational(-(n - 1 - e), 2))


words = [(1, -2), (1, 2), (1, 1, 1, -2), (1, 2, -1, -2), (1, 1, -2, -2), (1, 2, 1, 2, 1, 2)]
# A2 Markov stabilisation: Y_3(beta s2^{+-1}) = Y_2(beta), beta in B2 = <s1>; H_2 trace: tr(s1^k) via same formulas
mulH2 = None


def Y2(k):  # beta = sigma_1^k in B_2, n = 2, trace on H_2 = restriction
    x = {ID: sp.Integer(1)}
    for _ in range(abs(k)):
        x = mul(x, gen(1, 1 if k > 0 else -1))
    e = k
    return sp.simplify(tr(x, z, t1, t2) * z**sp.Rational(-(1 + e), 2) * W**sp.Rational(-(1 - e), 2))


ok = True
for k in (1, 3, -1, -3):
    for sgn in (1, -1):
        wd = tuple([1 if k > 0 else -1] * abs(k)) + (2 * sgn,)
        ok &= sp.simplify(Y(wd, 3, z, t1, t2) - Y2(k)) == 0
chk('A2_markov_stabilisation', ok)

# A3 homogeneity degree 0; decoy raw trace degree e
ok = True
for wd in words:
    y = Y(wd, 3, z, t1, t2)
    ok &= sp.simplify(y.subs({t1: lam * t1, t2: lam * t2, z: lam * z}, simultaneous=True) - y) == 0
chk('A3_Y_degree_zero', ok)
dec = True
for wd in words:
    raw = tr(word(wd), z, t1, t2)
    ratio = sp.simplify(raw.subs({t1: lam * t1, t2: lam * t2, z: lam * z}, simultaneous=True) / raw)
    dec &= sp.simplify(ratio - lam**writhe(wd)) == 0
chk('A3_decoy_raw_trace_scales_as_lam^e', dec)

# A4 TL tie: find p with sigma_i p = t2 p ; tr(p)=0
cs = sp.symbols('c0:6')
pvec = {p: c for p, c in zip(BASIS_WORDS.values(), cs)}
eqs = []
for i in (1, 2):
    lhs = mul(sg[i], pvec)
    for k in set(lhs) | set(pvec):
        eqs.append(sp.expand(lhs.get(k, 0) - t2 * pvec.get(k, 0)))
sol = sp.solve(eqs, cs, dict=True)[0]
free = [c for c in cs if c not in sol]
pv = {p: sp.simplify(sol.get(c, c)) for p, c in pvec.items()}
print('sign-idempotent direction params free:', free)
trp = sp.simplify(tr(pv, z, t1, t2))
zstar = sp.solve(trp, z)
print('tr(p)=0 solutions for z:', [sp.factor(v) for v in zstar])
print("NOTE: root z=t1 is the trivial-character trace (Y==1 for all words), discarded; faithful root used")
zs = [v for v in zstar if sp.simplify(v - t1) != 0][0]
chk('A4a_zstar_homogeneous_degree1', sp.simplify(zs.subs({t1: lam * t1, t2: lam * t2}, simultaneous=True) - lam * zs) == 0)
ok = True
outs = []
for wd in words:
    y = Y(wd, 3, zs, t1, t2)
    yr = sp.simplify(y.subs(t1, r * t2))
    outs.append((wd, sp.factor(yr)))
    ok &= t2 not in yr.free_symbols
chk('A4b_Y_at_zstar_function_of_r_only', ok)
for wd, yr in outs:
    print('   Y', wd, '=', yr)
for name, zd in (('z=2', sp.Integer(2)), ('z=t1+t2+1', t1 + t2 + 1)):
    dep = False
    for wd in words:
        y = Y(wd, 3, zd, t1, t2)
        yr = sp.simplify(y.subs(t1, r * t2))
        dep |= t2 in yr.free_symbols
    chk('A4_decoy_' + name + '_depends_on_both', dep)

# A5 mismatched quadratic relations: derive (a-b) s1s2s1 = (c-d) s2s1
# Noncommutative rewriting on words over {1,2}: s1^2 = a s1 - c, s2^2 = b s2 - d, braid 121=212.
A_, B_, C_, D_ = sp.symbols('A B C D')  # sigma1^2 = A s1 - C ; sigma2^2 = B s2 - D


def nf(poly):  # poly: dict word(tuple)->coef; rewrite 11,22,212->121
    changed = True
    while changed:
        changed = False
        new = {}
        for wd, c in poly.items():
            for i in range(len(wd) - 1):
                if wd[i] == wd[i + 1]:
                    g = wd[i]
                    cc, dd = (A_, C_) if g == 1 else (B_, D_)
                    for repl, co in (((g,), cc), ((), -dd)):
                        w2 = wd[:i] + repl + wd[i + 2:]
                        new[w2] = new.get(w2, 0) + c * co
                    changed = True
                    break
            else:
                for i in range(len(wd) - 2):
                    if wd[i:i + 3] == (2, 1, 2):
                        w2 = wd[:i] + (1, 2, 1) + wd[i + 3:]
                        new[w2] = new.get(w2, 0) + c
                        changed = True
                        break
                else:
                    new[wd] = new.get(wd, 0) + c
        poly = {k: sp.expand(v) for k, v in new.items() if sp.expand(v) != 0}
    return poly


# s1 * (121 = 212) * ... : compute 1*(1,2,1) -> and 1,2,1,2 two ways
lhs = nf({(1, 1, 2, 1): 1})        # s1^2 s2 s1
rhs = nf({(1, 2, 1, 2): 1})        # s1 s2 s1 s2 : (121)2 -> via braid (212)2 = 21 22
rhs2 = nf({(2, 1, 2, 2): 1})
diff = {}
for k in set(lhs) | set(rhs2):
    diff[k] = sp.expand(lhs.get(k, 0) - rhs2.get(k, 0))
diff = {k: v for k, v in diff.items() if v != 0}
print('relation derived (coeffs on normal-form words):', diff)
expected = {(1, 2, 1): A_ - B_, (2, 1): -(C_ - D_)}
chk('A5a_derived_(A-B)s121=(C-D)s21', all(sp.simplify(diff.get(k, 0) - v) == 0 for k, v in expected.items()) and set(diff) == set(expected))
sub = {k: sp.simplify(v.subs({B_: A_, D_: C_})) for k, v in diff.items()}
chk('A5b_obstruction_vanishes_when_A=B_and_C=D', all(v == 0 for v in sub.values()))
print('A5: if (A,C)!=(B,D) the algebra satisfies (A-B)*s1s2s1 = (C-D)*s2s1, a relation among basis words: dimension < 6')

# ---------- Reading B: Deligne product ----------
def zstar_of(T1, T2):
    return sp.simplify(zs.subs({t1: T1, t2: T2}, simultaneous=True))


def Yab(wd, A_p):
    T1, T2 = A_p, -1 / A_p
    return sp.simplify(Y(wd, 3, zstar_of(T1, T2), T1, T2))


def Tab(wd, aa, bb):
    return sp.simplify(Yab(wd, aa) * Yab(wd, bb))


# B2 eigenvalues
ev = [a * b, 1 / (a * b), -a / b, -b / a]
chk('B2a_mixed_discrim', sp.simplify((-a / b) - (-b / a) - (b**2 - a**2) / (a * b)) == 0)
chk('B2b_pure_channels_distinct_generic', sp.simplify(a * b - 1 / (a * b)) != 0)
# check these are the eigenvalues of kron of 2x2 Hecke matrices
M = lambda x: sp.Matrix([[x, 0], [0, -1 / x]])
K = sp.kronecker_product(M(a), M(b))
chk('B2c_kron_spectrum', sorted(map(str, K.eigenvals().keys())) == sorted(map(str, [sp.simplify(e_) for e_ in ev])) or
    set(sp.simplify(k_) for k_ in K.eigenvals().keys()) == set(sp.simplify(e_) for e_ in ev))

Bwords = [(1, -2), (1, 2, -1, -2), (1, 1, -2, -2), (1, 1, 1, -2), (1, 2, 1, 2, 1, 2)]
Tvals = {wd: Tab(wd, a, b) for wd in Bwords}
sym = all(sp.simplify(Tvals[wd] - Tvals[wd].subs({a: b, b: a}, simultaneous=True)) == 0 for wd in Bwords)
chk('B1_symmetric_a<->b', sym)
# decoy asymmetric
asym = sp.simplify(Yab((1, -2), a) * Yab((1, 1, 1, -2), b))
chk('B1_decoy_asymmetric_is_not_symmetric', sp.simplify(asym - asym.subs({a: b, b: a}, simultaneous=True)) != 0)

# B3 even in ep
ok1, nz2 = True, False
for wd in Bwords:
    f = Tvals[wd].subs({a: s * (1 + ep), b: s * (1 - ep)}, simultaneous=True)
    d1 = sp.simplify(sp.diff(f, ep).subs(ep, 0))
    d2_ = sp.simplify(sp.diff(f, ep, 2).subs(ep, 0))
    print('   B3', wd, 'd1=', d1, ' d2=', sp.factor(d2_))
    ok1 &= d1 == 0
    nz2 |= d2_ != 0
chk('B3a_first_derivative_zero_at_a=b', ok1)
chk('B3b_second_derivative_nonzero_some_word', nz2)
fdec = asym.subs({a: s * (1 + ep), b: s * (1 - ep)}, simultaneous=True)
chk('B3_decoy_asymmetric_first_derivative_nonzero', sp.simplify(sp.diff(fdec, ep).subs(ep, 0)) != 0)

# B4 function of ab alone / a/b alone?
c_, u_ = sp.symbols('c u')
fa = fb = True
for wd in Bwords:
    T = Tvals[wd]
    Tc = sp.simplify(T.subs(b, c_ / a))
    Tu = sp.simplify(T.subs(b, a / u_))
    fa &= a not in Tc.free_symbols
    fb &= a not in Tu.free_symbols
chk('B4a_T_is_NOT_function_of_ab_alone', not fa)
chk('B4b_T_is_NOT_function_of_a/b_alone', not fb)
# decoy: Y_c(beta) with c=ab symbolic is a function of ab alone
dd = sp.simplify(Yab((1, -2), a * b).subs(b, c_ / a))
chk('B4_decoy_function_of_ab_passes_detector', a not in dd.free_symbols)
# does T depend on (ab, a/b) jointly as a symmetric pair? report which words depend on a/b at fixed ab
print('B4 note: T((1,-2)) =', sp.factor(Tvals[(1, -2)]))
print('SUMMARY', res)
print('ALL PASS' if all(res.values()) else 'SOME FAIL')
