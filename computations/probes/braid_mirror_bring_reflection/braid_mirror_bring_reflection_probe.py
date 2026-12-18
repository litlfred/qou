"""Does the braid mirror act on the Hurwitz dart walk as Bring's reflection?

Preregistered in docs/audits/2026-12-13-braid-mirror-vs-bring-reflection.md (section 0,
committed b987006c1 before this script ran). Exact: permutations as tuples, chains and
homology classes as F_2 bitmasks. No floats.

The class of a triple is the SET of H_1(X; F_2) classes over all optimal walks
(costs geo 2, turnL 3, turnR 3, uturn 6, the costs behind optWalkTable). It depends
only on the triple, so every word test is a test on pairs of triples, and a
breadth-first search over pairs covers every word of every length.
"""
import heapq
import itertools
import json
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
LEAN = os.path.join(HERE, '..', '..', '..', 'folio', 'quantum-observable-universe', 'lean',
                    'QOU', 'BringsSurface', 'HurwitzDartWalkAndChevalleyWeilA5.lean')


# ---------- permutations (Lean Perm convention: (g*h)(i) = g(h(i))) ----------
def mul(g, h):
    return tuple(g[h[i]] for i in range(5))


def inv(g):
    r = [0] * 5
    for i, x in enumerate(g):
        r[x] = i
    return tuple(r)


I = tuple(range(5))


def sw(a, b):
    p = list(I)
    p[a], p[b] = b, a
    return tuple(p)


def order(g):
    n, y = 1, g
    while y != I:
        y, n = mul(y, g), n + 1
    return n


rotS = mul(mul(sw(1, 2), sw(2, 3)), sw(3, 4))
flipA = sw(0, 1)
faceL = mul(flipA, rotS)
geo = mul(flipA, mul(rotS, rotS))
faceR = mul(flipA, mul(rotS, mul(rotS, rotS)))
MV = {'geo': geo, 'turnL': faceL, 'turnR': faceR, 'uturn': flipA}
COST = {'geo': 2, 'turnL': 3, 'turnR': 3, 'uturn': 6}
D = list(itertools.permutations(range(5)))

# ---------- the walk table from the Lean file (consistency check only) ----------
src = open(LEAN).read().split('def optWalkTable')[1].split('def optWalk ')[0]
table = [re.findall(r'\.(\w+)', e) for e in re.findall(r'\[([^\[\]]*)\]', src)]
assert len(table) == 120


def lehmer(g):
    p0, p1, p2, p3 = g[0], g[1], g[2], g[3]
    a1 = p1 - (p1 > p0)
    a2 = p2 - (p2 > p0) - (p2 > p1)
    a3 = p3 - (p3 > p0) - (p3 > p1) - (p3 > p2)
    return ((p0 * 4 + a1) * 3 + a2) * 2 + a3


# ---------- cell complex of the {5,4} map, F_2 ----------
def coset(x, g, n):
    s, y = [x], x
    for _ in range(n - 1):
        y = mul(y, g)
        s.append(y)
    return frozenset(s)


V, E, F = {}, {}, {}
for x in D:
    V.setdefault(coset(x, rotS, 4), len(V))
    E.setdefault(coset(x, flipA, 2), len(E))
    F.setdefault(coset(x, faceL, 5), len(F))
assert (len(V), len(E), len(F)) == (30, 60, 24)
EID = {x: E[coset(x, flipA, 2)] for x in D}
VID = {x: V[coset(x, rotS, 4)] for x in D}
d1 = [0] * 60
for x in D:
    d1[EID[x]] = (1 << VID[x]) ^ (1 << VID[mul(x, flipA)])
d2 = []
for f in sorted(F, key=F.get):
    x, m, y = next(iter(f)), 0, None
    y = x
    for _ in range(5):
        m ^= 1 << EID[y]
        y = mul(y, faceL)
    d2.append(m)


def echelon(vs):
    basis = {}
    for v in vs:
        while v:
            h = v.bit_length() - 1
            if h in basis:
                v ^= basis[h]
            else:
                basis[h] = v
                break
    for h in sorted(basis):
        for k in basis:
            if k != h and basis[k] >> h & 1:
                basis[k] ^= basis[h]
    return basis


B2 = echelon(d2)
dimH1 = 60 - len(echelon(d1)) - len(B2)
assert dimH1 == 8, dimH1


def red(v):
    for h in sorted(B2, reverse=True):
        if v >> h & 1:
            v ^= B2[h]
    return v


def is_cycle(c):
    b = 0
    for e in range(60):
        if c >> e & 1:
            b ^= d1[e]
    return b == 0


