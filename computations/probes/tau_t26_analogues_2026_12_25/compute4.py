import sympy as sp
q,u=sp.symbols('q u')
exec(open(__import__('os').path.join(__import__('os').path.dirname(__file__),'compute.py')).read().split('# linking numbers')[0].replace('print(','(lambda *a,**k:None)('))
for k in range(1,6):
    w=[(0,1)]*(2*k)+[(1,-1)]; Z=img(genZ,w); print('k',k,'imgZ',Z.tolist(),'tr',Z.trace(),'psl5',psl5(Z))
# positivity certificates: 10q = 11+u
def taylor(p,deg):
    P=sp.expand(10**deg*p.subs(q,(11+u)/10)); return sp.Poly(P,u).all_coeffs()[::-1]
pe=q**26+2*q**22+2*q**18-2*q**16-2*q**12-2*q**8-2*q**4-1
print('framed tau-e coeffs (u^0..):',taylor(pe,26), all(c>0 for c in taylor(pe,26)))
pf=q**14-q**8-1
print('full tau-e:',taylor(pf,14), all(c>0 for c in taylor(pf,14)))
