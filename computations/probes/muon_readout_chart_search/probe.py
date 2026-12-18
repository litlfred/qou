"""Attack 3 probe: first correction to the readout -dTheta/du across charts and shift mixtures.
Preregistration: PREREGISTRATION.md beside this file. Exact algebra only (sympy):
the numeric check N1/N2 was removed by owner card 2026-12-14 21:30Z ("Make the probe exact");
its disclosed output is in the audit."""
import sympy as sp
t,u,s = sp.symbols('t u s')
z = sp.exp(sp.I*sp.pi/3)
x = sp.Symbol('x')
# polylog Li_{2-m}(x) for m>=2 as rational functions
Li = {2: x/(1-x)}
for m in range(3,7): Li[m] = sp.simplify(x*sp.diff(Li[m-1],x))
ImLi = {m: sp.nsimplify(sp.simplify(sp.im(sp.expand_complex(Li[m].subs(x,z))))) for m in Li}
Lval = sp.Symbol('L')  # L(chi_-3,2)
V = sp.Rational(3,2)*sp.sqrt(3)*Lval
ORDER = 5
def theta_series(shift):
    # Theta_s(t) = V/t + 2*Im Li1(z) B1(1-s) + sum_{m>=2} 2 B_m(1-s) ImLi_{2-m}(z) t^{m-1}/m!
    expr = V/t + 2*sp.bernoulli(1,1-shift)*(sp.pi/3)   # Im Li_1(z) = -arg(1-z) = pi/3
    for m in range(2,ORDER+1):
        expr += 2*sp.bernoulli(m,1-shift)*ImLi[m]*t**(m-1)/sp.factorial(m)
    return sp.expand(expr)
q = sp.exp(t)
mixtures = {
 'Jackson (s=0)': [(1,0)],
 'Faddeev (s=1/2)': [(1,sp.Rational(1,2))],
 'Simpson (1/6,2/3,1/6 on 0,1/2,1)': [(sp.Rational(1,6),0),(sp.Rational(2,3),sp.Rational(1,2)),(sp.Rational(1,6),1)],
 'Gauss-Legendre-2 (1/2 +- sqrt3/6)': [(sp.Rational(1,2),sp.Rational(1,2)-sp.sqrt(3)/6),(sp.Rational(1,2),sp.Rational(1,2)+sp.sqrt(3)/6)],
}
charts = {
 't = log q': t,
 'hbar_q = 1 - 1/q': 1-1/q,
 'q - 1': q-1,
 '2(q-1)/(q+1)': 2*(q-1)/(q+1),
 '2 sinh(t/2)': 2*sp.sinh(t/2),
 'sinh t': sp.sinh(t),
 '2 tanh(t/2)': 2*sp.tanh(t/2),
 'tanh t': sp.tanh(t),
}
def inverse_series(uexpr, n=5):
    # t = u + a2 u^2 + ... with u = uexpr(t)
    a = sp.symbols('a2:%d'%(n+1)); tt = u + sum(a[i]*u**(i+2) for i in range(n-1))
    ser = sp.series(uexpr.subs(t,tt), u, 0, n+1).removeO() - u
    sol = sp.solve([ser.coeff(u,k) for k in range(2,n+1)], a, dict=True)[0]
    return sp.expand(tt.subs(sol))
print('Im Li_{2-m}(zeta6):', ImLi)
results = {}
for cname,cexpr in charts.items():
    tu = inverse_series(cexpr)
    beta, gamma = tu.coeff(u,2), tu.coeff(u,3)
    S = sp.simplify(6*(gamma-beta**2))
    for mname,mix in mixtures.items():
        th = sum(w*theta_series(sh) for w,sh in mix)
        thu = sp.series(sp.expand(th.subs(t,tu)), u, 0, 4).removeO()
        thu = sp.expand(thu)
        kappa = 0
        e1 = sp.nsimplify(sp.simplify(thu.coeff(u,1)))
        e2 = sp.simplify(thu.coeff(u,2)); e3 = sp.simplify(thu.coeff(u,3))
        f1 = sp.simplify(sum(w*sp.bernoulli(2,sh) for w,sh in mix)*sp.sqrt(3)/2)
        pred = sp.simplify(f1 - V*S/6)
        assert sp.simplify(e1-pred)==0, (cname,mname,e1,pred)
        results[(cname,mname)] = (S,e1,e2,e3,cexpr)
        print(f'{cname:18s} S={str(S):5s} | {mname:34s} e1 = {sp.simplify(e1)}   (zero: {sp.simplify(e1)==0})')
