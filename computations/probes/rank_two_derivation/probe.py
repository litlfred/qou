import json, itertools
import sympy as sp
import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps()  # repo precision (70 dps); no typed-in precision
from qou_substrate.constants import Q_MP  # noqa: E402  (proton pin, full precision)
out = {}
# ---------- T10: braid relation on TL_3, left regular representation, symbolic
a, b, d, t, q = sp.symbols('a b delta tau q')
# basis: 1, e1, e2, e1e2, e2e1 ; relations e_i^2 = d e_i, e1 e2 e1 = t e1, e2 e1 e2 = t e2
names = ['1', 'e1', 'e2', 'e1e2', 'e2e1']
def mul(x, y):
    # x,y are names; return dict name->coef
    if x == '1': return {y: 1}
    if y == '1': return {x: 1}
    w = (x if x != '1' else '') + (y if y != '1' else '')
    w = w.replace('e1e2e1e2', 'e1e2e1e2')
    # words over e1,e2
    seq = []
    s = w
    while s:
        seq.append(s[:2]); s = s[2:]
    coef = 1
    changed = True
    while changed:
        changed = False
        for i in range(len(seq) - 1):
            if seq[i] == seq[i + 1]:
                seq[i:i + 2] = [seq[i]]; coef *= d; changed = True; break
        if changed: continue
        for i in range(len(seq) - 2):
            if seq[i] == seq[i + 2] and seq[i] != seq[i + 1]:
                seq[i:i + 3] = [seq[i]]; coef *= t; changed = True; break
    word = ''.join(seq) if seq else '1'
    return {word: coef}
def prod(u, v):
    r = {}
    for x, cx in u.items():
        for y, cy in v.items():
            for z, cz in mul(x, y).items():
                r[z] = sp.expand(r.get(z, 0) + cx * cy * cz)
    return r
s1 = {'1': a, 'e1': b}; s2 = {'1': a, 'e2': b}
lhs = prod(prod(s1, s2), s1); rhs = prod(prod(s2, s1), s2)
diff = {k: sp.factor(sp.expand(lhs.get(k, 0) - rhs.get(k, 0))) for k in names}
out['T10_braid_difference'] = {k: str(v) for k, v in diff.items() if v != 0}
# Hecke: a = lam2, a + b d = lam1 with {lam1, lam2} = {q, -1/q}
res = []
for lam1, lam2 in [(-1 / q, q), (q, -1 / q)]:
    cond = sp.simplify((a**2 + a * b * d + b**2 * t).subs({a: lam2, d: (lam1 - lam2) / b}))
    sol = sp.solve(sp.Eq(cond, 0), t)
    res.append({'lam1': str(lam1), 'lam2': str(lam2), 'b^2*tau': str(sp.simplify(sol[0] * b**2)) if sol else None})
out['T10_condition'] = res
out['T10_conclusion'] = 'with tau=1 (snake): b^2=1, delta=(lam1-lam2)/b, delta^2=(q+1/q)^2 in both channel assignments'
# ---------- T11: Hecke fundamental of rank N, z_N and d=[N] at q0 (proton pin value used only as a number to evaluate, not a fit)
q0 = Q_MP  # proton pin; evaluation point only; no comparison to data
def qn(n, q): return (q**n - q**(-n)) / (q - 1 / q)
T11 = {}
for N in (2, 3, 4):
    T11[N] = {'d=[N]': mp.nstr(qn(N, q0), 20), 'z_N=q^N/[N]': mp.nstr(q0**N / qn(N, q0), 20), 'Hom(1,VxV)': 0 if N >= 3 else 1}
out['T11'] = T11
# ---------- T12: explicit n=3 fibre carrying the TL structure
def Emat(n, qq):
    # E = E2(s) + [1] if n == 3 ; E = E2(q) if n == 2
    E = mp.zeros(n, n)
    if n == 2:
        s = qq
    elif n == 4:
        s = qq
    else:
        # s + 1/s = q + 1/q + 1
        c = qq + 1 / qq + 1
        s = (c + mp.sqrt(c * c - 4)) / 2
    E[0, 1] = 1; E[1, 0] = -s
    if n == 3: E[2, 2] = 1
    if n == 4:
        E[0, 1] = 1; E[1, 0] = -qq; E[2, 3] = 1; E[3, 2] = -mp.mpc(0, 1)
    return E
