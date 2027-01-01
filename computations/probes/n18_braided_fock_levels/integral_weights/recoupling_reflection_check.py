import sys,random,itertools
sys.argv=['x']
exec(open(''+__import__('os').path.join(__import__('os').path.dirname(__file__),'recoupling_reflection.py')+'').read().split("q=F(2)")[0])
def revmatch(A,B,n):
    idx=range(n+1)
    for i,k in itertools.combinations(idx,2):
        for j,l in itertools.combinations(idx,2):
            if A[i][j]*A[k][l]*B[n-i][n-l]*B[n-k][n-j]!=A[i][l]*A[k][j]*B[n-i][n-j]*B[n-k][n-l]: return False
    return True
for qv in (2,3):
    q=F(qv)
    for n in ((3,5,7,8) if qv==2 else (3,4,5,6)):
        tt=F(random.randrange(2,F.p)); r1=revmatch(C(n,q,tt),C(n,q,q**(n-1)/tt),n)
        try:
            A=C(n,q,q**n); B=C(n,q,q**(-1)); nz=all(x.v for row in A+B for x in row)
            r2=revmatch(A,B,n); spec=f'at t=q^n vs q^-1: all entries nonzero {nz}, match {r2}'
        except AssertionError: spec='at t=q^n or q^-1: basis construction degenerate'
        print('q',qv,'n',n,'generic t: reflection identity',r1,'|',spec,flush=True)
