exec(open('probe.py').read().split('# writhe / purity')[0].replace("for k in (1,2):","for k in ():"))
from functools import reduce
for k in (1,2):
    D=sp.simplify(V**(3*k)-sp.eye(6))
    nums=[sp.numer(sp.together(e)) for e in D if e!=0]
    g=reduce(sp.gcd,nums); print(f"V^{3*k}-1: gcd of entry numerators =",sp.factor(g))
