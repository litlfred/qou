"""Enumerate reduced words in x,y of the exact lift-+ holonomy of 4_1 over Z[omega]
(x=[[1,1],[0,1]], y=[[1,0],[-omega,1]], as in attackA/torsion41.py with u=-w) and record
exact traces a+b*omega with the parity of the exponent sum (chi = (-1)^{#x+#y})."""
import sys, json
Lmax = int(sys.argv[1])
def mul(A, B):  # entries (a,b) = a+b w, w^2=-1-w
    def m(p, q): return (p[0]*q[0]-p[1]*q[1], p[0]*q[1]+p[1]*q[0]-p[1]*q[1])
    def ad(p, q): return (p[0]+q[0], p[1]+q[1])
    return [[ad(m(A[i][0], B[0][j]), m(A[i][1], B[1][j])) for j in range(2)] for i in range(2)]
o, z, mw = (1,0), (0,0), (0,-1)
X = [[o,o],[z,o]]; Xi = [[o,(-1,0)],[z,o]]
Y = [[o,z],[mw,o]]; Yi = [[o,z],[(0,1),o]]
gens = {'x':X,'X':Xi,'y':Y,'Y':Yi}; inv = {'x':'X','X':'x','y':'Y','Y':'y'}
found = {}
frontier = [('', [[o,z],[z,o]])]
for ln in range(1, Lmax+1):
    new = []
    for w, M in frontier:
        for g in 'xXyY':
            if w and inv[g] == w[-1]: continue
            W = w+g; N = mul(M, gens[g]); new.append((W, N))
            if inv[W[0]] == W[-1]: continue  # keep cyclically reduced only for traces
            t = (N[0][0][0]+N[1][1][0], N[0][0][1]+N[1][1][1])
            par = (W.count('x')+W.count('X')+W.count('y')+W.count('Y')) % 2
            found.setdefault(f"{t[0]},{t[1]}", {}).setdefault(str(par), W)
    frontier = new
json.dump(found, open(sys.argv[2], 'w'))
print(len(found), "distinct (trace) values")
