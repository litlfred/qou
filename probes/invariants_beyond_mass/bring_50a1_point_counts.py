# Count points of Bring's curve p1=p2=p3=0 in P^4 over F_p, compare with elliptic curves of conductor 50.
import sys
def primes(n):
    return [p for p in range(7,n) if all(p%d for d in range(2,int(p**.5)+1))]
def bring_count(p):
    inv=lambda a: pow(a,p-2,p)
    # roots-count table for cubic t^3 - e1 t^2 + e2 t - e3
    total=0
    cube={}
    for x1 in range(p):
        for x2 in range(p):
            P1=(-(x1+x2))%p; P2=(-(x1*x1+x2*x2))%p; P3=(-(x1**3+x2**3))%p
            e1=P1; e2=(e1*P1-P2)*inv(2)%p; e3=(e2*P1-e1*P2+P3)*inv(3)%p
            key=(e1,e2,e3)
            if key not in cube:
                roots=[t for t in range(p) if (t**3-e1*t*t+e2*t-e3)%p==0]
                if len(roots)==3: n=6
                elif len(roots)==2:
                    n=3  # double root
                elif len(roots)==1:
                    r=roots[0]
                    # triple root iff cubic == (t-r)^3
                    n=1 if (e1-3*r)%p==0 and (e2-3*r*r)%p==0 else 0
                else: n=0
                cube[key]=n
            total+=cube[key]
    return (total-1)//(p-1)
def ec_ap(a,p):
    a1,a2,a3,a4,a6=a; n=0
    for x in range(p):
        for y in range(p):
            if (y*y+a1*x*y+a3*y-(x**3+a2*x*x+a4*x+a6))%p==0: n+=1
    return p-n  # p+1-(n+1)
curves={'50a1':[1,0,1,-1,-2],'50b1':[1,1,1,-3,1]}
N=int(sys.argv[1]) if len(sys.argv)>1 else 60
for p in primes(N):
    c=bring_count(p); A=p+1-c
    print(p, c, 'trace', A, {k:4*ec_ap(v,p) for k,v in curves.items()})
