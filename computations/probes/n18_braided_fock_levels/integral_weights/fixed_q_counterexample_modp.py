import sys
sys.path.insert(0,__import__('os').path.join(__import__('os').path.dirname(__file__),'..'))
import modp
from modp import F,deficit
f=lambda x,p:(pow(x,6,p)+pow(x,5,p)-pow(x,4,p)-pow(x,3,p)-pow(x,2,p)+x+1)%p
from sympy import isprime
found=0
for p in range(10007,200000):
    if not isprime(p): continue
    roots=[x for x in range(2,p) if f(x,p)==0] if p<30000 else []
    if not roots: continue
    F.p=p
    for r in roots[:2]:
        qq=F(r)
        d_m1=deficit(5,qq,qq**(-1))[2]; d_n=deficit(5,qq,qq**5)[2]; d_ctrl=deficit(5,F(3),F(3)**(-1))[2]
        print('p',p,'q root',r,'deficit depth5 at lambda=-1:',d_m1,' at lambda=5:',d_n,' control q=3:',d_ctrl,flush=True)
    found+=1
    if found>=3: break
