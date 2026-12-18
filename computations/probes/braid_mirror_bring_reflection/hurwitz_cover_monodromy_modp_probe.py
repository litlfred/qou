"""Braid monodromy on H_1(Bring; F_p), p = 7, over the Hurwitz cover, against the mirror,
on all of S, on its even-length part, and on its pure part.

Post hoc follow-up to section 4 of
docs/audits/2026-12-13-braid-mirror-vs-bring-reflection.md. Over F_2 the image of rho
is trivial (P8), so P6 is vacuous there. Over F_7 (7 does not divide |S_5| = 120,
so H_1 is semisimple) signs are visible. Arithmetic is exact mod 7 in int64; no floats.
Also answers the owner's question "what about even braid relations?" (2026-12-13).
"""
import itertools
import json
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from hurwitz_cover_monodromy_probe import (  # noqa: E402  (exact objects, reused)
    D, VI, I, mul, inv, tauB, PHI, INVMOVE, MIRROR, hstep, rotS, flipA, W)

P = 7
HERE = os.path.dirname(os.path.abspath(__file__))


def eid(v, i):
    return VI[v] * 3 + i


def lift(t, v, w):
    c = {}
    for j, e in w:
        if e == 1:
            k = eid(v, j)
            c[k] = (c.get(k, 0) + 1) % P
            v = mul(v, t[j])
        else:
            v = mul(v, inv(t[j]))
            k = eid(v, j)
            c[k] = (c.get(k, 0) - 1) % P
    return c, v


def vec(c):
    x = np.zeros(360, dtype=np.int64)
    for k, a in c.items():
        x[k] = (x[k] + a) % P
    return x


# boundary d1 (120 x 360) and faces (columns)
d1 = np.zeros((120, 360), dtype=np.int64)
for v in D:
    for i in range(3):
        d1[VI[mul(v, tauB[i])], eid(v, i)] += 1
        d1[VI[v], eid(v, i)] -= 1
d1 %= P
faces = [vec(lift(tauB, v, W((0, 1), (1, 1), (2, 1)))[0]) for v in D]
seen = set()
for i in range(3):
    for v in D:
        if (v, i) in seen:
            continue
        c, u = {}, v
        while (u, i) not in seen:
            seen.add((u, i))
            c[eid(u, i)] = 1
            u = mul(u, tauB[i])
        faces.append(vec(c))
F = np.array(faces).T % P  # 360 x 234
assert not ((d1 @ F) % P).any()


def rref(A):
    A = A.copy() % P
    rows, cols = A.shape
    piv, r = [], 0
    for c in range(cols):
        if r == rows:
            break
        nz = np.nonzero(A[r:, c])[0]
        if len(nz) == 0:
            continue
        k = r + nz[0]
        A[[r, k]] = A[[k, r]]
        A[r] = (A[r] * pow(int(A[r, c]), P - 2, P)) % P
        others = np.nonzero(A[:, c])[0]
        for o in others:
            if o != r:
                A[o] = (A[o] - A[o, c] * A[r]) % P
        piv.append(c)
        r += 1
    return A, piv


def nullspace(A):
    R, piv = rref(A)
    free = [c for c in range(A.shape[1]) if c not in piv]
    basis = []
    for f in free:
        x = np.zeros(A.shape[1], dtype=np.int64)
        x[f] = 1
        for r, c in enumerate(piv):
            x[c] = (-R[r, f]) % P
        basis.append(x)
    return np.array(basis).T


Z = nullspace(d1)               # 360 x 241
_, pivF = rref(F)
Bb = F[:, pivF]                 # independent boundaries
rkB = Bb.shape[1]
# choose 8 cycle reps independent mod boundaries
cur = Bb.copy()
reps = []
for k in range(Z.shape[1]):
    cand = np.concatenate([cur, Z[:, k:k + 1]], axis=1)
    if len(rref(cand.T)[1]) > cur.shape[1]:
        cur = cand
        reps.append(Z[:, k])
    if len(reps) == 8:
        break
assert len(reps) == 8 and rkB + 8 == Z.shape[1], (rkB, Z.shape)
Rm = np.array(reps).T
M = np.concatenate([Rm, Bb], axis=1)   # 360 x 241, full column rank
aug = np.concatenate([M % P, np.eye(360, dtype=np.int64)], axis=1)
Rr, piv = rref(aug)
assert piv[:M.shape[1]] == list(range(M.shape[1]))
Linv = Rr[:M.shape[1], M.shape[1]:]    # Linv @ M = I


def coords(x):
    assert not ((d1 @ x) % P).any()
    y = (Linv @ x) % P
    assert not (((M @ y) - x) % P).any()
    return y[:8]


CM = {}


def chain_map(t, s):
    """Sparse chain map C(X_{s.t}) -> C(X_t) as (rows, cols, vals) arrays."""
    key = (t, s)
    if key not in CM:
        tp = hstep(s, t)
        rows, cols, vals = [], [], []
        for v in D:
            for i in range(3):
                c, end = lift(t, v, PHI[s][i])
                assert end == mul(v, tp[i])
                for k, a in c.items():
                    if a:
                        rows.append(k)
                        cols.append(eid(v, i))
                        vals.append(a)
        CM[key] = (np.array(rows), np.array(cols), np.array(vals, dtype=np.int64))
    return CM[key]


