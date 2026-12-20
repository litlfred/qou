"""Braid monodromy on H_1(Bring; F_2) over the Hurwitz cover, against the mirror.

Preregistered in docs/audits/2026-12-13-braid-mirror-vs-bring-reflection.md section 4
(commit 0314d289c, before this script ran). Exact: permutations as tuples, chains as F_2
bitmasks, no floats. Self-contained.

X_t is the (2,4,5) cover of the sphere with monodromy t = (t0, t1, t2), t0 t1 t2 = 1:
vertices S_5, edges (v, i) from v to v*t_i, 2-cells the lifts of x0 x1 x2 and the puncture
fillings. A Hurwitz move s from t to s.t gives the chain map C(X_{s.t}) -> C(X_t),
edge (v, i) -> lift at v of phi_s(x_i). Loops in the orbit's Schreier graph give
rho on the stabiliser S of tau_B.
"""
import itertools
import json
import os

HERE = os.path.dirname(os.path.abspath(__file__))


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


rotS = mul(mul(sw(1, 2), sw(2, 3)), sw(3, 4))
flipA = sw(0, 1)
faceL = mul(flipA, rotS)
D = list(itertools.permutations(range(5)))
VI = {v: k for k, v in enumerate(D)}
tauB = (flipA, rotS, inv(faceL))
assert mul(mul(tauB[0], tauB[1]), tauB[2]) == I

# ---------- Hurwitz moves on triples and on the free group ----------
# words: tuples of (generator, exponent +-1)


def W(*letters):
    return tuple(letters)


PHI = {
    's0': {0: W((0, 1), (1, 1), (0, -1)), 1: W((0, 1)), 2: W((2, 1))},
    's0Inv': {0: W((1, 1)), 1: W((1, -1), (0, 1), (1, 1)), 2: W((2, 1))},
    's1': {0: W((0, 1)), 1: W((1, 1), (2, 1), (1, -1)), 2: W((1, 1))},
    's1Inv': {0: W((0, 1)), 1: W((2, 1)), 2: W((2, -1), (1, 1), (2, 1))},
}
INVMOVE = {'s0': 's0Inv', 's0Inv': 's0', 's1': 's1Inv', 's1Inv': 's1'}
MIRROR = INVMOVE


def ev(t, w):
    g = I
    for j, e in w:
        g = mul(g, t[j] if e == 1 else inv(t[j]))
    return g


def hstep(s, t):
    return tuple(ev(t, PHI[s][i]) for i in range(3))


# the free-group moves match the triple moves used elsewhere in the corpus
for t in [tauB]:
    a, b, c = t
    assert hstep('s0', t) == (mul(mul(a, b), inv(a)), a, c)
    assert hstep('s0Inv', t) == (b, mul(mul(inv(b), a), b), c)
    assert hstep('s1', t) == (a, mul(mul(b, c), inv(b)), b)
    assert hstep('s1Inv', t) == (a, c, mul(mul(inv(c), b), c))


def eid(v, i):
    return VI[v] * 3 + i


def lift(t, v, w):
    """Edge chain of the lift of word w at vertex v in X_t, and its end vertex."""
    m = 0
    for j, e in w:
        if e == 1:
            m ^= 1 << eid(v, j)
            v = mul(v, t[j])
        else:
            v = mul(v, inv(t[j]))
            m ^= 1 << eid(v, j)
    return m, v


# ---------- the complex X_tauB ----------
def complex_of(t):
    d1 = []
    for v in D:
        for i in range(3):
            d1.append((1 << VI[v]) ^ (1 << VI[mul(v, t[i])]))
    faces = []
    for v in D:
        faces.append(lift(t, v, W((0, 1), (1, 1), (2, 1)))[0])
    seen = set()
    for i in range(3):
        for v in D:
            if (v, i) in seen:
                continue
            m, u = 0, v
            while (u, i) not in seen:
                seen.add((u, i))
                m ^= 1 << eid(u, i)
                u = mul(u, t[i])
            faces.append(m)
    return d1, faces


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


