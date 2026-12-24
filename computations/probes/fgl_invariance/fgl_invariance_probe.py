"""Exact probe for PREREGISTRATION.md. sympy only, no floats, no data."""
import sympy as sp
q, s, t, x, y = sp.symbols('q s t x y', positive=True)
Z = sp.symbols('Z')
h = q - 1/q; b2 = q + 1/q; o = (q**2-1)/(q**2+1); zD = q**3/(q**2+1)
bar = lambda f: sp.simplify(sp.sympify(f).subs(q, 1/q))
iszero = lambda f: sp.simplify(f) == 0
is_even = lambda f: iszero(bar(f) - f)
is_odd = lambda f: iszero(bar(f) + f)
def parity(f):
    return 'even' if is_even(f) else 'odd' if is_odd(f) else 'neither'
R = {}
def rec(k, v, note=''):
    R[k] = bool(v); print(f'[{"PASS" if v else "FAIL"}] {k} {note}')

# P1
Fh = lambda a, b: a + b - a*b
Fo = lambda a, b: (a + b)/(1 + a*b)
phi = lambda u: (1-(1-u)**2)/(1+(1-u)**2)
p1a = iszero(phi(Fh(s, t)) - Fo(phi(s), phi(t)))
p1b = sp.simplify(sp.diff(phi(s), s).subs(s, 0)) == 1
p1c = iszero(phi(1-1/q) - o)
phi2 = lambda u: (1-(1-u)**4)/(1+(1-u)**4)
p1d = iszero(phi2(Fh(s, t)) - Fo(phi2(s), phi2(t))) and sp.simplify(sp.diff(phi2(s), s).subs(s, 0)) == 2  # PREREG ERROR: decoy IS an iso (tangent 2, i.e. non-strict); fails only strictness
rec('P1 phi strict iso, tangent 1, phi(hb)=o; decoy is iso but tangent 2 (non-strict)', p1a and p1b and p1c and p1d, f'(iso={p1a}, tangent={p1b}, phi(hb)=o:{p1c}, decoy_iso_with_tangent_2={p1d})')

# P2
inv_h = lambda u: -u/(1-u)
p2a = iszero(Fh(s, inv_h(s)))
p2b = iszero(Fo(s, -s))
bar_hb = bar(1-1/q)             # hb(1/q) = 1-q
hb = 1-1/q
p2c = iszero(bar_hb - inv_h(hb)) and is_odd(o)
p2d = not iszero(bar_hb + hb)
rec('P2 bar = formal inverse in both coordinates; decoy hb->-hb fails', p2a and p2b and p2c and p2d)

# P3
tab = {'o': o, 'h': h, '[2]': b2, '[3]': q**2+1+q**-2, '[4]': q**3+q+1/q+q**-3, 'hb': hb, 'zD': zD, 'z_D(1/q)z_D(q)': zD*bar(zD)}
par = {k: parity(v) for k, v in tab.items()}
print('  parity table', par)
zD_odd = sp.simplify((zD - bar(zD))/2); zD_even = sp.simplify((zD + bar(zD))/2)
p3a = (par['o'] == par['h'] == 'odd' and par['[2]'] == par['[3]'] == par['[4]'] == 'even' and par['hb'] == 'neither' and par['zD'] == 'neither')
p3b = iszero(zD_odd - h/2) and iszero(zD_even - (b2/2 - 1/b2))
p3c = iszero(zD - q**2/b2) and iszero(zD*bar(zD) - 1/b2**2) and iszero(zD/bar(zD) - q**4)
# even subring = Q([2]): [n] polynomials in [2]; o^2 = 1-4/[2]^2; h^2=[2]^2-4; o not in Q([2])
w = sp.symbols('w')
def qn(n): return sum(q**(n-1-2*j) for j in range(n))
p3d = True
for n in range(1, 9):
    # Chebyshev-type recurrence [n+1] = [2][n] - [n-1]
    if n >= 2:
        p3d &= iszero(qn(n+1) - (b2*qn(n) - qn(n-1)))
p3e = iszero(o**2 - (1-4/b2**2)) and iszero(h**2 - (b2**2-4)) and iszero(o*b2 - h) and not is_even(o)
rec('P3 parity table, z_D = h/2 + even = q^2/[2], even subring Q([2]), o not in it', p3a and p3b and p3c and p3d and p3e,
    f'(table={p3a}, zD_split={p3b}, zD=q^2/[2]&c={p3c}, rec={p3d}, o^2/h^2={p3e})')
print('  z_D odd part', zD_odd, '| even part', sp.factor(zD_even))

