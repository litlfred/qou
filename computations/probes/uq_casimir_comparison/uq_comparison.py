from qou_substrate.constants import Q_MP  # noqa: E402
from mpmath import mp, mpf
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(40)
q = Q_MP; MU = mpf('-0.786')
def qn(e): return (q**e - q**(-e)) / (q - 1/q)
def shape(A, T):  # T integer isospin, rows (a+T/2, a+T/2, a-T/2, a-T/2), a = A/4
    a = mpf(A)/4; t = mpf(T)/2
    r = [a+t, a+t, a-t, a-t]
    return [int(x) for x in r]
def content(rows): return sum(j - i for i, l in enumerate(rows) for j in range(l))
def E(A, T, deform):
    rows = shape(A, T); n = A
    e = 2*content(rows) + 4*n
    c4 = (4*qn(e) if deform else 4*mpf(e)) - n*n
    tt = (2*T)*(2*T+2)
    return c4 + MU*(0 - tt)
for A in (8, 12, 16, 20, 24):
    # T=1 needs a +- 1/2 integer: rows a+1/2 -> use shape with T=2 in "t" units? check integrality
    pass
# Isospin T in the rows formula: lambda1-lambda3 = 2T. For T=1: rows (a+1, a+1... ) -> use rows (a+T, a+T... ) halves
def shape2(A, T):
    a = A//4
    return [a+T, a, a, a-T] if A % 4 == 0 else None
def E2(A, T, deform):
    rows = shape2(A, T); n = A
    e = 2*content(rows) + 4*n
    c4 = (4*qn(e) if deform else 4*mpf(e)) - n*n
    return c4 + MU*(0 - (2*T)*(2*T+2))
print("A  Delta_cl  Delta_q  r")
for A in (8, 12, 16, 20, 24):
    dc = E2(A,1,False)-E2(A,0,False); dq = E2(A,1,True)-E2(A,0,True)
    print(A, mp.nstr(dc,8), mp.nstr(dq,8), mp.nstr(dq/dc,8))
