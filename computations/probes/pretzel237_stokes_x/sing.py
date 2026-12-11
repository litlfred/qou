import os as _os
HERE = _os.path.dirname(_os.path.abspath(__file__))
OUT = _os.environ.get('PRETZEL_OUT', HERE)
import pickle, mpmath as mp
mp.mp.dps = 60
s = pickle.load(open(f'{OUT}/ser_v0.05_K50_k0.pkl','rb'))
V=[x['V0'] for x in s]; Z=[x['z'] for x in s]; v=mp.mpf('0.05')
names=[mp.nstr(x['y'],4) for x in s]
def poles(a,L):
    B=[a[k]/mp.factorial(k) for k in range(2*L+1)]
    p,q=mp.pade(B,L,L); return mp.polyroots(q[::-1],maxsteps=400,extraprec=400)
for i in range(6):
    a=s[i]['a']
    P1=poles(a,25); P2=poles(a,24)
    stable=[r for r in P1 if min(abs(r-t) for t in P2)<1e-3*max(1,abs(r))]
    stable.sort(key=abs)
    print('== saddle',i,names[i],'V0',mp.nstr(V[i],8))
    for r in stable[:8]:
        best=min(((abs(V[i]-V[j]+2j*mp.pi*(aa*Z[j]+b*v)-2*mp.pi**2*c-r),j,aa,b,c) for j in range(6) if j!=i for aa in range(-3,4) for b in range(-3,4) for c in range(-4,5)), key=lambda t:t[0])
        print('  pole',mp.nstr(r,8),'|.|',mp.nstr(abs(r),4),' match j=%d(%s) a=%d b=%d c=%d'%(best[1],names[best[1]],*best[2:]),'err',mp.nstr(best[0],3))