def apply_sparse(sm, X):
    rows, cols, vals = sm
    Y = np.zeros_like(X)
    np.add.at(Y, rows, vals[:, None] * X[cols])
    return Y % P


def loop_matrix(moves):
    ts = [tauB]
    for s in moves:
        ts.append(hstep(s, ts[-1]))
    assert ts[-1] == tauB
    X = Rm.copy()
    for j in range(len(moves), 0, -1):
        X = apply_sparse(chain_map(ts[j - 1], moves[j - 1]), X)
    return np.array([coords(X[:, k]) for k in range(8)]).T % P  # column k = image of rep k


def matkey(A):
    return tuple(int(a) for a in (A % P).ravel())


# ---------- reflection R0 and deck maps ----------
g0 = [g for g in D if mul(mul(g, tauB[0]), inv(g)) == inv(tauB[0])
      and mul(mul(g, tauB[1]), inv(g)) == inv(tauB[1])][0]
PSI = {0: W((0, -1)), 1: W((1, -1)), 2: W((1, 1), (0, 1))}
R0c = np.zeros((360, 360), dtype=np.int64)
for v in D:
    for i in range(3):
        w0 = mul(mul(g0, v), inv(g0))
        c, end = lift(tauB, w0, PSI[i])
        assert end == mul(mul(g0, mul(v, tauB[i])), inv(g0))
        for k, a in c.items():
            R0c[k, eid(v, i)] = (R0c[k, eid(v, i)] + a) % P
for j in range(F.shape[1]):
    y = (Linv @ ((R0c @ F[:, j]) % P)) % P
    assert not y[:8].any()
R0 = np.array([coords((R0c @ Rm[:, k]) % P) for k in range(8)]).T % P
R0sq = (R0 @ R0) % P


def deck(k):
    A = np.zeros((360, 360), dtype=np.int64)
    for v in D:
        for i in range(3):
            A[eid(mul(k, v), i), eid(v, i)] = 1
    return np.array([coords((A @ Rm[:, j]) % P) for j in range(8)]).T % P


DK = [deck(rotS), deck(flipA)]


def inv_mat(A):
    aug = np.concatenate([A % P, np.eye(8, dtype=np.int64)], axis=1)
    R, piv = rref(aug)
    assert piv[:8] == list(range(8))
    return R[:, 8:]


R0i = inv_mat(R0)


# ---------- Schreier generators for S, S_even, S_pure ----------
PERM = {'s0': (1, 0, 2), 's0Inv': (1, 0, 2), 's1': (0, 2, 1), 's1Inv': (0, 2, 1)}


def pmul(a, b):
    return tuple(a[b[i]] for i in range(3))


def schreier(label):
    """label(state, move) -> new state extra; returns generator loops."""
    start = (tauB, label(None, None))
    path = {start: []}
    order_ = [start]
    for st in order_:
        for s in ('s0', 's1'):
            u = (hstep(s, st[0]), label(st[1], s))
            if u not in path:
                path[u] = path[st] + [s]
                order_.append(u)
    gens = []
    for st in order_:
        for s in ('s0', 's1'):
            u = (hstep(s, st[0]), label(st[1], s))
            if path[u] == path[st] + [s]:
                continue
            back = [INVMOVE[x] for x in reversed(path[u])]
            gens.append(path[st] + [s] + back)
    loops = [g for g in gens]
    # loops must return to the start state including the label
    return len(path), loops


def lab_none(x, s):
    return 0


def lab_even(x, s):
    return 0 if s is None else (x + 1) % 2


def lab_pure(x, s):
    return (0, 1, 2) if s is None else pmul(PERM[s], x)


out = {'p': P, 'dimH1': 8, 'R0_involution': not ((R0sq - np.eye(8, dtype=np.int64)) % P).any()}
for name, lab in (('S', lab_none), ('S_even', lab_even), ('S_pure', lab_pure)):
    nstates, loops = schreier(lab)
    rho = [loop_matrix(g) for g in loops]
    rhom = [loop_matrix([MIRROR[x] for x in g]) for g in loops]
    imgs = {matkey(A) for A in rho}
    commute_deck = all(not (((Lk @ A) - (A @ Lk)) % P).any() for A in rho for Lk in DK)
    p6 = sum(1 for A, B in zip(rho, rhom) if (((R0 @ A @ R0i) - B) % P).any())
    p7 = sum(1 for A, B in zip(rho, rhom) if ((A - B) % P).any())
    # image group closure
    G = {matkey(np.eye(8, dtype=np.int64))}
    fr = [np.eye(8, dtype=np.int64)]
    gl = [np.array(k).reshape(8, 8) for k in imgs]
    while fr and len(G) < 100000:
        nx = []
        for A in fr:
            for Bm in gl:
                C = (Bm @ A) % P
                k = matkey(C)
                if k not in G:
                    G.add(k)
                    nx.append(C)
        fr = nx
    traces = sorted({int(np.trace(A) % P) for A in rho})
    out[name] = {'index_states': nstates, 'n_generators': len(loops),
                 'distinct_images': len(imgs), 'image_group_size': len(G),
                 'image_traces_mod7': traces, 'commutes_with_deck': commute_deck,
                 'mirror_eq_R0_conj_fails': p6, 'mirror_eq_identity_fails': p7}
json.dump(out, open(os.path.join(HERE, 'hurwitz_cover_monodromy_modp_probe.out.json'), 'w'), indent=1)
for k, v in out.items():
    print(k, ':', v)
