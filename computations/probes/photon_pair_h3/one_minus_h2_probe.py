import sympy as sp
q=sp.symbols('q',positive=True); g=sp.symbols('g'); h=q-1/q
s0=sp.Matrix([[q,1],[0,-1/q]]); s1=sp.Matrix([[-1/q,0],[1,q]])
reps={'2dim':(s0,s1),'1a':(sp.Matrix([[q]]),)*2,'1b':(sp.Matrix([[-1/q]]),)*2}
br3=sp.factor(q**2+1+q**-2)
for n,(a,b) in reps.items():
    v=a*b.inv(); D=((v-v.inv())**2).applyfunc(sp.simplify); n_=D.shape[0]
    print(n,'D =',sp.factor(D[0,0]),' scalar:',D==D[0,0]*sp.eye(n_))
a,b=reps['2dim']; v=a*b.inv(); D=((v-v.inv())**2).applyfunc(sp.simplify)[0,0]
print('R1: D + [3](1-h^2) =',sp.simplify(D+br3*(1-h**2)))
c=-D  # J = -D ; step of iterate is D itself; compare to -h^2
print('step c = D =',sp.factor(D),' ; D/(-h^2) =',sp.factor(sp.simplify(D/(-h**2))))
print('[3]-(h^2+3) =',sp.simplify(br3-(h**2+3)))
import numpy as np
qs=np.linspace(1.0001,1.5,5000)
f=sp.lambdify(q,D+h**2)
print('R3 min |D + h^2| on (1,1.5] =',float(min(abs(f(x)) for x in qs)))
# R4: scale vertex by g: (g v - (g v)^-1)^2 vs 1-h^2 alpha
Dg=sp.simplify(((g*v-(g*v).inv())**2)[0,0])
print('R4 Dg =',sp.factor(Dg))