# ---------- all optimal walks from I, as chains ----------
best = {I: 0}
pq = [(0, I)]
while pq:
    c, d = heapq.heappop(pq)
    if c > best[d]:
        continue
    for m, g in MV.items():
        y, nc = mul(d, g), c + COST[m]
        if nc < best.get(y, 10 ** 9):
            best[y] = nc
            heapq.heappush(pq, (nc, y))
chains = {I: {0}}
for d in sorted(D, key=lambda x: best[x]):
    if d == I:
        continue
    s = set()
    for m, g in MV.items():
        p = mul(d, inv(g))
        if best[p] + COST[m] == best[d]:
            s |= {ch ^ (1 << EID[p]) for ch in chains[p]}
    chains[d] = s


def walk_chain(d, w):
    m = 0
    for mv in w:
        m ^= 1 << EID[d]
        d = mul(d, MV[mv])
    return m, d


# the Lean table's walk is one of the optimal walks
for g in D:
    ch, end = walk_chain(I, table[lehmer(g)])
    assert end == g and ch in chains[g]

EREP = [None] * 60
for x in D:
    if EREP[EID[x]] is None:
        EREP[EID[x]] = x


def edge_map(f):
    """Bitmask map induced by a dart map that respects edges."""
    img = [EID[f(EREP[e])] for e in range(60)]
    for x in D:
        assert EID[f(x)] == img[EID[x]], 'map does not respect edges'

    def act(c):
        r = 0
        for e in range(60):
            if c >> e & 1:
                r ^= 1 << img[e]
        return r
    return act


LEFT = {g: edge_map(lambda x, g=g: mul(g, x)) for g in D}
# translated chains: walks from d to d*g are left translates of walks 1 -> g
TCH = {}


def tchains(d, g):
    k = (d, g)
    if k not in TCH:
        TCH[k] = {LEFT[d](c) for c in chains[g]}
    return TCH[k]


# ---------- Hurwitz action ----------
def hstep(s, t):
    a, b, c = t
    if s == 's0':
        return (mul(mul(a, b), inv(a)), a, c)
    if s == 's0Inv':
        return (b, mul(mul(inv(b), a), b), c)
    if s == 's1':
        return (a, mul(mul(b, c), inv(b)), b)
    if s == 's1Inv':
        return (a, c, mul(mul(inv(c), b), c))


GENS = ['s0', 's0Inv', 's1', 's1Inv']
MIRROR = {'s0': 's0Inv', 's0Inv': 's0', 's1': 's1Inv', 's1Inv': 's1'}
CLS = {}


def classes(t):
    """Set of H_1 classes of fullClosedWalk over all optimal walks."""
    if t in CLS:
        return CLS[t]
    h0, h1, h2 = t
    segs = [h0, h1, h2, inv(mul(mul(h0, h1), h2))]
    poss, d = {0}, I
    for g in segs:
        poss = {p ^ c for p in poss for c in tchains(d, g)}
        d = mul(d, g)
    assert d == I
    for p in poss:
        assert is_cycle(p)
    CLS[t] = frozenset(red(p) for p in poss)
    return CLS[t]


tauB = (flipA, rotS, inv(faceL))
assert mul(mul(*tauB[:2]), tauB[2]) == I

# ---------- the reflection ----------
refl = [c for c in D if mul(mul(c, rotS), inv(c)) == inv(rotS) and mul(mul(c, flipA), inv(c)) == flipA]
assert len(refl) == 1, refl
c0 = refl[0]
alpha = lambda g: mul(mul(c0, g), inv(c0))
r_star_raw = edge_map(lambda x: mul(x, inv(c0)))           # preregistered r(x) = x c0^-1
a_star_raw = edge_map(lambda x: alpha(x))                  # post hoc: alpha fixes the base dart


def push(f, S):
    return frozenset(red(f(c)) for c in S)


# r_* is well defined on H_1: it maps boundaries to boundaries
for f in (r_star_raw, a_star_raw):
    for b in d2:
        assert red(f(b)) == 0
assert alpha(geo) == geo and alpha(flipA) == flipA and alpha(faceL) == faceR

out = {'c0': c0, 'dimH1': dimH1}


# ---------- orbit and pair searches ----------
def orbit(t0):
    seen, stack = {t0}, [t0]
    while stack:
        t = stack.pop()
        for s in GENS:
            u = hstep(s, t)
            if u not in seen:
                seen.add(u)
                stack.append(u)
    return seen


