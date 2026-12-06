from mpmath import mp, mpf
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(60)
M = dict(N=mpf('938.919'), L=mpf('1115.683'), S=mpf('1193.15'), X=mpf('1318.07'))
q0 = mpf('1.1099785827513808')
def qn(n, q):
    return n if q == 1 else (q**n - q**-n)/(q - 1/q)
def res(q):
    lhs = qn(3, q)*M['L'] + M['S']
    rhs = qn(2, q)*(M['N']/q + q*M['X'])
    return lhs - rhs, (lhs - rhs)/lhs
for name, q in [('1', mpf(1)), ('q0', q0), ('q0^(1/3)', q0**(mpf(1)/3)), ('q0^(2/3)', q0**(mpf(2)/3))]:
    d, r = res(q)
    print(name, mp.nstr(q, 12), 'residual MeV', mp.nstr(d, 8), 'rel', mp.nstr(r, 5))
# roots of residual in x=q^2 for context
from mpmath import findroot
for g in (1.07, 0.9):
    try:
        x = findroot(lambda x: res(mp.sqrt(x))[0], g); print('root x', mp.nstr(x, 8), 'q', mp.nstr(mp.sqrt(x), 8))
    except Exception as e: print('no root', g, e)
