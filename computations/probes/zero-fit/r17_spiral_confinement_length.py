# R17: GS quadratic-reduction count for the H2 word in H4(q); see preregistration-R17-spiral-confinement-length.md
from itertools import permutations
from collections import defaultdict
def app(p, i):  # right-multiply permutation (tuple) by simple transposition s_i
    p = list(p); p[i], p[i+1] = p[i+1], p[i]; return tuple(p)
def length(p): return sum(1 for a in range(len(p)) for b in range(a+1, len(p)) if p[a] > p[b])
w = [0, 1, 2, 0, 1, 1, 2, 0, 1, 2]
e = (0, 1, 2, 3)
# Demazure product
d = e; L = 0
for i in w:
    nd = app(d, i)
    if length(nd) > length(d): d = nd
    else: L += 1
print('word', w, 'len', len(w), 'Dem', d, 'len(Dem)', length(d), 'L =', L)
# full expansion: T_x T_s = T_xs if up, else h T_x + T_xs ; count quadratic events weighted by terms (h symbolic)
state = {e: 1}; quad_events = 0
for i in w:
    new = defaultdict(int)
    for x, c in state.items():
        xs = app(x, i)
        if length(xs) > length(x): new[xs] += c
        else: quad_events += 1; new[x] += c; new[xs] += c  # count h and 1 branches (coefficients as term counts)
    state = dict(new)
print('quadratic reductions over all branches:', quad_events, '; normal-form support size', len(state))
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from exact_inputs import Q0, MEAS, PRIOR, fl
q0 = Q0; obs = MEAS["re_H2"]
r_a = q0**L; r_b = q0**2
for tag, r in (('(a) q0^L', r_a), ('(b) q0^2', r_b)):
    m = fl((r - obs)/obs*100)
    print('%s: r_e/a0 = %.4f obs 1.4011 miss %+.1f %% %s' % (tag, fl(r), m, 'PASS' if abs(m) < 10 else 'FAIL'))
# info: Delta with Wang k (R12/R14: Delta = 2.0370 at Wang r_e = 1.4140 a0, QOU depth) and r_e replaced by reading (a)
Delta = PRIOR["Delta_Wang"]*(r_a/PRIOR["re_Wang"])**2; wxB = MEAS["wxB_H2"]
print('info Delta (Wang k, QOU depth, r_e from (a)) = %.3f vs 1.994 miss %+.1f %%' % (fl(Delta), fl((Delta-wxB)/wxB*100)))
