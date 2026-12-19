"""E1/E2 probe, exact over QQ at q=3/2 (generic point; q is a symbol-free rational).
Q1: U_q(gl_N) Jimbo R-matrix on C^N (x) C^N is Hecke with eigenvalues q,-1/q and braids (N=2,3).
Q2: commutant dim of H_3 on V^{(x)3}: N=2 -> 1+4+... (=sum dim^2), N=3 -> 165, N=4 -> check.
Q3 (E2 reduction): on Wf (x) Wc with Rf (x) 1_c, the commutant of the Hecke action contains
    End(Wc) (colour is a spectator) and the flavour/colour split exists iff a rank-3 Wf exists.
Scope: this tests only the standard Jimbo object; it does NOT derive dim V=3 (E1 stays open)."""
from sympy import Rational, Matrix, eye, zeros, kronecker_product as kp
from sympy.polys.matrices import DomainMatrix
from sympy import QQ
q=Rational(3,2)
def Rcheck(N):
    # Check matrix: R = sum_i q E_ii(x)E_ii + sum_{i!=j} E_ii(x)E_jj + (q-1/q) sum_{i<j} E_ij (x) E_ji ... permuted to Rhat
    idx=lambda i,j:i*N+j
    Rh=zeros(N*N,N*N)
    for i in range(N):
        Rh[idx(i,i),idx(i,i)]=q
        for j in range(N):
            if i!=j:
                Rh[idx(j,i),idx(i,j)]=1   # swap part
    for i in range(N):
        for j in range(N):
            if i<j:
                Rh[idx(j,i),idx(j,i)]=q-1/q  # Rhat = P R: lower-triangular correction
    return Rh
for N in (2,3):
    Rh=Rcheck(N); I=eye(N)
    R1=kp(Rh,I); R2=kp(I,Rh)
    hecke_quadratic=(Rh-q*eye(N*N))*(Rh+eye(N*N)/q)
    braid=R1*R2*R1-R2*R1*R2
    print(f"N={N} Hecke quadratic zero:",hecke_quadratic==zeros(N*N,N*N)," braid zero:",braid==zeros(N**3,N**3))
def commutant_dim(N):
    Rh=Rcheck(N);I=eye(N);gens=[kp(Rh,I),kp(I,Rh)]
    n=N**3
    # unknown X (n x n): X g - g X = 0 -> linear system over QQ
    rows=[]
    import itertools
    eqs=[]
    for g in gens:
        # vec(Xg-gX) = (g^T (x) I - I (x) g) vec(X)
        eqs.append(kp(g.T,eye(n))-kp(eye(n),g))
    M=Matrix.vstack(*eqs)
    dm=DomainMatrix.from_Matrix(M).convert_to(QQ)
    return n*n-dm.rank()
for N in (2,3):
    print(f"commutant dim of H_3 on V^3, N={N}:",commutant_dim(N))
