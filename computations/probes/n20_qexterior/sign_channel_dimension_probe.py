import numpy as np, itertools
def jimbo(q,L):
    # sigma on V⊗V, basis e_i⊗e_j index i*L+j ; same as HeckeSignChannelIsFermi.braid on coefficients
    h=q-1/q; S=np.zeros((L*L,L*L))
    for i in range(L):
        for j in range(L):
            c=i*L+j
            if i==j: S[c,c]=q
            elif i<j: S[j*L+i,c]=1
            else: S[i*L+j,c]=h; S[j*L+i,c]=1
    return S
def sigma_i(S,L,n,i):
    I=np.eye(L)
    ops=[I]*(n)
    M=np.eye(1)
    # build kron: identity on first i, S on (i,i+1), identity after
    left=np.eye(L**i); right=np.eye(L**(n-i-2))
    return np.kron(np.kron(left,S),right)
for q in (1.3,2.0):
  for L,n in ((4,3),(5,3),(5,4),(6,3)):
    S=jimbo(q,L)
    A=np.vstack([sigma_i(S,L,n,i)+np.eye(L**n)/q for i in range(n-1)])
    sv=np.linalg.svd(A,compute_uv=False)
    nul=int((sv<1e-9).sum())
    from math import comb
    print(q,L,n,'dim sign channel',nul,'C(L,n)',comb(L,n))
