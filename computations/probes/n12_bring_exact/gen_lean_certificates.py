"""Helper (no claims): prints the linear_combination certificates used in
QOU/StandardModel/EWBringDifferentialsExact.lean (polynomial division by Phi_5 for the u-model,
Singular `lift` certificates for the nonvanishing of H_W at the other tau-fixed points)."""
import sympy as sp, subprocess, re
from functools import reduce
z, u1, u2, u3, u4, b, c, d = sp.symbols('z u1 u2 u3 u4 b c d')
U = [u1, u2, u3, u4]
Phi = z**4 + z**3 + z**2 + z + 1
X = [sum(U[bb-1]*z**((bb*k) % 5) for bb in range(1, 5)) for k in range(5)]
def lean(e):
    s = str(sp.expand(e)).replace('**', '^')
    return s
def quot(lhs, rhs):
    q, r = sp.div(sp.Poly(sp.expand(lhs - rhs), z), sp.Poly(Phi, z))
    assert r.is_zero, r
    return q.as_expr()
G2 = u1*u4 + u2*u3; G3 = u1**2*u3 + u1*u2**2 + u2*u4**2 + u3**2*u4
out = {}
out['x'] = [lean(x) for x in X]
out['p1'] = lean(quot(sum(X), 0))
out['p2'] = lean(quot(sum(x**2 for x in X), 10*G2))
out['p3'] = lean(quot(sum(x**3 for x in X), 15*G3))
out['omega'] = {j: lean(quot(sum(z**((-j*k) % 5)*X[k] for k in range(5)), 5*U[j-1])) for j in range(1, 5)}
for k, v in out.items():
    print(k, ':', v if not isinstance(v, str) or len(v) < 3000 else v[:200] + '...', '\n')
# B certificates
f = b**3 + 2*b**2 + 3*b + 4; q = c**2 + (b + 2)*c + b**2 + 2*b + 3
W = [1, 1, b, c, d]; H = [2*w - w**2 for w in W]
import itertools
for perm in itertools.permutations([b, c, d]):
    if perm == (b, c, d): continue
    V = sp.expand(sum(h*w for h, w in zip(H, [1, 1] + list(perm))).subs(d, -2 - b - c))
    sing = f'''ring r=0,(c,b),lp; short=0; ideal J={V},{f},{q}; matrix L=lift(J,ideal(1)); print(L[1,1]); print("#"); print(L[2,1]); print("#"); print(L[3,1]); quit;'''
    o = subprocess.run(['Singular', '-q'], input=sing.replace('**', '^'), capture_output=True, text=True).stdout
    parts = [sp.sympify(p.strip().replace('\n', '').replace('^', '**')) for p in o.split('#')]
    A, B, C = parts
    assert sp.expand(A*V + B*f + C*q - 1) == 0
    den = reduce(sp.ilcm, [sp.fraction(t)[1] for e in parts for t in sp.Add.make_args(sp.expand(e))], 1)
    print('perm', perm, 'V =', lean(V), '\nN =', den, '\nA =', lean(den*A), '\nB =', lean(den*B), '\nC =', lean(den*C), '\n')

# ---------------- Lean snippets ----------------
def lc_reduce(expr, rels, gens):
    """quotients of expr modulo rels (Groebner, lex): expr = sum q_i rel_i (asserted remainder 0)."""
    if sp.expand(expr) == 0:
        return [sp.Integer(0)]*len(rels)
    qs, r = sp.reduced(sp.expand(expr), rels, *gens, order='lex')
    assert r == 0, r
    return qs
snip = []
xs = [lean(x) for x in X]
xdef = ' '.join(f'(x{k} : R) (hx{k} : x{k} = {xs[k]})' for k in range(5))
def uthm(name, lhs, rhs, qexpr, doc):
    snip.append(f'/-- {doc} -/\ntheorem {name} {{R : Type*}} [CommRing R] (z u1 u2 u3 u4 : R)\n    (hz : z^4 + z^3 + z^2 + z + 1 = 0) :\n    {lhs} = {rhs} := by\n  linear_combination ({qexpr}) * hz\n')