d1, faces = complex_of(tauB)
nV, nE, nF = 120, 360, len(faces)
assert nF == 120 + 60 + 30 + 24
assert nV - nE + nF == -6
B2 = echelon(faces)
r1 = len(echelon(d1))
dimH1 = nE - r1 - len(B2)
assert dimH1 == 8, dimH1


def red(v):
    for h in sorted(B2, reverse=True):
        if v >> h & 1:
            v ^= B2[h]
    return v


def bd(c):
    b = 0
    while c:
        e = c.bit_length() - 1
        b ^= d1[e]
        c ^= 1 << e
    return b


# cycle space basis (kernel of d1) by Gaussian elimination with tracking
def kernel(cols):
    piv = {}
    ker = []
    for e, col in enumerate(cols):
        v, track = col, 1 << e
        while v:
            h = v.bit_length() - 1
            if h in piv:
                pv, pt = piv[h]
                v ^= pv
                track ^= pt
            else:
                piv[h] = (v, track)
                break
        if v == 0:
            ker.append(track)
    return ker


Z1 = kernel(d1)
assert len(Z1) == nE - r1
# choose 8 cycles independent modulo boundaries
reps, H = [], {}
for z in Z1:
    v, tr = red(z), 0
    k = len(reps)
    tr = 1 << k
    while v:
        h = v.bit_length() - 1
        if h in H:
            hv, ht = H[h]
            v ^= hv
            tr ^= ht
        else:
            H[h] = (v, tr)
            reps.append(z)
            break
    if len(reps) == 8:
        break
assert len(reps) == 8
# rebuild coordinate echelon cleanly over the 8 reps
H = {}
for k, z in enumerate(reps):
    v, tr = red(z), 1 << k
    while v:
        h = v.bit_length() - 1
        if h in H:
            hv, ht = H[h]
            v ^= hv
            tr ^= ht
        else:
            H[h] = (v, tr)
            break
    assert v


def coords(c):
    """Coordinates of a cycle c of X_tauB in the basis reps (8-bit int)."""
    assert bd(c) == 0, 'not a cycle'
    v, tr = red(c), 0
    while v:
        h = v.bit_length() - 1
        hv, ht = H[h]
        v ^= hv
        tr ^= ht
    return tr


for k in range(8):
    assert coords(reps[k]) == 1 << k

# ---------- chain maps ----------
CM = {}


def chain_map(t, s):
    """Images of the 360 edges of X_{s.t} in C(X_t)."""
    key = (t, s)
    if key not in CM:
        tp = hstep(s, t)
        img = []
        for v in D:
            for i in range(3):
                m, end = lift(t, v, PHI[s][i])
                assert end == mul(v, tp[i])
                img.append(m)
        CM[key] = img
    return CM[key]


def apply(img, c):
    r = 0
    while c:
        e = c.bit_length() - 1
        r ^= img[e]
        c ^= 1 << e
    return r


def loop_matrix(moves):
    """rho of the loop given as a move sequence from tauB back to tauB: 8 images."""
    ts = [tauB]
    for s in moves:
        ts.append(hstep(s, ts[-1]))
    assert ts[-1] == tauB, 'not a loop'
    out = []
    for z in reps:
        c = z
        for j in range(len(moves), 0, -1):
            c = apply(chain_map(ts[j - 1], moves[j - 1]), c)
        out.append(coords(c))
    return tuple(out)


def mat_mul(A, Bm):  # (A*B) applied: first B then A; matrices as images of basis
    res = []
    for k in range(8):
        v, r = Bm[k], 0
        for j in range(8):
            if v >> j & 1:
                r ^= A[j]
        res.append(r)
    return tuple(res)


ID8 = tuple(1 << k for k in range(8))

