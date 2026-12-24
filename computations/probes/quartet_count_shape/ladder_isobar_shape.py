import sys
sys.path[:0]=["/home/claude/qou/computations","/home/claude/qou/tools/qou-substrate/python"]
import tetrahedral_3d_simplicial_binding as T
pts=T.build_fcc_shell_ordering(430,layers=True)
def layer(p): return (abs(2*p[0]-1)+abs(2*p[1]-1)+abs(2*p[2]-1)-3)//2
cos={(0,0,0):"p0",(1,1,0):"p1",(1,0,1):"n1",(0,1,1):"n0"}
lev={k:[] for k in cos.values()}
for p in pts: lev[cos[(p[0]%2,p[1]%2,p[2]%2)]].append(layer(p))
for k in lev: lev[k].sort()
cum={k:[0] for k in lev}
for k,L in lev.items():
  for x in L: cum[k].append(cum[k][-1]+x)
def E(Z,N): return cum["p0"][(Z+1)//2]+cum["p1"][Z//2]+cum["n0"][(N+1)//2]+cum["n1"][N//2]
def bal(A):
  b={k:A//4 for k in ("p0","n0","p1","n1")}
  for k in ("p0","n0","p1","n1")[:A%4]: b[k]+=1
  return sum(cum[k][n] for k,n in b.items())
for A in (16,40,80,140,208,224):
  row=[]
  for D in range(0,min(A,61),4):
    Z=(A-D)//2; N=A-Z
    row.append((D,E(Z,N)-bal(A)))
  print(A,row)
