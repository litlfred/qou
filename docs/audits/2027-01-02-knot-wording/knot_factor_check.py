"""Exact values of the "knot factor" sum_l y_l chi_l(b) chi_l(b*)/d_l on three strands.

b* inverts each letter and keeps the order. Rational arithmetic only.
"""
from fractions import Fraction as F
def run(q,z):
    i=-1/q; h=q+i
    a=((i,F(1)),(F(0),q)); b=((q,F(0)),(F(1),i))
    mul=lambda A,B:tuple(tuple(sum(A[r][k]*B[k][c] for k in(0,1)) for c in(0,1)) for r in(0,1))
    I=((F(1),F(0)),(F(0),F(1))); sub=lambda A:tuple(tuple(A[r][c]-h*I[r][c] for c in(0,1)) for r in(0,1))
    assert mul(mul(a,b),a)==mul(mul(b,a),b) and mul(a,sub(a))==I and mul(b,sub(b))==I
    def ch(w):
        M=I; e=F(1); s=F(1)
        for g in w:
            X=a if abs(g)==1 else b; M=mul(M,X if g>0 else sub(X)); e*= q if g>0 else 1/q; s*= i if g>0 else 1/i
        return [e,s,M[0][0]+M[1][1]]
    # solve 3x3 for y
    rows=[ch(w)+[t] for w,t in (([],F(1)),([1],z),([1,2],z*z))]
    for c in range(3):
        p=next(r for r in range(c,3) if rows[r][c]!=0); rows[c],rows[p]=rows[p],rows[c]
        rows[c]=[x/rows[c][c] for x in rows[c]]
        for r in range(3):
            if r!=c: rows[r]=[x-rows[r][c]*y for x,y in zip(rows[r],rows[c])]
    y=[r[3] for r in rows]; d=[1,1,2]
    A=lambda w:sum(y[k]*ch(w)[k]*ch([-g for g in w])[k]/d[k] for k in range(3))
    for n,w in (('empty word (3-component unlink)',[]),('unknot s1 s2',[1,2]),('unknot s1 s2^-1',[1,-2]),('trefoil s1^3 s2',[1,1,1,2]),('trefoil s1^3 s2^-1',[1,1,1,-2]),('fig8',[1,-2,1,-2])): print(n,A(w))
for q in (F(2),F(3,2)): print('q =',q); run(q,q**3/(q*q+1))
