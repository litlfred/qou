"""κ at the C5-fixed cusps (Dec 26 2026): fibre characters and A5-content of H^0(K^k(D)^(k-1)).
Exact (sympy). Preregistration: kappa-c5-cusps-prereg.md. Reuses bring_modular_forms_a5_content.py."""
import os, sys; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sympy as sp
from bring_modular_forms_a5_content import content, z
print("fibre char at C5 cusp with tangent a=z^j: lam = a^-k * a^m")
for k in range(1,6):
    m = 0 if k==1 else k-1
    lam = sp.simplify((z**1)**(-k)*(z**1)**m)
    c,_=content(k,m); cM=content(1,1)[0] if k==1 else None
    deg = 6*k+24*m; degD = deg-24
    print(f"k={k} m={m}: lam(j=1)={sp.nsimplify(lam)}  4:{c['4']} 5:{c['5']} 3:{c['3']} 3':{c[chr(51)+chr(39)]} 1:{c['1']}  deg L(-D)={degD}")
c,_=content(1,1); print("M2 (k=1,m=1): lam=", sp.simplify(z**-1*z), " 4:",c['4']," 5:",c['5'])
for k in (2,3):
    c,t=content(k,k-1); print(k,[sp.nsimplify(x) for x in t])
