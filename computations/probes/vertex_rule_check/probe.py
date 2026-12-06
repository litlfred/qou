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
