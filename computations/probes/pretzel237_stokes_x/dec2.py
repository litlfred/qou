import os as _os
HERE = _os.path.dirname(_os.path.abspath(__file__))
OUT = _os.environ.get('PRETZEL_OUT', HERE)
import sys, pickle, mpmath as mp
mp.mp.dps=60
d=pickle.load(open(sys.argv[1],'rb')); C=pickle.load(open(sys.argv[1].replace('.pkl','_C.pkl'),'rb'))['C']
B=d['B']; s=int(sys.argv[2])
for a in range(6):
    print('a',a,'C',mp.nstr(C[s][a],6))
    for l in range(-4,5):
        if abs(B[(a,l)])>1e-60: print('    l',l,'|B|',mp.nstr(abs(B[(a,l)]),3),' C/B',mp.nstr(C[s][a]/B[(a,l)],8))