# P4 braid rep
tt = q**-2
B1 = sp.Matrix([[-tt, 1], [0, 1]]); B2 = sp.Matrix([[1, 0], [tt, -tt]])
S1, S2 = q*B1, q*B2
I2 = sp.eye(2)
def chk(M): return sp.simplify(M) == sp.zeros(2, 2)
hecke = all(chk((S - q*I2)*(S + I2/q)) and chk(S*S - h*S - I2) for S in (S1, S2))
braid = chk(S1*S2*S1 - S2*S1*S2)
p4a = hecke and braid
p4b = True
for k in range(1, 7):
    uk = (q**k - (-1/q)**k)/b2
    vk = sp.simplify(q**k - uk*q)     # evaluate on eigenvalue q: q^k = uk q + vk
    p4b &= chk(S1**k - (uk*S1 + vk*I2)) and iszero(vk - uk/q - (-1/q)**k)
    ev = is_even(uk) if k % 2 else is_odd(uk)
    p4b &= ev
rec('P4 braid + Hecke relations, sigma^k = u_k sigma + v_k, parity of u_k alternates', p4a and p4b, f'(rels={p4a}, powers={p4b})')

# Markov trace on H_3
chi_t = lambda w: sp.Integer(1)
def word_mat(wd, S):
    M = sp.eye(2)
    for g in wd:
        A = S[abs(g)-1]
        M = M*(A if g > 0 else A.inv())
    return M.applyfunc(sp.simplify)
def chars(wd):
    n = sum(1 if g > 0 else -1 for g in wd)
    return (q**n, (-1/q)**n, sp.simplify(word_mat(wd, (S1, S2)).trace()))
ys = sp.symbols('y3 y21 y111')
def solve_y(z):
    eqs = []
    for wd, val in (([], 1), ([1], z), ([1, 2], z**2)):
        c = chars(wd) if wd else (1, 1, 2)
        eqs.append(sp.Eq(ys[0]*c[0] + ys[2]*c[1] + ys[1]*c[2], val))
    sol = sp.solve(eqs, ys, dict=True)[0]
    return {k: sp.factor(sp.simplify(v)) for k, v in sol.items()}
zs = sp.symbols('zz')
Ysym = solve_y(zs)
print('  weights (y_(3), y_(21), y_(111)) at generic z:'); [print('   ', k, '=', v) for k, v in Ysym.items()]
def f_word(wd, qq_sub_z=None):
    c = chars(wd)
    return sp.simplify(Ysym[ys[0]]*c[0] + Ysym[ys[2]]*c[1] + Ysym[ys[1]]*c[2])
# Markov consistency of the solved trace (checks the weights really give a Markov trace)
cons = []
cons.append(iszero(f_word([1, 1]) - (h*zs + 1)))
cons.append(iszero(f_word([1, -1]) - 1))
cons.append(iszero(f_word([-1]) - (zs - h)))
cons.append(iszero(f_word([1, 2, 1]) - zs*(h*zs + 1)))
cons.append(iszero(f_word([1, 2, 1, 1]) - f_word([2, 1, 1, 1])))   # conjugation (cyclic) invariance
print('  Markov consistency checks', cons)
rec('P4b solved weights give a consistent Markov trace on H_3', all(cons))

words = {'trefoil s0^3 s1': [1, 1, 1, 2], 'Hopf s0^2 s1': [1, 1, 2], 'electron s0 s1 s0': [1, 2, 1],
         'fig8 (s0 s1^-1)^2': [1, -2]*2, 'V3 (s0 s1^-1)^3': [1, -2]*3, 'chiral long': [1, 1, 2, -1, 2, 2], 'mirror-mixed': [1, 2, -1, 2, 2]}
fw = {k: f_word(v) for k, v in words.items()}
mw = {k: f_word([-g for g in v]) for k, v in words.items()}
def bar_cov(zfun):
    ok = {}
    for k in words:
        if zfun.has(sp.sqrt(q)):
            r = sp.symbols('r', positive=True)
            L = sp.simplify(mw[k].subs(zs, zfun).subs(q, r**2))
            Rr = sp.simplify(fw[k].subs(zs, zfun).subs(q, r**2).subs(r, 1/r))
            ok[k] = iszero(L - Rr)
        else:
            lhs = mw[k].subs(zs, zfun)
            rhs = bar(fw[k].subs(zs, zfun))   # q->1/q in q and in z(q)
            ok[k] = iszero(lhs - rhs)
    return all(ok.values()), ok
zC = sp.sqrt(q)/(q+1)
def zk(k): return sp.simplify(h*q**k/(q**k - 1))
cands_pass = {'q': q, 'z_D': zD, 'q+1/[2]^2': q + 1/b2**2, 'h/2 (PREREG ERROR: listed as fail; h/2 - q = -[2]/2 is even)': h/2, 'z_1': zk(1), 'z_3': zk(3)}
cands_fail = {'h (PREREG ERROR: listed as pass; z-z(1/q)=2h)': h, '1': sp.Integer(1), 'z_C': zC, 'q/[2]': q/b2, '0': sp.Integer(0)}
p5 = True
for name, z in cands_pass.items():
    ok, d = bar_cov(z); crit = (iszero(z - bar(z) - h) if not z.has(sp.sqrt(q)) else iszero(sp.simplify((z - z.subs(q, 1/q)).subs(q, sp.Symbol('r', positive=True)**2) - h.subs(q, sp.Symbol('r', positive=True)**2))))
    print(f'   pass-set {name}: word-test={ok}, criterion z-z(1/q)=h:{crit}'); p5 &= ok and crit
