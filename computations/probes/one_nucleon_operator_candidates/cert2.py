import sympy as sp
p,u,v=sp.symbols('p u v')
K=5*p**12-5*p**11-9*p**10-5*p**9-9*p**8+9*p**7-9*p**6+9*p**5+5*p**4+9*p**3+5*p**2+9*p+5
n=12
X=1113*v+2000*u; Y=1000*(u+v)
Kh=sp.Poly(sp.expand(sum(K.coeff(p,k)*X**k*Y**(n-k) for k in range(n+1))),u,v)
c=[Kh.coeff_monomial(u**i*v**(n-i)) for i in range(n+1)]
print([sp.sign(x) for x in c])
# check identity: 887000^12 K(p) = sum c_i u^i v^(n-i) with u=1000p-1113, v=2000-1000p
chk=sp.expand(887000**n*K - sum(c[i]*(1000*p-1113)**i*(2000-1000*p)**(n-i) for i in range(n+1)))
print("id",chk)
ratios=[-c[i]/sp.binomial(n,i) for i in range(n+1)]
d=min(ratios); print(float(d))
import math
# pick delta = power-of-ten-ish integer <= d
delta=10**int(math.floor(math.log10(float(d)))); print(delta, all(c[i]+delta*sp.binomial(n,i)<=0 for i in range(n+1)))
open(__import__('os').path.join(__import__('os').path.dirname(__file__),'coeffs.txt'),'w').write(repr((c,delta)))
print(max(len(str(x)) for x in c))
