"""A4 DGMLY probe: exact tests per PREREGISTRATION.md. No measured values."""
import itertools, sympy as sp
q = sp.symbols('q', positive=True)
qi = 1/q
x = (2*q-1)/q
h = q - qi
def qint(n): return sp.simplify((q**n - q**-n)/(q - qi))
targets = {'x': x, '1/x': 1/x, 'x^2': x**2, '1/x^2': 1/x**2}
def is0(e): return sp.simplify(sp.together(e)) == 0
def mono_diag(r):
    out=[]
    for nm,t in (('x',x),('1/x',1/x)):
        rr = sp.factor(sp.together(r/t)); n,d = sp.fraction(rr)
        if sp.Poly(n,q).is_monomial and sp.Poly(d,q).is_monomial: out.append(f"r/{nm}={rr}")
    return out
def T1(r):
    r = sp.together(r)
    if r == 0 or sp.simplify(r)==sp.zoo: return ('undefined',[])
    for nm,t in targets.items():
        for s in (1,-1):
            if is0(r - s*t): return (f"PASS r={'-' if s<0 else ''}{nm}", [])
    for nm,t in (('x',x),('1/x',1/x)):
        if is0(r**2 - t): return (f"PASS r^2={nm}", [])
    return ('fail', mono_diag(r))
# H3 reps (HeckeH3.lean stdRep3)
g = {1: sp.Matrix([[q,1],[0,-qi]]), 2: sp.Matrix([[-qi,0],[1,q]])}
gi = {k: sp.simplify(v.inv()) for k,v in g.items()}
for k in (1,2): assert sp.simplify(g[k]**2 - (h*g[k]+sp.eye(2))) == sp.zeros(2)
assert sp.simplify(g[1]*g[2]*g[1]-g[2]*g[1]*g[2]) == sp.zeros(2)
def chi(word):  # word: list of +-1,+-2
    M = sp.eye(2); t=sp.Integer(1); s=sp.Integer(1)
    for a in word:
        M = M*(g[a] if a>0 else gi[-a]); t*= q if a>0 else qi; s*= -qi if a>0 else -q
    return {'(3)': sp.simplify(t), '(2,1)': sp.simplify(M.trace()), '(1^3)': sp.simplify(s)}
dims = {'(3)':1,'(2,1)':2,'(1^3)':1}
words = {
 'sigma1':[1], 'sigma1^2':[1,1], 'sigma1 sigma2':[1,2], 'sigma1^5':[1]*5,
 'Delta^2':[1,2]*3, 'sigma1 sigma2^-1':[1,-2], '(sigma1 sigma2^-1)^3':[1,-2]*3,
 'halfBorromean rg':[-1,2,1,-2]}
tubes = [[-1,2,1,-2],[-2,1,2,-1],[-1,-2,1,2]]
lines=[]; passes=[]
def rec(group, label, XA, XV):
    r = sp.together(XA/XV) if XV!=0 else None
    res,diag = ('undefined (X_V=0)',[]) if r is None else T1(r)
    lines.append(f"| {group} | {label} | `{sp.factor(XA)}` | `{sp.factor(XV)}` | `{sp.factor(r) if r is not None else '-'}` | {res} {'; '.join(diag)} |")
    if res.startswith('PASS'): passes.append((group,label,XA,XV,res))
pairs = [('(2,1)','(3)'),('(1^3)','(3)'),('(1^3)','(2,1)')]
def chars_of(wordname):
    if wordname=='colour sum':
        cs=[chi(w) for w in tubes]; return {k: sp.simplify(sum(c[k] for c in cs)) for k in dims}
    return chi(words[wordname])
for wn in list(words)+['colour sum']:
    c = chars_of(wn)
    for A,V in pairs:
        grp = 'P1' if (A,V)==('(2,1)','(3)') else 'P3'
        rec(grp, f"{wn}: chi{A}/chi{V}", c[A], c[V])
        rec('P2' if grp=='P1' else 'P3n', f"{wn}: (chi/dim){A}/(chi/dim){V}", c[A]/dims[A], c[V]/dims[V])
# secondary sweep
sweep_hits=[]; nsweep=0
letters=[1,-1,2,-2]
for L in range(1,5):
    for w in itertools.product(letters, repeat=L):
        if any(w[i]==-w[i+1] for i in range(L-1)): continue
        c=chi(list(w)); nsweep+=1
        for A,V in pairs:
            for norm in (False,True):
                XA=c[A]/(dims[A] if norm else 1); XV=c[V]/(dims[V] if norm else 1)
                if XV==0: continue
                res,_=T1(XA/XV)
                if res.startswith('PASS'): sweep_hits.append((w,A,V,norm,res))
