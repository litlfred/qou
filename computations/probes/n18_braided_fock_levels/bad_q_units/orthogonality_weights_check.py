"""Exact check: R (the 4phi3 entries) is symmetric, the weights w solving R W R = diagonal are positive, and h_y w_y is constant, so C = R W satisfies C^2 = c I. Depths 3..7, q = 11/10, 3/2, 3."""
import flint, sys, sympy as sp
sys.argv=['x','5','10']
exec(open('sign_scan_exact.py').read().split('N = int')[0])
F=flint.fmpq
for n in (3,4,5,6,7):
 for q in (F(11,10),F(3,2),F(3)):
  N1=n+1
  R=[[entry(n,y,x,q) for x in range(N1)] for y in range(N1)]
  rows=[[R[y][x]*R[z][x] for x in range(N1)] for y in range(N1) for z in range(y+1,N1)]
  M=sp.Matrix([[sp.Rational(int(c.p),int(c.q)) for c in r] for r in rows])
  ns=M.nullspace()
  if len(ns)!=1: print(n,q,'nullspace dim',len(ns)); continue
  w=ns[0]/ns[0][0]
  h=[sum(sp.Rational(int(R[y][x].p),int(R[y][x].q))**2*w[x] for x in range(N1)) for y in range(N1)]
  print(n,float(q.p)/float(q.q),'w signs',''.join('+' if v>0 else '-' for v in w),' h*w const?',len(set(sp.nsimplify(h[i]*w[i]) for i in range(N1)))==1, ' h signs',''.join('+' if v>0 else '-' for v in h))
