import os as _os
HERE = _os.path.dirname(_os.path.abspath(__file__))
OUT = _os.environ.get('PRETZEL_OUT', HERE)
import pickle, mpmath as mp, sys
mp.mp.dps = 30
s = pickle.load(open(f'{OUT}/ser_v0.05_K50_k0.pkl','rb'))
V=[x['V0'] for x in s]; Z=[x['z'] for x in s]; v=mp.mpf('0.05')
i=int(sys.argv[1]); T=mp.mpc(complex(sys.argv[2]))
res=[]
for j in range(6):
  if j==i: continue
  for a in range(-4,5):
    for b in range(-4,5):
      for c in range(-6,7):
        d=V[i]-V[j]+2j*mp.pi*(a*Z[j]+b*v)-2*mp.pi**2*c
        res.append((abs(d-T),j,a,b,c,d))
res.sort(key=lambda t:t[0])
for r in res[:6]: print(mp.nstr(r[0],4), r[1:5], mp.nstr(r[5],8))
