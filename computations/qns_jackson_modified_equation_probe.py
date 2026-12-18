#!/usr/bin/env python3
"""Route A (bean qou-u8n4, parent qou-0nqs): modified-equation analysis of the
q-NS advection term discretised by Jackson q-differences.

Exact, symbolic (sympy). No float anywhere. NO FITTING: no chart or state is
chosen to produce hbar_q/2; every coefficient is reported as computed.

Notation: q > 1, eps = q - 1, hb = hbar_q = 1 - 1/q, h = ln q, theta = x d/dx.
  D+ f = (f(qx) - f(x))   / (eps x)        (forward Jackson, corpus convention [n]_q)
  D- f = (f(x) - f(x/q))  / (hb x)         (backward Jackson)
  D0 f = (f(qx) - f(x/q)) / ((q - 1/q) x)  (symmetric)

E1  Exact all-order Taylor form on polynomials up to degree NMAX:
      D+ = sum_k eps^(k-1)/k!          x^(k-1) d^k
      D- = sum_k (-hb)^(k-1)/k!        x^(k-1) d^k
      D0 = sum_k (eps^k-(-hb)^k)/(k!(eps+hb)) x^(k-1) d^k
    so the x d^2 coefficients are +eps/2, -hb/2, +eps*hb/2 respectively.
E2  Log chart y = ln x (uniform q-lattice, step h): x D- = theta - (hb/2) theta(theta-1) + O(hb^2),
    x D+ = theta + (eps/2) theta(theta-1) + O(eps^2), x D0 = theta + O(hb^2).
E3  Fully discrete frozen-coefficient advection f_t + w theta f = 0 (w = log-chart
    speed), backward Jackson in space, forward Euler in time, Courant number
    C = w dt / hb (the coefficient in the update f^{n+1} = f^n - C (f(x) - f(x/q))).
    Warming-Hyett from the amplification factor G = 1 - C(1 - e^{-i h k}):
      nu_total = (hb/2) w (1 - C)   at leading order (h -> 0 with C fixed),
    and the induced drift: the theta coefficient is w(1 + ...) (see E3b).
E4  Spectral ladder (Fourier modes e^{i k y}, symbol i k -> i [k]_q, [k]_q real):
    the symbol is purely imaginary, so the induced viscosity is exactly 0 (dispersive only).
E5  C = 1 gives G = e^{-i h k} exactly: exact one-q-step transport per tick, nu = 0 to all orders.
"""
import sympy as sp

x, q = sp.symbols('x q', positive=True)
eps = q - 1
hb = 1 - 1/q
NMAX = 9
results = []


def report(name, ok):
    results.append((name, ok))
    print(f"{'PASS' if ok else 'FAIL'}  {name}")


def Dp(f):
    return sp.cancel((f.subs(x, q*x) - f) / (eps*x))


def Dm(f):
    return sp.cancel((f - f.subs(x, x/q)) / (hb*x))


def D0(f):
    return sp.cancel((f.subs(x, q*x) - f.subs(x, x/q)) / ((q - 1/q)*x))


def taylor_op(coef, f):
    return sum(coef(k) * x**(k-1) * sp.diff(f, x, k) for k in range(1, NMAX+1))


cp = lambda k: eps**(k-1) / sp.factorial(k)
cm = lambda k: (-hb)**(k-1) / sp.factorial(k)
c0 = lambda k: (eps**k - (-hb)**k) / (sp.factorial(k)*(eps+hb))

ok = all(sp.simplify(Dp(x**n) - taylor_op(cp, x**n)) == 0 and
         sp.simplify(Dm(x**n) - taylor_op(cm, x**n)) == 0 and
         sp.simplify(D0(x**n) - taylor_op(c0, x**n)) == 0 for n in range(0, NMAX+1))
report(f"E1 exact all-order Taylor form of D+, D-, D0 on x^0..x^{NMAX}", ok)
ok = (sp.simplify(cp(2) - eps/2) == 0 and sp.simplify(cm(2) + hb/2) == 0
      and sp.simplify(c0(2) - eps*hb/2) == 0)
report("E1 x d^2 coefficients: D+ -> +(q-1)/2, D- -> -hbar_q/2, D0 -> +(q-1)hbar_q/2", ok)
# backward Jackson monomial truncation (the Lean lemma): sum_{k<n}(1-hb)^k = n - C(n,2) hb + O(hb^2)
H, N = sp.symbols('H N')
ok = all(sp.expand(sum((1-H)**k for k in range(n))).coeff(H, 1) == -sp.binomial(n, 2)
         and sp.expand(sum((1-H)**k for k in range(n))).coeff(H, 0) == n for n in range(0, 12))
