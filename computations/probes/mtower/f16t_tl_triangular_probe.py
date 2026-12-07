"""F16t: the all-n triangularity of TL_n -> End(V^{(x)n}) (F20 conventions: cup X = [[0,-q],[1,0]],
cap E = [[0,1],[-1/q,0]]). Pre-registration: f16t_tl_alln_preregistration.md.

For a TL diagram d (cups on top, caps on bottom, ordered through lines) its operator entry is
rho(d)[x,y] = prod_{cups (i,j)} X[x_i,x_j] * prod_{caps (i,j)} E[y_i,y_j] * prod_{through (i,j)} [x_i = y_j].
Pick (x_d, y_d): 0 at the left end of each cup (cap), 1 elsewhere. Claim: rho(d')[x_d,y_d] != 0 with
d' != d implies key(d') < key(d), key = (#cups, sum of cup left ends + sum of cap left ends),
and rho(d)[x_d,y_d] = (-q)^#cups != 0. Checked exactly (sympy) for n = 1..7.
Run: python3 f16t_tl_triangular_probe.py
"""
import sympy as sp
q=sp.symbols('q')
X={(0,1):-q,(1,0):1}; E={(0,1):1,(1,0):-1/q}
def matchings(m):
    # planar perfect matchings of 0..m-1 (m even), as list of pairs
    if m==0: yield []; return
    for j in range(1,m,2):
        for L in matchings(j-1):
            for R in matchings(m-j-1):
                yield [(0,j)]+[(a+1,b+1) for a,b in L]+[(a+j+1,b+j+1) for a,b in R]
def diagrams(n):
    # TL diagrams on n top + n bottom points = planar matchings of 2n points on a circle
    # points 0..n-1 top (left->right), n..2n-1 bottom (right->left)
    out=[]
    for M in matchings(2*n):
        cups=[];caps=[];thr=[]
        for a,b in M:
            if b<n: cups.append((a,b))
            elif a>=n: caps.append((2*n-1-b,2*n-1-a))
            else: thr.append((a,2*n-1-b))
        out.append((tuple(sorted(cups)),tuple(sorted(caps)),tuple(sorted(thr))))
    return out
def rho_entry(d,x,y):
    cups,caps,thr=d; v=sp.Integer(1)
    for i,j in cups: v*=X.get((x[i],x[j]),0)
    for i,j in caps: v*=E.get((y[i],y[j]),0)
    for i,j in thr:
        if x[i]!=y[j]: return 0
    return v
def pick(d,n):
    cups,caps,thr=d
    x=[1]*n;y=[1]*n
    for i,j in cups: x[i],x[j]=0,1
    for i,j in caps: y[i],y[j]=0,1
    return tuple(x),tuple(y)


def key(d):
    cups, caps, _ = d
    return (len(cups), sum(i for i, _ in cups) + sum(i for i, _ in caps))


if __name__ == "__main__":
    for n in range(1, 8):
        D = diagrams(n)
        P = [pick(d, n) for d in D]
        diag = all(rho_entry(d, *P[b]) != 0 for b, d in enumerate(D))
        bad = sum(1 for b, d in enumerate(D) for a, dp in enumerate(D)
                  if a != b and rho_entry(dp, *P[b]) != 0 and not key(dp) < key(d))
        print(f"n={n}: {len(D)} diagrams; diagonal nonzero={diag}; key violations={bad}")
