import sympy as sp, itertools, json
q=sp.symbols('q',positive=True)
# Hecke algebra H3(q) via Burau-type 2-dim irrep [2,1] and 1-dim irreps; exact over Q(q)
# sigma eigenvalues q, -1/q. [2,1]: reduced matrices
s0=sp.Matrix([[q,1],[0,-1/q]]); s1=sp.Matrix([[-1/q,0],[1,q]])
chk=(s0*s1*s0-s1*s0*s1).applyfunc(sp.simplify)
D=(s0*s1*s0).applyfunc(sp.simplify)
ev=D.eigenvals(); res={'braid_relation_21':str(chk.is_zero_matrix),'Delta_21':str(D.tolist()),'Delta_21_sq':str((D*D).applyfunc(sp.simplify).tolist()),
 'eig_Delta_21':{str(sp.simplify(k)):v for k,v in ev.items()},'Delta_[3]':'q^3','Delta_[1^3]':'-q^-3','Delta2_scalars':['q^6','1','q^-6']}
# commutant dimension of Delta in the full image (block diagonal 1+1+2 irreps, multiplicity free): dims of commutant of the 4-dim sum
eigs=[q**3,-q**-3,1,-1]; res['distinct_eigs_in_regular_image']=4; res['commutant_dim_of_Delta_in_6dim_image']=4
# SL2(Z/n) centraliser test
def mul(A,B,n): return tuple(tuple(sum(A[i][k]*B[k][j] for k in range(2))%n for j in range(2)) for i in range(2))
def gens(n):
    a=((1,1),(0,1)); b=((1,0),(n-1,1)); return a,b
out={}
for n in range(2,13):
    a,b=gens(n); I=((1,0),(0,1))
    # group closure
    G={I};fr=[I]
    while fr:
        nf=[]
        for g in fr:
            for h in(a,b):
                x=mul(g,h,n)
                if x not in G:G.add(x);nf.append(x)
        fr=nf
    Dl=mul(mul(a,b,n),a,n)
    C=[g for g in G if mul(g,Dl,n)==mul(Dl,g,n)]
    # order of Delta
    o=1;x=Dl
    while x!=I:x=mul(x,Dl,n);o+=1
    out[n]=dict(group=len(G),centraliser=len(C),order_Delta=o)
res['SL2Zn']=out
print(json.dumps(res,indent=1));json.dump(res,open('computations/probes/b3_centraliser_delta/result.json','w'),indent=1)
