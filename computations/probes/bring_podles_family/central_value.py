"""q-difference realisation of the one-holed torus algebra: X=z+1/z, Y=t^(-1/2)(A(z)S+A(1/z)S^-1), S z = q z S,
A=(1-t z^2)/(1-z^2): Askey-Wilson operator with parameters (r,-r,h,-h), r^2=t, h^2=q=base."""
import sympy as sp
z,h,r=sp.symbols('z h r'); q=h**2; t=r**2
def mul(P,Q):
    o={}
    for i,a in P.items():
        for j,b in Q.items(): o[i+j]=o.get(i+j,0)+a*b.subs(z,q**i*z)
    return {k:v for k,v in ((k,sp.factor(sp.together(v))) for k,v in o.items()) if v!=0}
def add(*ts):
    o={}
    for c,P in ts:
        for k,v in P.items(): o[k]=o.get(k,0)+c*v
    return {k:v for k,v in ((k,sp.factor(sp.together(v))) for k,v in o.items()) if v!=0}
A=(1-t*z**2)/(1-z**2)
X={0:z+1/z}; Y={1:A/r,-1:sp.simplify(A.subs(z,1/z))/r}
for name,(P,Q) in {'(X,Y)':(X,Y),'(Y,X)':(Y,X)}.items():
    PQ,QP=mul(P,Q),mul(Q,P)
    Z=add((1/h/(h**-2-h**2),PQ),(-h/(h**-2-h**2),QP))
    r1=add((1/h,mul(Q,Z)),(-h,mul(Z,Q)),(-(h**-2-h**2),P))
    r2=add((1/h,mul(Z,P)),(-h,mul(P,Z)),(-(h**-2-h**2),Q))
    Om=add((-1/h,mul(mul(P,Q),Z)),(h**-2,mul(P,P)),(h**2,mul(Q,Q)),(h**-2,mul(Z,Z)))
    assert not r1 and not r2, "relations fail"; print(name, "relations hold; Omega =", Om[0], "; only shift 0:", list(Om) == [0])
    print('  M + 1/M = [2] - Omega = -(t/q + q/t):', sp.simplify(q+1/q-Om[0]+t/q+q/t)==0)
e=lambda a,b,c,d:(a+b+c+d,a*b+a*c+a*d+b*c+b*d+c*d,a*b*c+a*b*d+a*c*d+b*c*d,a*b*c*d)
e1,e2,e3,e4=e(r,-r,h,-h); print('B,D0,D1 =',[sp.expand(x) for x in (e3+q*e1,e4+q*e2+q**2,e1*e4+q*e3)])
phi=(1+sp.sqrt(5))/2
print('sphere (t = q): M + 1/M =',sp.simplify(-(t/q+q/t)).subs(r,h),'; Bring: M + 1/M =',sp.expand(648+1050*phi))
