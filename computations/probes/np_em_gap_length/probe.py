from mpmath import mp, mpf, matrix, eig, log, fabs
mp.dps=50
from qou_substrate.constants import q_at  # proton-pinned q0 at full precision (reference-literal ratchet)
q=q_at(mp.dps)
# two-row irrep [2,1] of Hecke H3 (Hoefsmit), sigma eigenvalues q, -1/q
h=q-1/q
s0=matrix([[q,0],[0,-1/q]])
# s1 = conjugate rotated so that s0 s1 s0 = s1 s0 s1 ; use Hoefsmit seminormal form
d=1/(q**2+1+q**-2)  # placeholder not used
a=1/(q+1/q)
b=mp.sqrt(1-a*a)
# s1 = R diag(q,-1/q) R^-1 with R reflection angle given by cos=a
R=matrix([[a,b],[b,-a]]); s1=R*s0*R
br=s0*s1*s0-s1*s0*s1
print('braid relation residual',mp.nstr(max(abs(x) for x in br),3))
def gap(M):
    E,_=eig(M); m=sorted(fabs(e) for e in E); return log(m[-1])-log(m[0]),E
for n,M in [('bond s0',s0),('s0s1',s0*s1),('s0s1s0',s0*s1*s0)]:
    g,E=gap(M); print(n,'gap',mp.nstr(g,10),'eigs',[mp.nstr(e,6) for e in E])
print('2 ln q',mp.nstr(2*log(q),10))