# ---------- Schreier graph and generators ----------
path = {tauB: []}
order_ = [tauB]
for t in order_:
    for s in ('s0', 's1'):
        u = hstep(s, t)
        if u not in path:
            path[u] = path[t] + [s]
            order_.append(u)
assert len(path) == 720
gens = []
for t in order_:
    for s in ('s0', 's1'):
        u = hstep(s, t)
        if path[u] == path[t] + [s]:
            continue  # tree edge
        back = [INVMOVE[x] for x in reversed(path[u])]
        gens.append(path[t] + [s] + back)
assert len(gens) == 720 * 2 - 719
out = {'dimH1': dimH1, 'n_schreier_generators': len(gens)}

rho = [loop_matrix(g) for g in gens]
rho_m = [loop_matrix([MIRROR[x] for x in g]) for g in gens]

# ---------- deck maps and the reflection R0 ----------
def deck(k):
    img = [1 << eid(mul(k, v), i) for v in D for i in range(3)]
    return tuple(coords(apply(img, z)) for z in reps)


c0s = [g for g in D if mul(mul(g, tauB[0]), inv(g)) == inv(tauB[0])
       and mul(mul(g, tauB[1]), inv(g)) == inv(tauB[1])]
assert len(c0s) == 1
g0 = c0s[0]
PSI = {0: W((0, -1)), 1: W((1, -1)), 2: W((1, 1), (0, 1))}
R0img = []
for v in D:
    for i in range(3):
        w0 = mul(mul(g0, v), inv(g0))
        m, end = lift(tauB, w0, PSI[i])
        assert end == mul(mul(g0, mul(v, tauB[i])), inv(g0))
        R0img.append(m)
for f in faces:
    assert red(apply(R0img, f)) == 0, 'R0 does not preserve boundaries'
R0 = tuple(coords(apply(R0img, z)) for z in reps)
assert mat_mul(R0, R0) == ID8, 'R0 not an involution on H1'
out['R0_involution'] = True

# P5: rho commutes with deck maps
deckgens = [deck(rotS), deck(flipA)]
out['P5_rho_commutes_with_deck'] = all(mat_mul(Lk, A) == mat_mul(A, Lk) for A in rho for Lk in deckgens)
out['R0_vs_deck'] = {'R0_commutes_with_all_deck': all(mat_mul(Lk, R0) == mat_mul(R0, Lk) for Lk in deckgens)}

# P6, P7
conjR = [mat_mul(R0, mat_mul(A, R0)) for A in rho]
p6 = [k for k in range(len(gens)) if rho_m[k] != conjR[k]]
p7 = [k for k in range(len(gens)) if rho_m[k] != rho[k]]
out['P6_mirror_eq_R0_conj'] = {'holds': not p6, 'n_fail': len(p6)}
out['P7_mirror_eq_identity'] = {'holds': not p7, 'n_fail': len(p7)}

# P8: image size
G = {ID8}
frontier = [ID8]
gset = sorted(set(rho))
CAP = 10 ** 6
while frontier and len(G) < CAP:
    nxt = []
    for A in frontier:
        for Bm in gset:
            C = mat_mul(Bm, A)
            if C not in G:
                G.add(C)
                nxt.append(C)
    frontier = nxt
out['P8_image_size'] = len(G) if len(G) < CAP else f'>= {CAP}'
out['P8_distinct_generator_images'] = len(gset)

# context: how R0 and deck act; fixed space dims
def rank(vs):
    return len(echelon(list(vs)))


out['rank_R0_plus_1'] = rank(R0[k] ^ (1 << k) for k in range(8))
out['answer_yes'] = out['P6_mirror_eq_R0_conj']['holds'] and not out['P7_mirror_eq_identity']['holds'] \
    and (out['P8_image_size'] != 1)
json.dump(out, open(os.path.join(HERE, 'hurwitz_cover_monodromy_probe.out.json'), 'w'), indent=1, default=str)
for k, v in out.items():
    print(k, ':', v)
