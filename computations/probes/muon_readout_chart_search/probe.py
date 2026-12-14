"""Attack 3 probe: first correction to the readout -dTheta/du across charts and shift mixtures.
Preregistration: PREREGISTRATION.md beside this file. mpmath direct sums, no nsum."""
import sympy as sp, mpmath as mp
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
# ---- numerics ----
mp.mp.dps = 40
Lnum = mp.mpf(3)/2*0  # placeholder
Vn = 2*mp.clsin(2, mp.pi/3); Ln = Vn/(mp.mpf(3)/2*mp.sqrt(3))
zn = mp.expjpi(mp.mpf(1)/3)
def dtheta(sh, tv):
    # d/dt of -2 sum arg(1 - z e^{-(k+s)t}) = 2 Im sum_k  -(k+s) z e^{-y}/(1 - z e^{-y})
    tot = mp.mpf(0); k = 0
    while True:
        y = (k+sh)*tv
        if y > 110: break
        w = zn*mp.e**(-y); tot += -(k+sh)*mp.im(w/(1-w)); k += 1
    return 2*tot
tsym = t
print('\nN1/N2 numerics (R_u - V/u^2 against -e1 - 2 e2 u - 3 e3 u^2):')
for (cname,mname),(S,e1,e2,e3,cexpr) in results.items():
    mix = mixtures[mname]
    uf = sp.lambdify(tsym, cexpr, 'mpmath'); upf = sp.lambdify(tsym, sp.diff(cexpr,tsym), 'mpmath')
    for tv in (mp.mpf('0.01'), mp.mpf('0.003')):
        dth = sum(mp.mpf(sp.N(w,50))*dtheta(mp.mpf(sp.N(sh,50)), tv) for w,sh in mix)
        uv = uf(tv); R = -dth/upf(tv)
        lhs = R - Vn/uv**2
        sub = {Lval: Ln}
        pred = -(mp.mpf(sp.N(e1.subs(sub),50)) + 2*mp.mpf(sp.N(e2.subs(sub),50))*uv + 3*mp.mpf(sp.N(e3.subs(sub),50))*uv**2)
        print(f'  {cname:18s} {mname:34s} t={mp.nstr(tv,3):6s} R-V/u^2={mp.nstr(lhs,12):>18s} pred={mp.nstr(pred,12):>18s} diff={mp.nstr(lhs-pred,3)}')
print('\nL(chi_-3,2) =', mp.nstr(Ln,20), ' L/4 =', mp.nstr(Ln/4,12), ' V =', mp.nstr(Vn,20))
# comparison row only
q0 = mp.mpf('1.10997858275138080759'); t0 = mp.log(q0); h0 = 1-1/q0
print('\nComparison row only (q0 proton pin, as given): V/hbar_q^2 =', mp.nstr(Vn/h0**2,15), ' V/t^2 =', mp.nstr(Vn/t0**2,15), ' ratio-1 =', mp.nstr((h0/t0)**2-1,8))
for mname in ('Simpson (1/6,2/3,1/6 on 0,1/2,1)','Gauss-Legendre-2 (1/2 +- sqrt3/6)'):
    mix = mixtures[mname]
    dth = sum(mp.mpf(sp.N(w,50))*dtheta(mp.mpf(sp.N(sh,50)), t0) for w,sh in mix)
    print(f'  {mname}: R_t(q0) = {mp.nstr(-dth,15)}  vs V/hbar_q^2: {mp.nstr(-dth/(Vn/h0**2)-1,8)}  vs V/t^2: {mp.nstr(-dth/(Vn/t0**2)-1,8)}')
