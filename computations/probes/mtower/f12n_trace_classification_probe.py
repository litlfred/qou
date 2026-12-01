"""F12n: classification of traces / states on H_n(q) and Rep U_q(sl2).

Exact arithmetic only (sympy rationals / symbolic q); no float64.
(1) H_3 trace space from the Iwahori-Matsumoto rule: solve t(T_w T_s) = t(T_s T_w).
(2) Character basis chi_3, chi_21, chi_111 and the Ocneanu weights W_lambda(z) on H_3.
(3) Positivity of the Ocneanu trace tr_z for all n <= NMAX at q = 111/100 (a rational
    stand-in for q0 = 1.10998) via the content (Jones/Wenzl) formula
       W_lambda(z) = prod_{boxes} (a q^c - a^-1 q^-c) / (q^h - q^-h)  /  delta^n,
       a^2 = z/(z - h), delta = (a - a^-1)/h,
    expressed as a rational function of z only (a enters in pairs).
"""
import sympy as sp
from itertools import product

q, z = sp.symbols('q z')
h = q - 1/q

# ---- (1) H_3 trace equations -------------------------------------------------
# words in S_3 as reduced tuples over {1,2}
W = [(), (1,), (2,), (1, 2), (2, 1), (1, 2, 1)]
def perm(w):
    p = [0, 1, 2]
    for s in w:
        i = s - 1
        p[i], p[i + 1] = p[i + 1], p[i]
    return tuple(p)
P = {perm(w): w for w in W}
L = {w: len(w) for w in W}
def mul_right(vec, s):  # vec: dict w -> coeff ; returns vec * T_s
    out = {}
    for w, c in vec.items():
        ws = P[perm(w + (s,))]
        if L[ws] > L[w]:
            out[ws] = out.get(ws, 0) + c
        else:
            out[ws] = out.get(ws, 0) + c
            out[w] = out.get(w, 0) + c * h
    return out
def mul_left(s, vec):
    out = {}
    for w, c in vec.items():
        sw = P[perm((s,) + w)]
        if L[sw] > L[w]:
            out[sw] = out.get(sw, 0) + c
        else:
            out[sw] = out.get(sw, 0) + c
            out[w] = out.get(w, 0) + c * h
    return out
t = {w: sp.Symbol('t_' + (''.join(map(str, w)) or 'e')) for w in W}
ev = lambda vec: sp.expand(sum(c * t[w] for w, c in vec.items()))
eqs = []
for w in W:
    for s in (1, 2):
        eqs.append(sp.simplify(ev(mul_right({w: 1}, s)) - ev(mul_left(s, {w: 1}))))
eqs = [e for e in eqs if e != 0]
sol = sp.solve(eqs, list(t.values()), dict=True)[0]
free = [v for v in t.values() if v not in sol]
print('H3 trace equations (nonzero):', len(eqs))
print('solution:', sol)
print('dim trace space H3 =', len(free), '(p(3) = 3), free =', free)

# ---- (2) characters and Ocneanu weights on H_3 --------------------------------
chi3 = sp.Matrix([1, q, q**2])
chi111 = sp.Matrix([1, -1/q, 1/q**2])
chi21 = sp.Matrix([2, h, -1])
M = sp.Matrix.hstack(chi3, chi21, chi111)
print('det[chi3,chi21,chi111] =', sp.factor(M.det()))
Wz = M.LUsolve(sp.Matrix([1, z, z**2]))
for name, wv in zip(['W3', 'W21', 'W111'], Wz):
    print(name, '=', sp.factor(sp.simplify(wv)))
zD = q**3 / (q**2 + 1)
print('W111(z_D) =', sp.simplify(Wz[2].subs(z, zD)))
print('tau0 = Markov z=0 weights:', [sp.factor(sp.simplify(w.subs(z, 0))) for w in Wz])

# ---- (3) positivity via the content formula ------------------------------------
def partitions(n, m=None):
    if m is None: m = n
    if n == 0: yield (); return
    for k in range(min(n, m), 0, -1):
        for p in partitions(n - k, k): yield (k,) + p
def weight(lam, A, qq):  # A = a^2 ; returns W_lambda as rational in A
    n = sum(lam)
    conj = [sum(1 for r in lam if r > j) for j in range(lam[0])] if lam else []
    num = sp.Integer(1); den = sp.Integer(1)
    for i, r in enumerate(lam):
        for j in range(r):
            c = j - i
            hk = (r - j) + (conj[j] - i) - 1
            # (a q^c - a^-1 q^-c) = a^-1 (A q^c - q^-c)
            num *= (A * qq**c - qq**(-c))
            den *= (qq**hk - qq**(-hk))
    # delta^n = (a - a^-1)^n / h^n = a^-n (A - 1)^n / h^n ; the a^-n cancel
    hh = qq - 1/qq
    return sp.nsimplify(num / den * hh**n / (A - 1)**n)
q0 = sp.Rational(111, 100)
h0 = q0 - 1/q0
zD0 = q0**3 / (q0**2 + 1)
pts = {'z_D': zD0, 'z=0 (tau0)': sp.Integer(0), 'zbar_D = z_D - h': zD0 - h0,
       'z = h (tau0 o sigma)': h0, 'h - z_D (sigma z_D)': h0 - zD0}
NMAX = 8
for name, zz in pts.items():
    if zz == 0:
        A = sp.Integer(0)
    else:
        A = zz / (zz - h0)
    neg = []
    for n in range(1, NMAX + 1):
        for lam in partitions(n):
            if zz == h0:  # A = infinity : leading coefficient
                w = sp.limit(weight(lam, sp.Symbol('A'), q0), sp.Symbol('A'), sp.oo)
            else:
                w = weight(lam, A, q0)
            if w < 0: neg.append((lam, w))
    first = neg[0] if neg else None
    print(f'{name}: z = {zz} ; a^2 = {A}; first negative weight (n<= {NMAX}):',
          (first[0], sp.N(first[1], 30)) if first else 'none')
# cross-check content formula against the H3 linear algebra at symbolic z
A = sp.Symbol('A')
for lam, wv in zip([(3,), (2, 1), (1, 1, 1)], Wz):
    wc = weight(lam, z / (z - h0) if False else A, q)
    wc = sp.simplify(wc.subs(A, z / (z - h)))
    # content formula gives the weight per irreducible including dimension factor? compare
    print('check', lam, sp.simplify(wc - wv) == 0, sp.factor(sp.simplify(wc / wv)))
