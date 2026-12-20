#!/usr/bin/env python3
"""E4 follow-up (issue #14215, preregistration Addendum 1): the surviving
sign-equivariant mod-5 label on H1 of Bring's curve, and its value on Hurwitz dart
walks of corpus braid words.

Exact integer arithmetic mod 5. No floats, no empirical input.

Conventions as in computations/probes/bring_h1_mod2_word_classes_probe.py (PR #14117):
darts = S5, product (g*h)(i) = g(h(i)), rotS = (1 2 3 4), flipA = (0 1),
faceL = A*S; every walk move starts with flipA, so a step at dart d traverses d's edge
from d<S> to dA<S>.  Walk table read from
QOU/BringsSurface/HurwitzDartWalkAndChevalleyWeilA5.lean.

  T5  s(dart g) = sgn(g) mod 5 is a cocycle (each face: 5 darts of one sign),
      reverse-dart rule s(gA) = -s(g), left S5-equivariance s(hg) = sgn(h) s(g),
      and s is nonzero on H1 (some closed walk has s != 0).
  T7  s on the Hurwitz dart walk W(beta; tau) for the PR #14117 word list: the set of
      values over all optimal walk-table choices, against writhe(beta) mod 5.
"""
import os, re, json, itertools, heapq
HERE = os.path.dirname(os.path.abspath(__file__))
LEAN = os.path.join(HERE, '..', '..', '..', 'folio', 'quantum-observable-universe', 'lean',
                    'QOU', 'BringsSurface', 'HurwitzDartWalkAndChevalleyWeilA5.lean')
src = open(LEAN).read().split('def optWalkTable')[1].split('def optWalk ')[0]
def mul(g, h): return tuple(g[h[i]] for i in range(5))
def inv(g):
    r = [0] * 5
    for i, x in enumerate(g): r[x] = i
    return tuple(r)
I = tuple(range(5))
def sw(a, b):
    p = list(I); p[a], p[b] = p[b], p[a]; return tuple(p)
def sgn(p):
    s, seen = 1, set()
    for i in range(5):
        if i in seen: continue
        j, L = i, 0
        while j not in seen: seen.add(j); j = p[j]; L += 1
        if L % 2 == 0: s = -s
    return s
rotS = mul(mul(sw(1, 2), sw(2, 3)), sw(3, 4)); flipA = sw(0, 1)
faceL = mul(flipA, rotS); r3 = mul(rotS, mul(rotS, rotS)); faceR = mul(flipA, r3)
geo = mul(flipA, mul(rotS, rotS))
MV = {'geo': geo, 'turnL': faceL, 'turnR': faceR, 'uturn': flipA}
table = [re.findall(r'\.(\w+)', e) for e in re.findall(r'\[([^\[\]]*)\]', src)]
assert len(table) == 120
def lehmer(g):
    p0, p1, p2, p3 = g[0], g[1], g[2], g[3]
    a1 = p1 - (p1 > p0); a2 = p2 - (p2 > p0) - (p2 > p1)
    a3 = p3 - (p3 > p0) - (p3 > p1) - (p3 > p2)
    return ((p0 * 4 + a1) * 3 + a2) * 2 + a3
def opt(g): return table[lehmer(g)]
D = list(itertools.permutations(range(5)))
s = {g: sgn(g) % 5 for g in D}
out = {}

# ---------- T5 ----------
out['T5_reverse_dart_rule'] = all((s[g] + s[mul(g, flipA)]) % 5 == 0 for g in D)
out['T5_left_sign_equivariant'] = all(s[mul(h, g)] == (sgn(h) * s[g]) % 5 for h in D for g in D)
face_ok = True
for x in D:
    tot, y = 0, x
    for _ in range(5): tot += sgn(y); y = mul(y, faceL)
    if tot % 5 != 0 or abs(tot) != 5: face_ok = False
out['T5_face_sum_is_pm5'] = face_ok          # cocycle mod 5, not integrally
def walk_label(w, d=I):
    t = 0
    for m in w:
        t += sgn(d); d = mul(d, MV[m])
    return t, d
# a closed walk with nonzero label: search short closed move words
found = None
for L in range(1, 9):
    for w in itertools.product(MV, repeat=L):
        t, d = walk_label(w)
        if d == I and t % 5 != 0:
            found = (list(w), t); break
    if found: break
out['T5_nonzero_on_H1_witness'] = {'moves': found[0], 'signed_count': found[1],
                                   'mod5': found[1] % 5} if found else None