def kron(A, B):
    m, n = A.rows, A.cols; p, r = B.rows, B.cols
    K = mp.zeros(m * p, n * r)
    for i in range(m):
        for j in range(n):
            for k in range(p):
                for l in range(r):
                    K[i * p + k, j * r + l] = A[i, j] * B[k, l]
    return K
def model(n, qq):
    E = Emat(n, qq); F = E**-1
    coev = mp.matrix([E[i, j] for i in range(n) for j in range(n)])         # column n^2 x 1
    ev = mp.matrix(1, n * n); 
    for i in range(n):
        for j in range(n): ev[0, i * n + j] = F[i, j]
    e = coev * ev                                                              # n^2 x n^2
    delta = (ev * coev)[0, 0]
    I = mp.eye(n); I2 = mp.eye(n * n)
    # snake: (ev x 1)(1 x coev) = id ; (1 x ev)(coev x 1) = id
    left = kron(ev, I) * kron(I, coev)
    right = kron(I, ev) * kron(coev, I)
    snake = max(mp.norm(left - I), mp.norm(right - I))
    a_ = qq; b_ = 1
    sig = a_ * I2 + b_ * e
    s1 = kron(sig, I); s2 = kron(I, sig)
    braid = mp.norm(s1 * s2 * s1 - s2 * s1 * s2)
    hecke = mp.norm((sig - qq * I2) * (sig + I2 / qq))
    Pm = e / delta
    rank_m = int(mp.nint(mp.re(sum(Pm[i, i] for i in range(n * n)))))
    tr_sig = sum(sig[i, i] for i in range(n * n))
    return {'n': n, 'delta': mp.nstr(mp.re(delta), 20), 'target -(q+1/q)': mp.nstr(-(qq + 1 / qq), 20),
            'snake_err': mp.nstr(snake, 5), 'braid_err': mp.nstr(braid, 5), 'hecke_err': mp.nstr(hecke, 5),
            'antisym_channel_rank': rank_m, 'tr_sigma': mp.nstr(mp.re(tr_sig), 15)}
out['T12'] = [model(2, q0), model(3, q0), model(4, q0)]
# ---------- T13: flat limit q -> 1: sigma must be the flip: tr = n ; with antisym rank r: tr = n^2 - 2 r
out['T13'] = {'condition': 'tr(sigma)|q=1 = n and tr(sigma) = n^2 - 2 r',
              'r=1 => n': sorted(int(x) for x in sp.solve(sp.Symbol('n')**2 - 2 - sp.Symbol('n'), sp.Symbol('n')) if x.is_integer),
              'n=3 model at q=1': model(3, mp.mpf(1) + mp.mpf('1e-30'))['tr_sigma'],
              'flip trace n=3': 3}
# ---------- T14: rank-3 weak world at q0: Ocneanu three-row weight proportional factor
# For z, y_(1^3) vanishes iff z*(q+1/q) = q^2 (convention D, proved in corpus). Evaluate the defect at z_3.
z2 = q0**2 * 0 + q0**3 / (q0**2 + 1)
z3 = q0**3 / qn(3, q0)
out['T14'] = {'z_D(=z_2)': mp.nstr(z2, 20), 'z_3': mp.nstr(z3, 20), 'z_3/z_D': mp.nstr(z3 / z2, 20),
              'three-row condition z(q+1/q)=q^2: residual at z_D': mp.nstr(z2 * (q0 + 1 / q0) - q0**2, 5),
              'residual at z_3': mp.nstr(z3 * (q0 + 1 / q0) - q0**2, 20)}
print(json.dumps(out, indent=1, default=str))
json.dump(out, open('probe_out.json', 'w'), indent=1, default=str)
