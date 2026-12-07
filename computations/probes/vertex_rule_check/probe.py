import sympy as sp
q,o1,o2=sp.symbols('q o1 o2',positive=True)
o=(q-1/q)/(q+1/q)
zD=q**3/(q**2+1)
res={}
res["A: z_D - q(1+o)/2"]=sp.simplify(zD-q*(1+o)/2)
res["B: (1+o)(q^2+1)-2q^2"]=sp.simplify((1+o)*(q**2+1)-2*q**2)
res["B: (1+o)/(1-o) - q^2"]=sp.simplify((1+o)/(1-o)-q**2)
res["B: weak (1+o)^-2 - ((q^2+1)/(2q^2))^2"]=sp.simplify((1+o)**-2-((q**2+1)/(2*q**2))**2)
comp=1+(o1+o2)/(1+o1*o2)
res["C: (1+o1)(1+o2) - (1+osum)"]=sp.factor(sp.simplify((1+o1)*(1+o2)-comp))
res["C: (1+o1)(1+o2)/(1+o1 o2) - (1+osum)"]=sp.simplify((1+o1)*(1+o2)/(1+o1*o2)-comp)
for k,v in res.items(): print(k,"=",v)
# Test D
P=q**12-3*q**10+3*q**8-5*q**6+3*q**4-3*q**2+1
eps=(q**2-1)*P/(q**4*(q**2+1)**3)
ps=(q**2+1)**3/(3*q**3)*eps
h=(1+o)/2
print("D1: eps*((1+o)/2)^-3 * q^-3... eps - ((1+o)/2)**3*(q**2-1)*P/q**10 =",sp.simplify(eps-h**3*(q**2-1)*P/q**10))
print("D2: per-state Q coefficient - (q^2-1)P/(3q^7) =",sp.simplify(ps-(q**2-1)*P/(3*q**7)))
print("D3: ((1+o)/2)^3 * [2]^3 / q^3 =",sp.simplify(h**3*((q**2+1)**3/q**3)/q**3))
