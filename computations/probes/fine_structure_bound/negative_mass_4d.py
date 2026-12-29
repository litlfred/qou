"""N6: a constant field with negative Wilson determinant in an open four-dimensional box."""
import numpy as np, itertools
sx=np.array([[0,1],[1,0]],complex); sy=np.array([[0,-1j],[1j,0]]); sz=np.diag([1.+0j,-1]); I2=np.eye(2)
G=[np.kron(sx,p) for p in (sx,sy,sz)]+[np.kron(sy,I2)]; I=np.eye(4)
def M0(L,B):
    S=list(itertools.product(range(L),repeat=4)); ix={s:4*k for k,s in enumerate(S)}; M=np.zeros((4*L**4,)*2,complex)
    for s in S:
        for mu in range(4):
            r=list(s); r[mu]+=1
            if r[mu]==L: continue
            u=np.exp(1j*B*(s[0] if mu==1 else s[2] if mu==3 else 0)); i,j=ix[s],ix[tuple(r)]
            M[i:i+4,j:j+4]-=u*(I-G[mu])/2; M[j:j+4,i:i+4]-=np.conj(u)*(I+G[mu])/2
    return M
if __name__=="__main__":
    for L,Bs in ((3,np.linspace(.2,3,15)),(4,np.linspace(.2,3,15)),(5,(.6,1.,1.4))):
        for B in Bs:
            M=M0(L,B); n=len(M); o=[]
            for m in ((-.95,-.6,-.3) if L<5 else (-.95,-.6)):
                sg,_=np.linalg.slogdet(M+(m+4)*np.eye(n)); assert abs(sg.imag)<1e-6; o.append(f"m {m}: {'+' if sg.real>0 else '-'}")
            print("side",L,"B %.2f"%B,*o,flush=True)