def pair_bfs(t1, t2, map2, pred, depth=None):
    """BFS over (beta.t1, map2(beta).t2). Returns (holds, n_pairs, witness word)."""
    start = (t1, t2)
    seen = {start: []}
    frontier = [start]
    while frontier:
        nxt = []
        for p in frontier:
            w = seen[p]
            if not pred(*p):
                return False, len(seen), w
            if depth is not None and len(w) >= depth:
                continue
            for s in GENS:
                q = (hstep(s, p[0]), hstep(map2[s], p[1]))
                if q not in seen:
                    seen[q] = w + [s]
                    nxt.append(q)
        frontier = nxt
    return True, len(seen), None


ID = {s: s for s in GENS}
OrbB = orbit(tauB)
out['orbit_tauB_size'] = len(OrbB)
sizes = sorted({len(classes(t)) for t in OrbB})
out['class_set_sizes_on_orbit'] = sizes

# P1: r_* kappa(beta.tau) = kappa(beta.alpha(tau)), every beta.
alpha_t = lambda t: tuple(alpha(x) for x in t)
p1 = pair_bfs(tauB, alpha_t(tauB), ID, lambda u, v: push(r_star_raw, classes(u)) == classes(v))
out['P1_prereg_r'] = {'holds': p1[0], 'pairs': p1[1], 'counterexample_word': p1[2]}
p1a = pair_bfs(tauB, alpha_t(tauB), ID, lambda u, v: push(a_star_raw, classes(u)) == classes(v))
out['P1_posthoc_alpha'] = {'holds': p1a[0], 'pairs': p1a[1], 'counterexample_word': p1a[2]}
# check that alpha commutes with the Hurwitz action on the whole orbit
out['alpha_commutes_with_hurwitz'] = all(
    alpha_t(hstep(s, t)) == hstep(s, alpha_t(t)) for t in OrbB for s in GENS)

# P2: kappa(mirror(beta).tauB) = r_* kappa(beta.tauB), every beta (and the length <= 8 cut).
pred2 = lambda u, v: push(r_star_raw, classes(u)) == classes(v)
p2 = pair_bfs(tauB, tauB, MIRROR, pred2)
p2_8 = pair_bfs(tauB, tauB, MIRROR, pred2, depth=8)
out['P2'] = {'holds_all_words': p2[0], 'holds_len_le_8': p2_8[0], 'counterexample_word': p2[2]}
pred2a = lambda u, v: push(a_star_raw, classes(u)) == classes(v)
p2a = pair_bfs(tauB, tauB, MIRROR, pred2a)
out['P2_posthoc_alpha'] = {'holds_all_words': p2a[0], 'counterexample_word': p2a[2]}

# P3: search tau' with orders (2,4,5), product 1.
cands = [(a, b, inv(mul(a, b))) for a in D for b in D
         if order(a) == 2 and order(b) == 4 and order(inv(mul(a, b))) == 5]
out['P3_candidates'] = len(cands)
good, good_a, sameset_any = [], [], []
for tp in cands:
    ok = pair_bfs(tauB, tp, MIRROR, pred2)
    if ok[0]:
        good.append(tp)
    oka = pair_bfs(tauB, tp, MIRROR, pred2a)
    if oka[0]:
        good_a.append(tp)
    # weaker post-hoc check: same sets with no reflection at all
    okn = pair_bfs(tauB, tp, MIRROR, lambda u, v: classes(u) == classes(v))
    if okn[0]:
        sameset_any.append(tp)
out['P3_prereg_r'] = {'n_working': len(good), 'working': good}
out['P3_posthoc_alpha'] = {'n_working': len(good_a), 'working': good_a}
out['P3_posthoc_no_reflection'] = {'n_working': len(sameset_any)}


# P4: Phi(a,b,c) = (c^-1, b^-1, a^-1) intertwines s0 with s1Inv and s1 with s0Inv.
def Phi(t):
    a, b, c = t
    return (inv(c), inv(b), inv(a))


PHIMAP = {'s0': 's1Inv', 's1': 's0Inv', 's0Inv': 's1', 's1Inv': 's0'}
allT = [(a, b, inv(mul(a, b))) for a in D for b in D]
out['P4_identity_on_all_triples'] = all(
    Phi(hstep(s, t)) == hstep(PHIMAP[s], Phi(t)) for t in allT for s in GENS)


def conj_t(g, t):
    return tuple(mul(mul(g, x), inv(g)) for x in t)


