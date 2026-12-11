import os as _os
HERE = _os.path.dirname(_os.path.abspath(__file__))
OUT = _os.environ.get('PRETZEL_OUT', HERE)
import sys, pickle
import mpmath as mp
import os; mp.mp.dps = int(os.environ.get("DPS", "50"))
d = pickle.load(open(sys.argv[1], 'rb'))
kwin = [int(t) for t in sys.argv[2].split(',')] if len(sys.argv) > 2 else list(range(-3, 4))
g, A, B = d['g'], d['A'], d['B']
b, u = d['b'], d['u']; xt = mp.exp(2*mp.pi*u/b); Xt = mp.exp(mp.pi*u/b)
qt = mp.exp(-2j*mp.pi/d['tau'])
print('tau', mp.nstr(d['tau'], 5), 'arg', mp.nstr(mp.degrees(mp.arg(d['tau'])), 4), 'xt', mp.nstr(xt, 8), 'Xt', mp.nstr(Xt, 8), '|qt|', mp.nstr(abs(qt), 3))
C = {}
for s in range(6):
    M = mp.matrix([[g[a]*A[(a, k)] for a in range(6)] for k in kwin]); y = mp.matrix([d['phi'][(s, k)] for k in kwin])
    w = [1/max(d['stab'][(s, k)], mp.mpf(10)**-14) for k in kwin]
    Mw = mp.matrix([[w[i]*M[i, j] for j in range(6)] for i in range(len(kwin))]); yw = mp.matrix([w[i]*y[i] for i in range(len(kwin))])
    c = mp.lu_solve(Mw.H*Mw, Mw.H*yw) if len(kwin) > 6 else mp.lu_solve(M, y)
    C[s] = [c[a] for a in range(6)]
    print('sigma', s, 'y', mp.nstr(d['y'][s], 5), 'stab', [mp.nstr(d['stab'][(s, k)], 1) for k in kwin])
    for a in range(6):
        rem = c[a]; terms = []
        for l in sorted(range(-4, 5), key=lambda l: -abs(B[(a, l)])):
            if abs(B[(a, l)]) < 1e-40: continue
            rr = rem/B[(a, l)]
            if 0.05 < abs(rr) < 60:
                terms.append((l, mp.nstr(rr, 6)))
                rem -= rr*B[(a, l)]
        print('   a', a, 'C', mp.nstr(c[a], 4), terms)
pickle.dump({'C': C, 'xt': xt, 'Xt': Xt, 'qt': qt}, open(sys.argv[1].replace('.pkl', '_C.pkl'), 'wb'))
