import sympy as sp
exec(open(__import__('os').path.join(__import__('os').path.dirname(__file__),'compute.py')).read().split('# ---------- J at i')[0].replace('print(','(lambda *a,**k:None)('))
# general T(2,2k) family sigma0^{2k} sigma1^{-1}, writhe 2k-1
fam={}
for k in range(1,7):
    w=[(0,1)]*(2*k)+[(1,-1)]
    fam[k]=sp.factor(mass(w,2*k-1))
    print(k,fam[k], ' J(i)=',sp.simplify((fam[k]/(q**2+1)).subs(q,sp.I)))
print('m(sigma0^2 sigma1^-1)==m_e:',sp.simplify(fam[1]-m['e'])==0,' fam2==mu',sp.simplify(fam[2]-m['mu'])==0,' fam3==tau',sp.simplify(fam[3]-m['tau'])==0)
# closed-form guess: m_k = [2]_q^? ... test recursion in k
for k in range(1,6):
    d=sp.factor(sp.simplify(fam[k+1]-fam[k])); print('m_%d-m_%d ='%(k+1,k), d)
# guess formula: q^{-2w}( (q^4+1)q^w + q^2 tr )*(q^2+1)/q^3 ; tr(r21a^{2k} r21bI)
k=sp.symbols('k',integer=True,positive=True)
for kk in range(1,6):
    T=(r21a**(2*kk)*r21bI).trace(); print('tr',kk,sp.factor(sp.simplify(T)))
