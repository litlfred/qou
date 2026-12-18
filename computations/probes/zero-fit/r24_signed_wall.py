# R24: signed h-weight wall; see preregistration-R24-signed-wall.md
import sys; sys.path.insert(0, __import__('os').path.dirname(__file__))
from fractions import Fraction as F
from r18_h_weight_curve import word, counts, orders, WXB
pairs = [('p1','e1'), ('e1','p2'), ('p2','e2'), ('p1','p2'), ('e1','e2'), ('p1','e2')]
sign = {('p1','e1'): 1, ('e1','p2'): 1, ('p2','e2'): 1, ('p1','e2'): 1, ('p1','p2'): -1, ('e1','e2'): -1}
for idx, name in ((0, 'L (primary)'), (2, 'all-branch')):
    W = {}
    for s, o in orders.items():
        full = counts(word(o, pairs))[idx]
        sh = {P: full - counts(word(o, [Q for Q in pairs if Q != P]))[idx] for P in pairs}
        W[s] = sum(sign[P]*sh[P] for P in pairs)
        print('%s s=%d: total %d, shares %s, signed W %d' % (name, s, full, {'%s%s' % P: sh[P] for P in pairs}, W[s]))
    wa = 0
    well = W[1] > W[0] and W[1] > W[2]
    print('  W(0,1,2) = %d,%d,%d; T0 well at s=1: %s' % (W[0], W[1], W[2], 'PASS' if well else 'FAIL'))
    if well and W[1] != wa:
        D = F(-(W[0]-2*W[1]+W[2]), 2*(W[1]-wa)); m = float((D-WXB)/WXB*100)
        print('  Delta = %s = %.4f vs 1.994 miss %+.1f %% %s' % (D, float(D), m, 'PASS' if abs(m) < 10 else 'FAIL'))
