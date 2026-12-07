from qou_substrate.constants import Q_MP  # noqa: E402
from mpmath import mp, mpf
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(60)
M = dict(N=mpf('938.919'), L=mpf('1115.683'), S=mpf('1193.15'), X=mpf('1318.07'))
q0 = Q_MP
def qn(n, q):
    return n if q == 1 else (q**n - q**-n)/(q - 1/q)
def res(q):
    lhs = qn(3, q)*M['L'] + M['S']
    rhs = qn(2, q)*(M['N']/q + q*M['X'])
    return lhs - rhs, (lhs - rhs)/lhs
for name, q in [('1', mpf(1)), ('q0', q0), ('q0^(1/3)', q0**(mpf(1)/3)), ('q0^(2/3)', q0**(mpf(2)/3))]:
    d, r = res(q)
    print(name, mp.nstr(q, 12), 'residual MeV', mp.nstr(d, 8), 'rel', mp.nstr(r, 5))
# roots of residual in x=q^2 for context. Exact: x*res = (L-X)x^2 + (L+S-N-X)x + (L-N)
# (since [3]=x+1+1/x, [2](N/q+qX) = N(1+1/x)+X(x+1)), so the roots are the closed-form quadratic roots.
_a = M['L'] - M['X']; _b = M['L'] + M['S'] - M['N'] - M['X']; _c = M['L'] - M['N']
_disc = _b**2 - 4*_a*_c
_roots = [(-_b + sg*mp.sqrt(_disc))/(2*_a) for sg in (1, -1)] if _disc >= 0 else []
for g in (1.07, 0.9):
    if _roots:
        x = min(_roots, key=lambda r: abs(r - g)); print('root x', mp.nstr(x, 8), 'q', mp.nstr(mp.sqrt(x), 8))
    else:
        print('no root', g)
