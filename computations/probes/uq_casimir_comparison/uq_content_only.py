from qou_substrate.constants import Q_MP  # noqa: E402
from mpmath import mp, mpf
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(40)
q = Q_MP; MU = mpf('-0.786')
def qn(c): return (q**c - q**(-c)) / (q - 1/q)
def E(rows, S, T, deform):
    n = sum(rows)
    cs = [(j - i) for i, l in enumerate(rows) for j in range(l)]
    csum = sum((qn(c) if deform else mpf(c)) for c in cs)
    c4 = 8*csum + 16*n - n*n
    ss = (2*S)*(2*S+2); tt = (2*T)*(2*T+2)
    return c4 + MU*(ss - tt)
print("A  D02_cl D02_q r02 | D11_cl D11_q r11")
for A in (8, 12, 16, 20, 24):
    a = A//4
    r00 = [a]*4; r02 = [a+1, a+1, a-1, a-1]; r11 = [a+1, a, a, a-1]
    e0c, e0q = E(r00,0,0,False), E(r00,0,0,True)
    o = []
    for rows, S, T in ((r02,0,2),(r11,1,1)):
        dc = E(rows,S,T,False)-e0c; dq = E(rows,S,T,True)-e0q
        o += [mp.nstr(dc,7), mp.nstr(dq,7), mp.nstr(dq/dc,7)]
    print(A, *o)