# P4
rec('P4','T1 eigenvalue: vector(+q) / pseudoscalar(-1/q)', q, -qi)
rec('P4','H_hyp eigenvalue: vector / pseudoscalar', h**2*qint(2), -h**2*qint(2))
# cleared projector traces on S^(2,1): E+ = T1 + q^-1, E- = q - T1
Ep = g[1]+qi*sp.eye(2); Em = q*sp.eye(2)-g[1]
rec('P4','tr E+ / tr E- on S^(2,1)', sp.simplify(Ep.trace()), sp.simplify(Em.trace()))
rec('P4','tr(E+ H_hyp)/tr(E- H_hyp) (from Lean docstring)', h**2*qint(2)**2, -h**2*qint(2)**2)
# P5 Markov traces
for zn,z in (('z_D=q^3/(q^2+1)', q**3/(q**2+1)), ('z=1', sp.Integer(1))):
    trs = (z+qi)/qint(2); tra=(q-z)/qint(2)
    rec('P5', f"tr(P_a)/tr(P_s) at {zn}", tra, trs)
    rec('P5', f"tr(P_s)/tr(P_a) at {zn}", trs, tra)
# P6
rec('P6','(1+hbar_q)/(1+hbar_{1/q})', x, 2-q)
ev = sp.simplify((x + x.subs(q,1/q))/2); od = sp.simplify((x - x.subs(q,1/q))/2)
rec('P6','bar-even/bar-odd parts of 1+hbar', ev, od)
rec('P6','bar-odd/bar-even parts of 1+hbar', od, ev)
# P7
hb = 1-qi
rec('P7','(1+hbar)/(1-hbar)', 1+hb, 1-hb)
# P8
rec('P8','U_q(sl2) qdim Sym^2 / Lambda^2', qint(3), sp.Integer(1))
rec('P8','U_q(sl3) qdim Sym^2 / Lambda^2', qint(3)*qint(4)/qint(2), qint(3))
# P9
a2 = h/(1-q**4); am2 = -q**4*a2
rec('P9','a_{-2}/a_2', am2, a2)
# P10
rec('P10','[5]/[3] vs G=3-4/[3]', qint(5)/qint(3), 3-4/qint(3))
rec('P10','d=[3]/[2]^2 vs 1', qint(3)/qint(2)**2, sp.Integer(1))
rec('P10','<A>/<M_V> = 2', sp.Integer(2), sp.Integer(1))
# Group III
rec('P11','(1-hbar^2)/(1-hbar)', 1-hb**2, 1-hb)
rec('P12','eta_q / q^-2', (2*q-1)/q**3, q**-2)
rec('P13','(2q-1)/q', 2*q-1, q)
rec('P14','d_H / q^-1', (2*q-1)**2/q**3, qi)
rec('P15','q/(1+hbar)', q, x)
# T3
alpha = sp.symbols('alpha')
t3=[]
for grp,label,XA,XV,res in passes:
    r = sp.simplify(XA/XV)
    K = sp.simplify(XA*XV/(XA-XV))
    D = sp.Rational(3,4)*K*sp.log(r)
    coeff_mult = 2 if 'r^2' in res else (sp.Rational(1,2) if 'x^2' in res else 1)
    logcoef = sp.simplify(sp.Rational(3,4)*K*coeff_mult)
    eq = sp.factor(sp.together(logcoef-1)); n,_=sp.fraction(eq)
    roots = sp.solve(n, q) if n.has(q) else ('identically 0' if n==0 else 'never')
    reqXV = sp.factor(sp.Rational(4,3)*(x-1)/x/coeff_mult)
    t3.append(f"| {grp} | {label} | {res} | `K = X_AX_V/(X_A−X_V) = {sp.factor(K)}` | `(3/4)K·(log mult {coeff_mult}) = {sp.factor(logcoef)}` | log-coef = 1 only at q ∈ {roots} (not an identity) | constant: DGMLY 0 vs model 1 → **fail** | required X_V/m_π² for log-coef 1: `{reqXV}`; pair has X_V = `{sp.factor(XV)}` |")
print("\n".join(lines)); print("SWEEP words:",nsweep,"hits:",sweep_hits)
print("PASSES:",[(p[0],p[1],p[4]) for p in passes]); print("\n".join(t3))
# structural: required X_V < 2/3 for q>1
print("req X_V bound:", sp.simplify(sp.Rational(4,3)*(x-1)/x), sp.limit(sp.Rational(4,3)*(x-1)/x,q,sp.oo))
