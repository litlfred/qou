import numpy as np, itertools
q=1.3
R=np.array([[q,0,0,0],[0,q-1/q,1,0],[0,1,0,0],[0,0,0,q]])
I2=np.eye(2)
def sig(i,n=4):  # strands i,i+1 (1-based)
  M=np.eye(1)
  k=1
  while k<=n:
    if k==i: M=np.kron(M,R); k+=2
    else: M=np.kron(M,I2); k+=1
  return M
S=[None]+[sig(i) for i in (1,2,3)]
for i in (1,2,3):
  assert np.allclose((S[i]-q*np.eye(16))@(S[i]+np.eye(16)/q),0)
assert np.allclose(S[1]@S[2]@S[1],S[2]@S[1]@S[2])
P=(S[1]+np.eye(16)/q)/(q+1/q) @ (S[3]+np.eye(16)/q)/(q+1/q)
B=S[2]@S[1]@S[3]@S[2]
w,v=np.linalg.eigh(P); img=v[:,w>0.5]
Bi=np.linalg.pinv(img)@B@img
ev=np.linalg.eigvals(Bi); print('B eigenvalues on P2xP2 (9 dims):',np.round(sorted(ev.real),5))
print('predicted q^-2, -1, q^4 =',q**-2,-1,q**4)
# weight spaces
def wt(k): return [i for i in range(16) if bin(i).count('1')==k]
C=S[1]@S[2]@S[3]
t0=np.trace(C[np.ix_(wt(0),wt(0))]); t1=np.trace(C[np.ix_(wt(1),wt(1))])
print('chi[4](s1s2s3)=',t0,' q^3=',q**3,' chi[3,1]=',t1-t0,' -q=',-q)
W=wt(1); print('basis',[format(i,'04b') for i in W])
for i in (1,2,3): print(i, np.round(S[i][np.ix_(W,W)],4).tolist())
