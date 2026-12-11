import os as _os
HERE = _os.path.dirname(_os.path.abspath(__file__))
OUT = _os.environ.get('PRETZEL_OUT', HERE)
import sys, time, pickle
sys.path.insert(0, HERE)
import mpmath as mp
from pert import thimble_series
from sad import saddles, dV
mp.mp.dps = 50
def pretzel_series(v, K, kdesc=0):
    out = []
    fac = [(1, mp.exp(v), 0), (1, mp.exp(-v), 0), (2, mp.mpf(-1), -mp.mpf(1)/2)]
    for y in saddles(v):
        z = mp.log(y)
        m = -dV(z, v)/(2j*mp.pi)
        r = thimble_series(2, fac, z, K, kdesc)
        r.update(y=y, z=z, m=m)
        out.append(r)
    return out
if __name__ == "__main__":
    K = int(sys.argv[1]); v = mp.mpf(sys.argv[2]) if len(sys.argv) > 2 else mp.mpf(0)
    t = time.time()
    S = pretzel_series(v, K)
    print('time', time.time()-t)
    for r in S:
        a = r['a']
        print(mp.nstr(r['y'], 8), 'msh', r['msh'], 'V0', mp.nstr(r['V0'], 10), 'a1..3', [mp.nstr(c, 6) for c in a[1:4]])
        # growth ratio estimate |a_k/(k a_{k-1})| -> 1/|A|
        print('    1/|A| est:', [mp.nstr(abs(a[k]/(k*a[k-1])), 5) for k in (K-3, K-2, K-1, K)])
    pickle.dump(S, open(f'{OUT}/pz_K{K}_v{sys.argv[2] if len(sys.argv)>2 else 0}.pkl', 'wb'))