report("E1 monomial: sum_{k<n}(1-H)^k = n - C(n,2) H + O(H^2), n=0..11", ok)

# E2: log chart symbols on x^n (theta -> n), expanded in the small parameter
n, s = sp.symbols('n s')
qs = 1 + s  # eps = s
sym_p = ((qs**n - 1) / s)                      # x D+ on x^n
sym_m = ((1 - qs**(-n)) / (1 - 1/qs))          # x D- on x^n
sym_0 = ((qs**n - qs**(-n)) / (qs - 1/qs))     # x D0 on x^n
def ser(e, var, order=2):
    return sp.simplify(sp.series(e, var, 0, order).removeO())
ok_p = sp.simplify(ser(sym_p, s) - (n + s/2*n*(n-1))) == 0
# for D- expand in hb: q = 1/(1-t)
t = sp.symbols('t')
sym_m_t = sym_m.subs(s, 1/(1-t) - 1)
ok_m = sp.simplify(ser(sym_m_t, t) - (n - t/2*n*(n-1))) == 0
ok_0 = sp.simplify(ser(sym_0, s) - n) == 0
report("E2 log chart: xD+ = th+(eps/2)th(th-1), xD- = th-(hb/2)th(th-1), xD0 = th, +O(2nd)", ok_p and ok_m and ok_0)

# E3: Warming-Hyett via amplification factor. Mode e^{i k y}, theta -> i k.
# Scheme: f^{n+1} = f^n - C (f(y) - f(y-h)), C = w dt / hb, hb = 1 - e^{-h}.
k, C, w, h = sp.symbols('k C w h', positive=True)
hb_h = 1 - sp.exp(-h)
dt = C*hb_h/w
G = 1 - C*(1 - sp.exp(-sp.I*h*k))
# modified equation f_t = (ln G / dt) f ; write ln G/dt = -w (i k) a1 + w (i k)^2 nu_coeff + ...
L = sp.log(G)/dt
Ls = sp.series(L, h, 0, 2).removeO()          # order h^0 and h^1 at fixed C, k
Ls = sp.expand(sp.simplify(Ls))
# coefficient of (i k): drift ; coefficient of (i k)^2: viscosity
drift = sp.simplify(sp.expand(Ls).coeff(k, 1) / (-sp.I))
visc = sp.simplify(sp.expand(Ls).coeff(k, 2) / (sp.I**2))
print("   E3 drift coeff (of -d_y):", sp.factor(drift))
print("   E3 viscosity coeff (of d_y^2):", sp.factor(visc))
# expected: drift = w (1 + h/2) + O(h^2)  [h/hb = 1 + h/2 + ...],  visc = (h/2) w (1 - C) + O(h^2)
ok_d = sp.simplify(drift - w*(1 + h/2)) == 0
ok_v = sp.simplify(visc - h/2*w*(1 - C)) == 0
report("E3 Warming-Hyett: nu_total = (h/2) w (1-C) = (hbar_q/2) w (1-C) + O(2nd), C = w dt/hbar_q", ok_v)
report("E3b induced drift: w (1 + h/2): theta - (hb/2)(theta^2 - theta) carries a +hb/2 drift", ok_d)
# E3c: semi-discrete limit (dt -> 0, i.e. C -> 0) gives nu = hbar_q w / 2
report("E3c semi-discrete (C=0): nu = (hbar_q/2) w at leading order", sp.simplify(visc.subs(C, 0) - h*w/2) == 0)
# E4: spectral ladder symbol i [k]_q, [k]_q real for real q: Re(symbol) = 0 -> zero dissipation
kq = (q**k - 1)/(q - 1)
report("E4 spectral ladder symbol i[k]_q has zero real part (nu_induced = 0)", sp.re(sp.I*kq) == 0)
# E5: C = 1 exact transport
report("E5 C = 1: G = e^{-i h k} exactly (exact one-q-step shift, nu = 0 all orders)",
       sp.simplify(G.subs(C, 1) - sp.exp(-sp.I*h*k)) == 0)

if not all(ok for _, ok in results):
    raise SystemExit(1)
print(f"\nALL {len(results)} CHECKS PASS")
