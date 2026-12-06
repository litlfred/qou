import sympy as sp
from mpmath import mp, mpf
q=sp.symbols('q',positive=True)
o=(q-1/q)/(q+1/q)
oo=2*o/(1+o**2)
print('C==D exact', sp.simplify(oo-sp.tanh(2*sp.log(q)).rewrite(sp.exp))==0)
print('(1+o)^2=(1+oo)(1+o^2) exact', sp.simplify((1+o)**2-(1+oo)*(1+o**2))==0)
mp.dps=30
qv=mpf('1.10997858275138')
ov=((qv-1/qv)/(qv+1/qv)); oov=2*ov/(1+ov**2)
need=mpf('0.824947')
for n,F in [('P (1+o)^-2',(1+ov)**-2),('C 1/(1+o(+)o)',1/(1+oov)),('S 1/(1+o)',1/(1+ov)),('1/(1+2o)',1/(1+2*ov)),('(1-o)^2',(1-ov)**2)]:
    print(n,mp.nstr(F,8),mp.nstr((F/need-1)*100,4),'%')
print('geometric mean of P and C',mp.nstr(mp.sqrt((1+ov)**-2/(1+oov)),8))
