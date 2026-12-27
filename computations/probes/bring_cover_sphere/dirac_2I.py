"""How the binary icosahedral group acts on Dirac eigenspaces of S^3 = {x in R^5: sum x=0, sum x^2=1}.
A5 permutes coordinates; R^4 = rho (x) rho' for the two 2-dim representations of 2I (sqrt5 <-> -sqrt5).
Eigenvalue +(3/2+k): V_{k+2} rho (x) V_{k+1} rho' ; eigenvalue -(3/2+k): V_{k+1} rho (x) V_{k+2} rho'.
Exact in Q(sqrt5)."""
import sympy as sp
s=sp.sqrt(5); f=(1+s)/2; g=(1-s)/2
# classes: size, trace on rho, trace on rho'
C=[(1,2,2),(1,-2,-2),(30,0,0),(20,1,1),(20,-1,-1),(12,f,g),(12,-f,-g),(12,-g,-f),(12,g,f)]
assert sum(c[0] for c in C)==120
def V(n,t):          # character of the n-dimensional representation at trace t
    a,b=sp.Integer(0),sp.Integer(1)
    for _ in range(n-1): a,b=b,sp.expand(t*b-a)
    return b
ip=lambda F:sp.simplify(sum(c[0]*sp.expand(F(c)) for c in C)/120)
print('norms',ip(lambda c:c[1]**2),ip(lambda c:c[2]**2),ip(lambda c:c[1]*c[2]))
print('character of rho(x)rho-prime on A5 classes 1,2,3,5,5:',[sp.expand(C[i][1]*C[i][2]) for i in (0,2,3,5,7)],'(standard: 4,0,1,-1,-1)')
for k in range(0,13):
    p=lambda c:V(k+2,c[1])*V(k+1,c[2]); m=lambda c:V(k+1,c[1])*V(k+2,c[2])
    print(k,'invariants +/-:',ip(p),ip(m),' copies of rho,rho-prime in +:',ip(lambda c:p(c)*c[1]),ip(lambda c:p(c)*c[2]),' in -:',ip(lambda c:m(c)*c[1]),ip(lambda c:m(c)*c[2]))
