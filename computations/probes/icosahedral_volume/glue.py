import sympy as sp, re, itertools
exec(open('cone.py').read().split("for name,nv")[0])
def R_glued(S, perm):
  # S: 4x4 reduced on (c, f0,f1,f2). ball2 vertices f_i identified with ball1 f_perm[i]
  M=sp.zeros(5)  # 0=c1, 1..3 face, 4=c2
  for i in range(4):
    for j in range(4):
      M[i,j]+=S[i,j]
  idx=[4]+[1+p for p in perm]
  for i in range(4):
    for j in range(4):
      M[idx[i],idx[j]]+=S[i,j]
  keep=[0,1,2,3]  # ground c2
  b=sp.Matrix([1,0,0,0])
  x=M.extract(keep,keep).LUsolve(b); return sp.nsimplify(x[0])
for name,nv in [('icoFaces',12),('triangles',24)]:
  F=lst(name); f=F[0]; S=kron_to(F,nv,[nv]+list(f))
  for perm in itertools.permutations(range(3)):
    print(name, perm, R_glued(S,perm), float(R_glued(S,perm)))
