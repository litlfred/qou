import os as _os
HERE = _os.path.dirname(_os.path.abspath(__file__))
OUT = _os.environ.get('PRETZEL_OUT', HERE)
import pickle, mpmath as mp, sys
mp.mp.dps=80
tag=sys.argv[1] if len(sys.argv)>1 else 'I30k5'
d=pickle.load(open(f'{OUT}/reg_{tag}.pkl','rb')); B=d['B']; tau=d['tau']; v=d['v']
X=mp.exp(v/tau); xt=X**2; sg=X+1/X; Q=mp.exp(-1j*mp.pi/tau)
def b(a,l): return B[(a,l)]
F=[0,1,2,4]
def row(spec):
    # spec: dict a -> (coef, l)
    return [spec[a][0]*b(a,spec[a][1]) if a in spec else 0 for a in range(6)]
def on(Fs,c,l): return {a:(c,l) for a in Fs}
I = [ row(on(range(6),1,1)),
      row({0:(1,0),1:(1,0),2:(sg-1,0),3:(1,1),4:(-sg-1,0),5:(-1,1)}),
      row(on(F,1,0)),
      row(on(F,1,-1)),
      row({**on(F,-1,-2),3:(1,1),5:(-1,1)}),
      row({**on(F,-1,-1),3:(-1,1),5:(-1,1)}) ]
II= [ row(on(range(6),1,1)),
      row({0:(-1/xt,0),1:(-xt,0),2:(-1,0),4:(-1,0)}),
      row({0:(-1/xt,0),1:(-xt,0),2:(-(sg-1),0),3:(-1,1),4:(sg+1,0),5:(1,1)}),
      row({0:(xt**-2,-1),1:(xt**2,-1),2:(1,-1),4:(1,-1)}),
      row({0:(-xt**-3,-2),1:(-xt**3,-2),2:(-1,-2),4:(-1,-2),3:(1,1),5:(-1,1)}),
      row({0:(-xt**-2,-1),1:(-xt**2,-1),2:(-1,-1),4:(-1,-1),3:(-1,1),5:(-1,1)}) ]
IV= [ row(on(F,1,1)),
      row({0:(1,0),1:(1,0),2:(sg-1,0),4:(-sg-1,0)}),
      row(on(range(6),1,0)),
      row(on(range(6),1,-1)),
      row({**on(F,1,0),3:(-1,-1),5:(1,-1)}),
      row({**on(F,1,1),3:(1,-1),5:(1,-1)}) ]
M=lambda R: mp.matrix(R)
nm=['-1.80','c-','c+','-0.445','0.755','1.247']
for name,(A2,A1) in {'S_I->II':(II,I),'S_IV->I':(I,IV),'S+':(II,IV)}.items():
    S=M(A2)*M(A1)**-1
    print('==',name,'tau',mp.nstr(tau,5),'sigma',mp.nstr(sg,6))
    for i in range(6):
        out=[]
        for j in range(6):
            z=S[i,j]
            if abs(z)<mp.mpf(10)**-60: out.append('0'); continue
            c=int(mp.nint(mp.log(abs(z))/mp.log(abs(Q)))) if abs(z)<1e-3 or abs(z)>1e3 else 0
            out.append('Q^%d*%s'%(c,mp.nstr(z/Q**c,6)))
        print('  ',nm[i],' | '.join(out))