for name, z in cands_fail.items():
    ok, d = bar_cov(z); crit = (iszero(z - bar(z) - h) if not z.has(sp.sqrt(q)) else iszero(sp.simplify((z - z.subs(q, 1/q)).subs(q, sp.Symbol('r', positive=True)**2) - h.subs(q, sp.Symbol('r', positive=True)**2))))
    print(f'   fail-set {name}: word-test={ok}, criterion:{crit}'); p5 &= (not ok) and (not crit)
rec('P5 bar covariance iff z(q)-z(1/q)=h (word-by-word, 7 words)', p5)

# P6
p6a = iszero(zk(2) - q) and iszero(zk(4) - zD)
rat = all(iszero(zk(k)/bar(zk(k)) - q**k) for k in range(1, 7))
# weights even at bar-covariant z
ev_ok = True
for name, z in cands_pass.items():
    for k_, v in Ysym.items():
        val = sp.simplify(v.subs(zs, z))
        if not is_even(val): ev_ok = False; print('   not even:', name, k_)
# y3 factorisation and zeros over k=1..6
y111 = Ysym[ys[2]]
print('  y_(1^3)(z) =', y111)
zeros = {k: iszero(y111.subs(zs, zk(k))) for k in range(1, 7)}
print('  y_(1^3)(z_k)=0 ?', zeros)
p6b = [k for k, v in zeros.items() if v] == [2, 4]
# fail-set weights: at least one non-even
nonev = {}
for name, z in cands_fail.items():
    nonev[name] = True if z.has(sp.sqrt(q)) else any(not is_even(sp.simplify(v.subs(zs, z))) for v in Ysym.values())
print('  fail-set has a non-even weight:', nonev)
rec('P6 z_k = h q^k/(q^k-1) family; y even at bar-covariant z; y_(1^3)=0 only for k=2,4', p6a and rat and ev_ok and p6b and all(nonev.values()),
    f'(z2=q,z4=zD:{p6a}, ratio q^k:{rat}, y even:{ev_ok}, zeros {[k for k,v in zeros.items() if v]})')
print('  y(z=q) =', {k: sp.simplify(v.subs(zs, q)) for k, v in Ysym.items()})
print('  y(z=z_D) =', {str(k): sp.factor(sp.simplify(v.subs(zs, zD))) for k, v in Ysym.items()})
print('  tr P_- at z_D =', sp.simplify((q - zD)/b2), '= 1/[2]^2:', iszero((q - zD)/b2 - 1/b2**2), '; = (1+o)(1-o)/4:', iszero((q-zD)/b2 - (1+o)*(1-o)/4))

# P7
p7 = True
for a in (1, 2, 3, -1, -2):
    p7 &= is_even(sp.simplify((1+o)**a/q**a)) and is_even(sp.simplify((1-o)**a*q**a))
Pk = lambda k: (1+o)**k
Rk = lambda k: 1 + ((q**k)**2-1)/((q**k)**2+1)
for k in range(1, 6):
    ratio = sp.simplify(Pk(k)/Rk(k))
    p7 &= iszero(ratio - 2**(k-1)*(q**k+q**-k)/b2**k) and is_even(ratio) and sp.limit(ratio, q, 1) == 1
    p7 &= is_even(sp.simplify(Pk(k)/q**k)) and is_even(sp.simplify(Rk(k)/q**k))
rec('P7 (1+-o)^a = q^(+-a) * even; P(k) vs R(k) differ by a bar-even factor equal to 1 at q=1', p7)

# P8
c1 = sp.factor(sp.simplify(b2 - 2)); c2 = sp.factor(sp.simplify(1/zD - 2))
p8i = is_even(b2 - 2) and not is_even(1/zD - 2) and sp.limit((b2-2)/(q-1)**2, q, 1) == 1 and sp.limit((1/zD-2)/(q-1), q, 1) != 0
print('  [2]-2 =', c1, '| 1/z_D-2 =', c2, '| parities:', parity(b2-2), parity(1/zD-2))
jump = sp.simplify(zD - sp.Rational(1, 2))
p8ii = iszero((jump - bar(jump))/2 - h/2) and iszero((jump + bar(jump))/2 - ((q**2+q**-2)/(2*b2) - sp.Rational(1, 2)))
print('  jump z_D-1/2 =', sp.factor(jump), '| odd part', h/2, '| even part', sp.factor(sp.simplify((jump+bar(jump))/2)))
p8iii = all(iszero(y111.subs(zs, zz)) and iszero(y111.subs(zs, zz) - bar(y111.subs(zs, zz))) for zz in (q, zD))
p8iv = iszero((1+o)/(1-o) - q**2)
rec('P8 gap sub-claims (i) constants 2 (ii) jump parity (iii) 3-row cap bar-even (iv) Q=q^2 weight', p8i and p8ii and p8iii and p8iv, f'({p8i},{p8ii},{p8iii},{p8iv})')
print(R)
assert all(R.values())
