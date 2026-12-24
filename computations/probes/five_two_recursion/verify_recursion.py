"""Exact (symbolic in q) verification of the 5₂ coloured Jones recursion and its
division-free certificate, mirroring BraidKnotOctonion/AJFiveTwoAnnihilation.lean.

Checks
  [I]  Masbaum's p=2 coefficient f_n = sum_k (-1)^k q^{2k(k+1)+C(k,2)}(1-q^{2k+1})(q)_n/((q)_{n+k+1}(q)_{n-k})
       equals u_n = sum_k q^{k^2+k} [n,k]_q   (n <= 8, identity of rational functions)
  [U]  u_{n+2} = (1+q-q^{n+2}+q^{2n+4}) u_{n+1} - q(1-q^{n+1}) u_n   (n <= 10)
  [J]  sum_j a_j(q,q^N) J_{N+j} = rhs(q,q^N)   for N = 0..9   (J_0 = 0)
  [G0] certificate G(0) = -rhs
  [L]  local identity  sum_j a_j h_n Q(q^j x, n) = G(n+1) - G(n)   for n = 0..6, x symbolic
  [A]  q = 1, x = M^2: homogeneous part = -(M-1)^3(M+1)^3(M^2+1)^2 A_{5_2}(L,M)
The operator was found by modular linear algebra (guess_operator_modp.py) and the
certificate by fitting G_n / prod over n; both are re-checked exactly here.
No measured value enters.
"""
import sympy as sp
q, x, L, M = sp.symbols('q x L M')

a = [
    -x**7*q**9*(x-1)*(x*q**2-1)*(x*q**2+1)*(x**2*q**5-1),
    x**2*q**5*(x*q-1)**2*(x*q+1)*(x**2*q**5-1)*(x**5*q**6-2*x**4*q**5-x**3*q**5-x**3*q**2+x**2*q**4-x**2*q**3-x**2*q**2+x**2*q+x*q-1),
    -q*(x*q**2-1)**2*(x*q**2+1)*(x**2*q-1)*(x**5*q**9-x**4*q**7-x**3*q**7+x**3*q**6+x**3*q**5-x**3*q**4+x**2*q**5+x**2*q**2+2*x*q**2-1),
    -(x*q-1)*(x*q+1)*(x*q**3-1)*(x**2*q-1),
]
rhs = -(x**2*q**4*(x*q+1)*(x*q**2+1)*(x**2*q-1)*(x**2*q**3-1)*(x**2*q**5-1))

def poch(m):
    r = sp.Integer(1)
    for j in range(1, m+1): r *= (1-q**j)
    return r
def qbin(n, k): return sp.cancel(poch(n)/(poch(k)*poch(n-k)))

u = [sp.expand(sum(q**(k*k+k)*qbin(n, k) for k in range(n+1))) for n in range(14)]
for n in range(9):
    f = sum((-1)**k*q**(2*k*(k+1)+k*(k-1)//2)*(1-q**(2*k+1))*poch(n)/(poch(n+k+1)*poch(n-k)) for k in range(n+1))
    assert sp.cancel(f-u[n]) == 0, n
print("[I] ok")
for n in range(11):
    assert sp.expand(u[n+2]-((1+q-q**(n+2)+q**(2*n+4))*u[n+1]-q*(1-q**(n+1))*u[n])) == 0
print("[U] ok")
h = [q**n*u[n] for n in range(14)]

def Q(y, n):
    r = sp.Integer(1)
    for j in range(n): r *= (1-y*q**(j+1))*(1-q**(j+1)/y)
    return r
def J(N): return sp.expand(sum(h[n]*Q(q**N, n) for n in range(N)))
Js = [J(N) for N in range(13)]
for N in range(10):
    e = sum(a[j].subs(x, q**N)*Js[N+j] for j in range(4)) - rhs.subs(x, q**N)
    assert sp.simplify(e) == 0, N
print("[J] ok  N = 0..9")

X = sp.Symbol('X')
Pa = (-X**4*q**3*x + X**3*q**5*x**2 + X**3*q**2*x + X**3*q**2 - X**2*q**4*x**2 - X**2*q**4*x
      - X**2*q**2*x - X**2*q*x - X**2*q + X*q**4*x**2 + X*q**3*x**2 + X*q**3*x + X*q + X - q**2*x)
kp = (q*x+1)*(q*x**2-1)*(q**2*x+1)*(q**3*x**2-1)*(q**5*x**2-1)
def W(Xv, h0, h1): return q*kp*(Pa.subs(X, Xv)*h0/Xv**2 - (q**2*x-Xv)*(q*x*Xv-1)*h1/(q*Xv**2))
def R(n):
    r = sp.Integer(1)
    for j in range(n): r *= (1-q**(j-2)/x)*(1-x*q**(j+1))
    return r
def G(n): return x*R(n)*W(q**n, h[n], h[n+1])
assert sp.simplify(G(0)+rhs) == 0
print("[G0] ok")
for n in range(7):
    lhs = sum(a[j]*h[n]*Q(q**j*x, n) for j in range(4))
    assert sp.simplify(lhs-(G(n+1)-G(n))) == 0, n
print("[L] ok  n = 0..6")
A52 = L**3 + (M**10-M**8+2*M**4+2*M**2-1)*L**2 - (M**14-2*M**12-2*M**10+M**6-M**4)*L + M**14
hom = sum(a[j].subs(q, 1).subs(x, M**2)*L**j for j in range(4))
assert sp.expand(hom + (M-1)**3*(M+1)**3*(M**2+1)**2*A52) == 0
print("[A] ok")
