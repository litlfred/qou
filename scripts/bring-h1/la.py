from fractions import Fraction as Fr
def rref(M):
    M=[[Fr(x) for x in r] for r in M]; piv=[]; r=0
    ncol=len(M[0]) if M else 0
    for c in range(ncol):
        p=next((i for i in range(r,len(M)) if M[i][c]!=0),None)
        if p is None: continue
        M[r],M[p]=M[p],M[r]; pv=M[r][c]; M[r]=[x/pv for x in M[r]]
        for i in range(len(M)):
            if i!=r and M[i][c]!=0:
                f=M[i][c]; M[i]=[a-f*b for a,b in zip(M[i],M[r])]
        piv.append(c); r+=1
        if r==len(M): break
    return M[:r],piv
def rank(M): return len(rref(M)[0]) if M else 0
def nullspace(M,n):
    if not M: return [[Fr(int(i==j)) for i in range(n)] for j in range(n)]
    R,piv=rref(M); free=[c for c in range(n) if c not in piv]; out=[]
    for f in free:
        v=[Fr(0)]*n; v[f]=Fr(1)
        for row,p in zip(R,piv): v[p]=-row[f]
        out.append(v)
    return out
def solve(M,b):
    # solve M x = b, return one solution or None
    n=len(M[0]); aug=[list(r)+[bb] for r,bb in zip(M,b)]
    R,piv=rref(aug)
    if n in piv: return None
    x=[Fr(0)]*n
    for row,p in zip(R,piv): x[p]=row[n]
    return x
