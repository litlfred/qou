import sys
from mpmath import mp, mpf, tanh, log, diff
mp.dps = 50
q0 = mpf("1.1099785827513808075916690956107688798744991218736")
o = lambda q: tanh(log(q))
C = {
 "z_D": lambda q: q**3/(q**2+1),
 "1+o": lambda q: 1+o(q),
 "1-o": lambda q: 1-o(q),
 "1/(1+o)": lambda q: 1/(1+o(q)),
 "h": lambda q: q-1/q,
 "hbar": lambda q: 1-1/q,
 "[2]": lambda q: q+1/q,
 "[3]": lambda q: q**2+1+q**-2,
 "q(q-1)": lambda q: q*(q-1),
 "1-hbar^2": lambda q: 1-(1-1/q)**2,
 "(1+o)/(1-o)": lambda q: (1+o(q))/(1-o(q)),
 "q^2+1": lambda q: q**2+1,
}
def el(f, q): return q*diff(f, q)/f(q)
X1 = log(mpf(1)/2)/log(C["z_D"](q0)); X2 = mpf(2)
print("X1 =", mp.nstr(X1, 10))
hits = 0
for k, f in C.items():
    e = el(f, q0); e1 = el(f, mpf(1)+mpf("1e-12"))
    h1 = abs(e-X1)/X1 < 1e-3; h2 = abs(e-X2)/X2 < 1e-3
    hits += h1+h2
    print(f"{k:12s} elasticity(q0)={mp.nstr(e,10):>14s}  q->1: {mp.nstr(e1,6):>9s}  hitX1={h1} hitX2={h2}")
print("total hits", hits, "(null expectation ~0.04)")