S1 = ' + '.join(f'({x})' for x in xs)
uthm('u_model_p1', S1, '0', out['p1'], 'Bring, u-model: `Σ x_k = 0` for `x_k = Σ_b u_b ζ^{bk}`.')
uthm('u_model_p2', ' + '.join(f'({x})^2' for x in xs), '10 * (u1*u4 + u2*u3)', out['p2'], 'Bring, u-model: `Σ x_k² = 10 G₂(u)`.')
uthm('u_model_p3', ' + '.join(f'({x})^3' for x in xs), '15 * (u1^2*u3 + u1*u2^2 + u2*u4^2 + u3^2*u4)', out['p3'], 'Bring, u-model: `Σ x_k³ = 15 G₃(u)`.')
for j in range(1, 5):
    lhs = ' + '.join(f'z^{(-j*k) % 5} * ({xs[k]})' for k in range(5))
    uthm(f'u_model_omega{j}', lhs, f'5 * u{j}', out['omega'][j], f'Bring, u-model: the eigenform `ω_{j} = Σ_k ζ^(-{j}k) x_k` equals `5 u_{j}`.')
# W on C
rels = [sp.expand(q), sp.expand(f)]
hyp = '(b c d : R) (hb : b^3 + 2*b^2 + 3*b + 4 = 0) (hc : c^2 + (b + 2)*c + b^2 + 2*b + 3 = 0)\n    (hd : d = -2 - b - c)'
def bthm(name, lhs, doc):
    e = sp.expand(sp.sympify(lhs).subs(d, -2 - b - c))
    qq, qf = lc_reduce(e, rels, (c, b))
    snip.append(f'/-- {doc} -/\ntheorem {name} {{R : Type*}} [CommRing R] {hyp} :\n    {lhs.replace('**', '^')} = 0 := by\n  subst hd\n  linear_combination ({lean(qq)}) * hc + ({lean(qf)}) * hb\n')
bthm('W_on_C_p1', '1 + 1 + b + c + d', '`W = (1,1,b,c,d)` lies on `p₁ = 0`.')
bthm('W_on_C_p2', '1 + 1 + b**2 + c**2 + d**2', '`W` lies on `p₂ = 0`.')
bthm('W_on_C_p3', '1 + 1 + b**3 + c**3 + d**3', '`W` lies on `p₃ = 0`.')
bthm('H_W_through_W', '(2-1)*1 + (2-1)*1 + (2*b-b**2)*b + (2*c-c**2)*c + (2*d-d**2)*d', 'The plane `H_W = 2W - W²` passes through `W`.')
for perm in itertools.permutations([b, c, d]):
    if perm == (b, c, d): continue
    Vfull = '1 + 1 + ' + ' + '.join(f'(2*{w}-{w}^2)*{p}' for w, p in zip(['b', 'c', 'd'], [str(x) for x in perm]))
    V = sp.expand(sp.sympify(Vfull.replace('^', '**')).subs(d, -2 - b - c))
    sing = f'''ring r=0,(c,b),lp; short=0; ideal J={V},{f},{q}; matrix L=lift(J,ideal(1)); print(L[1,1]); print("#"); print(L[2,1]); print("#"); print(L[3,1]); quit;'''
    o = subprocess.run(['Singular', '-q'], input=sing.replace('**', '^'), capture_output=True, text=True).stdout
    A, B, C = [sp.sympify(p.strip().replace('\n', '').replace('^', '**')) for p in o.split('#')]
    assert sp.expand(A*V + B*f + C*q - 1) == 0
    N = reduce(sp.ilcm, [sp.fraction(t)[1] for e in (A, B, C) for t in sp.Add.make_args(sp.expand(e))], 1)
    nm = 'H_W_ne_at_' + ''.join(str(x) for x in perm)
    snip.append(f'/-- `H_W` does not pass through the τ-fixed point `(1,1,{",".join(str(x) for x in perm)})` (certificate: '
                f'`{N} = A·V + B·f(b) + C·q(b,c)`). -/\ntheorem {nm} {{R : Type*}} [CommRing R] [CharZero R] {hyp} :\n'
                f'    {Vfull} ≠ 0 := by\n  intro h\n  subst hd\n  have h{N} : ({N} : R) = 0 := by\n'
                f'    linear_combination ({lean(N*A)}) * h + ({lean(N*B)}) * hb + ({lean(N*C)}) * hc\n  norm_num at h{N}\n')
open('/tmp/claude-0/sg/lean_snippets.lean', 'w').write('\n'.join(snip))
print('wrote', len(snip), 'snippets')