# ---------- T7 ----------
cost = {'geo': 2, 'turnL': 3, 'turnR': 3, 'uturn': 6}
best = {I: 0}; pq = [(0, I)]
while pq:
    c, d = heapq.heappop(pq)
    if c > best[d]: continue
    for m, g in MV.items():
        y = mul(d, g); nc = c + cost[m]
        if nc < best.get(y, 10 ** 9): best[y] = nc; heapq.heappush(pq, (nc, y))
vals = {I: {0}}                         # labels mod 5 of all optimal walks 1 -> d
for d in sorted(D, key=lambda x: best[x]):
    if d == I: continue
    acc = set()
    for m, g in MV.items():
        p = mul(d, inv(g))
        if best[p] + cost[m] == best[d]:
            acc |= {(v + sgn(p)) % 5 for v in vals[p]}
    vals[d] = acc
for g in D:                              # the table's walk is one of the optimal ones
    t, d = walk_label(opt(g)); assert d == g and t % 5 in vals[g]
out['T7_darts_with_choice_dependent_label'] = sum(1 for g in D if len(vals[g]) > 1)
def hstep(gn, t):
    a, b, c = t
    if gn == 's0': return (mul(mul(a, b), inv(a)), a, c)
    if gn == 's0Inv': return (b, mul(mul(inv(b), a), b), c)
    if gn == 's1': return (a, mul(mul(b, c), inv(b)), b)
    if gn == 's1Inv': return (a, c, mul(mul(inv(c), b), c))
def act(w, t):
    for gn in w: t = hstep(gn, t)
    return t
tau = (flipA, rotS, inv(faceL))
assert mul(mul(tau[0], tau[1]), tau[2]) == I
def segs(w):
    h0, h1, h2 = act(w, tau); return [h0, h1, h2, inv(mul(mul(h0, h1), h2))]
def labels(w):
    poss, d = {0}, I
    for g in segs(w):
        poss = {(p + sgn(d) * v) % 5 for p in poss for v in vals[g]}
        d = mul(d, g)
    assert d == I
    return poss
def table_label(w):
    t, d = 0, I
    for g in segs(w):
        tt, d2 = walk_label(opt(g), d); t += tt; d = d2
    assert d == I
    return t % 5
def writhe(w): return sum(1 if x in ('s0', 's1') else -1 for x in w)
nuc9 = ['s0', 's1', 's0', 's1', 's0', 's1', 's0', 's0', 's1']; sc6 = ['s0', 's1Inv'] * 3
W = {'empty': [], 'wOpenA': ['s1', 's0'], 'wOpenB': ['s0', 's1'],
     'wDoubleHopf': ['s0', 's0', 's1', 's1'], 'wTrefoil4': ['s0', 's1', 's0', 's1'],
     'nuc9Pos': nuc9, 'nuc11PosA': nuc9 + ['s1', 's0'], 'nuc11PosB': nuc9 + ['s0', 's1'],
     'signedCore6': sc6, 'signedCore8A': sc6 + ['s1', 's0'], 'signedCore8B': sc6 + ['s0', 's1'],
     'photonV': ['s0', 's1Inv'], 'photonV3': ['s0', 's1Inv'] * 3,
     'electron': ['s0', 's1', 's0'], 'sigma0': ['s0'], 'sigma1': ['s1'],
     'fullTwist': ['s0', 's1'] * 3}
rows = {}
for n, w in W.items():
    L = sorted(labels(w)); wr = writhe(w) % 5
    rows[n] = {'writhe': writhe(w), 'writhe_mod5': wr, 'labels_mod5_all_choices': L,
               'label_with_lean_table': table_label(w),
               'choice_free': len(L) == 1,
               'equals_plus_writhe': L == [wr], 'equals_minus_writhe': L == [(-wr) % 5]}
out['T7_words'] = rows
cf = [r for r in rows.values() if r['choice_free']]
out['T7_choice_free_count'] = len(cf)
out['T7_all_choice_free_match_plus_writhe'] = all(r['equals_plus_writhe'] for r in cf)
out['T7_all_choice_free_match_minus_writhe'] = all(r['equals_minus_writhe'] for r in cf)
with open(os.path.join(HERE, 'bring_theta_vertex_e4_mod5_probe.out.json'), 'w') as fh:
    json.dump(out, fh, indent=1, sort_keys=True)
print(json.dumps(out, indent=1, sort_keys=True))