OrbB_conj = {conj_t(g, t) for t in OrbB for g in D}
out['P4_Phi_tauB_in_orbit'] = Phi(tauB) in OrbB
out['P4_Phi_tauB_in_orbit_up_to_conj'] = Phi(tauB) in OrbB_conj
out['P4_alpha_tauB_in_orbit'] = alpha_t(tauB) in OrbB
out['P4_alpha_tauB_in_orbit_up_to_conj'] = alpha_t(tauB) in OrbB_conj
# post hoc: Phi carries the mirror-and-swap word to the reflected class?
predphi = lambda u, v: push(r_star_raw, classes(u)) == classes(v)
pp = pair_bfs(tauB, Phi(tauB), PHIMAP, predphi)
out['P4_posthoc_Phi_vs_r'] = {'holds': pp[0], 'counterexample_word': pp[2]}
pp2 = pair_bfs(tauB, Phi(tauB), PHIMAP, lambda u, v: classes(u) == classes(v))
out['P4_posthoc_Phi_same_sets'] = {'holds': pp2[0], 'counterexample_word': pp2[2]}

# answer rule (section 0)
answer = out['P2']['holds_all_words'] or out['P3_prereg_r']['n_working'] > 0
out['answer_yes'] = answer

json.dump(out, open(os.path.join(HERE, 'braid_mirror_bring_reflection_probe.out.json'), 'w'),
          indent=1, default=str)
for k, v in out.items():
    print(k, ':', v)


# ---------- descriptive statistics (post hoc, do not change the answer) ----------
def pair_orbit(t1, t2, map2):
    seen, stack = {(t1, t2)}, [(t1, t2)]
    while stack:
        p = stack.pop()
        for s in GENS:
            q = (hstep(s, p[0]), hstep(map2[s], p[1]))
            if q not in seen:
                seen.add(q)
                stack.append(q)
    return seen


def stats(pairs, f):
    eq = sum(1 for u, v in pairs if push(f, classes(u)) == classes(v))
    meet = sum(1 for u, v in pairs if push(f, classes(u)) & classes(v))
    return {'pairs': len(pairs), 'sets_equal': eq, 'sets_meet': meet}


desc = {}
kB = classes(tauB)
desc['kappa_tauB'] = sorted(kB)
desc['r_kappa_tauB'] = sorted(push(r_star_raw, kB))
desc['alpha_kappa_tauB'] = sorted(push(a_star_raw, kB))
PO = pair_orbit(tauB, tauB, MIRROR)
desc['P2_pairs_r'] = stats(PO, r_star_raw)
desc['P2_pairs_alpha'] = stats(PO, a_star_raw)
bestp3 = max(((stats(pair_orbit(tauB, tp, MIRROR), r_star_raw)['sets_equal'], tp) for tp in cands))
desc['P3_best_r'] = {'sets_equal': bestp3[0], 'tau_prime': bestp3[1],
                     'pairs': len(pair_orbit(tauB, bestp3[1], MIRROR))}
# triple level (post hoc, 2026-12-13 follow-up): which structured map equals M?
Mperm = {u: v for u, v in PO}
assert len(Mperm) == 720
DELTA = ['s0', 's1', 's0']


def deltaPhi(t):
    t = Phi(t)
    for s in DELTA:
        t = hstep(s, t)
    return t


fam = {}
for h in D:
    fam[('conj', h)] = lambda t, h=h: conj_t(h, t)
    fam[('conj_alpha', h)] = lambda t, h=h: conj_t(h, alpha_t(t))
    fam[('conj_Phi', h)] = lambda t, h=h: conj_t(h, Phi(t))
    fam[('conj_DeltaPhi', h)] = lambda t, h=h: conj_t(h, deltaPhi(t))
    fam[('conj_Delta_alpha', h)] = lambda t, h=h, w=DELTA: conj_t(h, deltaPhi(Phi(alpha_t(t))))
hits = [k for k, f in fam.items() if all(f(t) == Mperm[t] for t in OrbB)]
desc['triple_level_maps_equal_to_mirror'] = hits
desc['flipA_c0'] = mul(flipA, c0)
desc['mirror_perm_involution'] = all(Mperm[Mperm[t]] == t for t in OrbB)
desc['mirror_perm_fixed_points'] = sum(Mperm[t] == t for t in OrbB)
desc['mirror_commutes_with_alpha'] = all(Mperm[alpha_t(t)] == alpha_t(Mperm[t]) for t in OrbB)
# does the mirror pair orbit equal the full product orbit?
desc['orbit_sq'] = len(OrbB) ** 2
out['descriptive_posthoc'] = desc
json.dump(out, open(os.path.join(HERE, 'braid_mirror_bring_reflection_probe.out.json'), 'w'),
          indent=1, default=str)
for k, v in desc.items():
    print(k, ':', v)
