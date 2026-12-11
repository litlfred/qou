import sympy as sp
q=sp.symbols('q')
h=q-1/q
# Hecke H_3 with (s-q)(s+1/q)=0; 2-dim irrep (2,1) via Burau-type reduced rep
s1=sp.Matrix([[q,0],[1,-1/q]])
s2=sp.Matrix([[-1/q,1],[0,q]])
# check relations
I=sp.eye(2)
assert sp.simplify((s1-q*I)*(s1+I/q))==sp.zeros(2)
assert sp.simplify((s2-q*I)*(s2+I/q))==sp.zeros(2)
assert sp.simplify(s1*s2*s1-s2*s1*s2)==sp.zeros(2)
reps={'(3)':(sp.Matrix([[q]]),sp.Matrix([[q]])),'(1,1,1)':(sp.Matrix([[-1/q]]),sp.Matrix([[-1/q]])),'(2,1)':(s1,s2)}
words={'electron s1s2s1':[1,2,1],'stab meson s1^2 s2':[1,1,2],'Hopf-mirror s1^-2 s2^-1':[-1,-1,-2],'trefoil s1^3 s2':[1,1,1,2],'4_1 (s1 s2^-1)^2':[1,-2,1,-2]}
for wn,w in words.items():
  row=[]
  for lam,(a,b) in reps.items():
    M=sp.eye(a.shape[0])
    for x in w:
      g=a if abs(x)==1 else b
      M=M*(g if x>0 else g.inv())
    row.append((lam,sp.factor(sp.simplify(M.trace())),sp.factor(sp.simplify(M.det()))))
  print(wn,row)
