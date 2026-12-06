from mpmath import mp,mpf,log
import random
mp.dps=30
def vals(q):
    o=(q-1/q)/(q+1/q); t=q+1/q; q2=lambda n:(q**n-q**-n)/(q-1/q)
    return o,{'1':mpf(1),'[3]/[2]^2':q2(3)/q2(2)**2,'1/[2]^2':1/q2(2)**2,'[2]^2/[3]':q2(2)**2/q2(3),
     'q^-2':q**-2,'q^2':q**2,'1-o^2':1-o*o,'1/(1+o^2)':1/(1+o*o),'1+o^2':1+o*o,'2/[2]^2':2/q2(2)**2,
     '[3]/[2]^3':q2(3)/q2(2)**3,'1/[3]':1/q2(3),'o':o,'2o':2*o,'1-o':1-o,'(1-o)^2':(1-o)**2,'1/2':mpf(1)/2,'1/3':mpf(1)/3,'2/5':mpf(2)/5}
q=mpf('1.10997858275138'); need=mpf('0.824946708')
o,V=vals(q)
w=(1/need-1-2*o)/o**2
w2=(need-1+2*o)/o**2
print('w (1/F=1+2o+w o^2)=',mp.nstr(w,8),'  w2 (F=1-2o+w2 o^2)=',mp.nstr(w2,8))
for name,wt in (('w',w),('w2',w2)):
    print('--',name)
    for k,v in V.items():
        d=abs(v/wt-1)*100
        if d<10: print('  ',k,mp.nstr(v,6),'dev %',mp.nstr(d,3))
# decoy: same candidate list at wrong q, and random small rationals
random.seed(1)
hits=0;N=2000
for _ in range(N):
    a,b=random.randint(1,9),random.randint(1,9)
    if abs(mpf(a)/b/w-1)<0.01: hits+=1
print('decoy rational a/b (1..9) within 1 % of w:',hits,'/',N)
q3=mpf('1.3'); o3,V3=vals(q3)
w3=(1/need-1-2*o3)/o3**2
print('decoy q=1.3 w=',mp.nstr(w3,6),[k for k,v in V3.items() if abs(v/w3-1)<0.01])
