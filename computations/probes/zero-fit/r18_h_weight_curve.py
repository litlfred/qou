# R18: h-weight bond curve; see preregistration-R18-h-weight-curve.md
from collections import defaultdict
from fractions import Fraction as F
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from exact_inputs import MEAS
WXB = F(str(MEAS['wxB_H2'])); WXB_ALT = F(str(MEAS['wxB_alt']))
def app(p, i): p = list(p); p[i], p[i+1] = p[i+1], p[i]; return tuple(p)
def length(p): return sum(1 for a in range(len(p)) for b in range(a+1, len(p)) if p[a] > p[b])
def cross(i, j): return list(range(i, j))  # strands at positions i<j
def word(order, pairs):
    pos = {n: k for k, n in enumerate(order)}; w = []
    for a, b in pairs:
        i, j = sorted((pos[a], pos[b])); w += cross(i, j)
    return w
def counts(w, n=4):
    e = tuple(range(n)); d = e; L = 0
    for i in w:
        nd = app(d, i)
        if length(nd) > length(d): d = nd
        else: L += 1
    # full expansion with h-degree tracking: state maps perm -> {hdeg: coeff}
    st = {e: {0: 1}}; tot = 0
    for i in w:
        new = defaultdict(lambda: defaultdict(int))
        for x, poly in st.items():
            xs = app(x, i)
            for dg, c in poly.items():
                if length(xs) > length(x): new[xs][dg] += c
                else: tot += c; new[x][dg+1] += c; new[xs][dg] += c
        st = {k: dict(v) for k, v in new.items()}
    top = max(dg for poly in st.values() for dg in poly)
    return L, top, tot
pairs = [('p1','e1'), ('e1','p2'), ('p2','e2'), ('p1','p2'), ('e1','e2'), ('p1','e2')]
orders = {0: ['p1','p2','e1','e2'], 1: ['p1','e1','p2','e2'], 2: ['p1','e1','e2','p2']}
W = {}
for s, o in orders.items():
    w = word(o, pairs); W[s] = counts(w); print('s=%d order %s word %s len %d -> W1 L=%d, W2 hdeg=%d, W3 total=%d' % (s, o, w, len(w), *W[s]))
atoms = {}
for s, o in orders.items():
    w = word(o, [('p1','e1'), ('p2','e2')]); atoms[s] = counts(w); print('  atoms in order s=%d: word %s -> %s' % (s, w, atoms[s]))
for idx, name in enumerate(('W1 (primary)', 'W2', 'W3')):
    w0, w1, w2 = W[0][idx], W[1][idx], W[2][idx]; wa = atoms[1][idx]
    well = (w1 > w0) and (w1 > w2)  # E = -c W: minimum where W is largest
    print('%s: W(0,1,2) = %d,%d,%d, atoms %d; T0 well at s=1: %s' % (name, w0, w1, w2, wa, 'PASS' if well else 'FAIL'))
    if w1 - wa != 0:
        Delta = F(-(w0 - 2*w1 + w2), 2*(w1 - wa))
        m = float((Delta - WXB)/WXB*100)
        tag = ('PASS' if abs(m) < 10 else 'FAIL') if well else 'not read (T0 failed)'
        print('   Delta = %s = %.4f vs 1.994 miss %+.1f %% %s; info vs 2.078: %+.1f %%' % (Delta, float(Delta), m, tag, float((Delta-WXB_ALT)/WXB_ALT*100)))
