#!/usr/bin/env python3
"""Working backwards from proton, electron and photon. Pre-registered: PREREGISTRATION-backward.md, part B.

    python3 -u backward_probe.py operators          dimensions of the spaces of operators (B2)
    python3 -u backward_probe.py conditions         conditions on a braid up to ε², q = 1 + ε (B3)
    python3 -u backward_probe.py braids 7           every braid word of 7 letters, up to braids inside the groups
    python3 -u backward_probe.py vertices 8         every product of 8 vertices (B4)
    ... braids 8 0/4                                share 0 of 4

All arithmetic is modulo the prime of emitted_photon_word_probe.py.
"""
from __future__ import annotations

import itertools
import random
import sys
from collections import Counter

import numpy as np

from emitted_photon_word_probe import _HERE, N, NUC_N, P, QS, ROWS, Rep, blocks_of, is_split, mm, start
from isospin_split_probe import Isospin

GROUP = np.array([0, 0, 0, 1, 2, 2, 2])
PAIRS = [(i, j) for i in range(N) for j in range(i + 1, N)]
COLS = [(n << 4) | t for n in NUC_N for t in range(8)]


def echelon(M):
    """Reduced row echelon form modulo P, without the zero rows."""
    M, r = M.copy() % P, 0
    for c in range(M.shape[1]):
        nz = np.nonzero(M[r:, c])[0]
        if len(nz) == 0:
            continue
        M[[r, r + nz[0]]] = M[[r + nz[0], r]]
        M[r] = M[r] * pow(int(M[r, c]), -1, P) % P
        o = np.nonzero(M[:, c])[0]
        o = o[o != r]
        M[o] = (M[o] - M[o, c][:, None] * M[r][None, :]) % P
        r += 1
        if r == M.shape[0]:
            break
    return M[:r]


def operators():
    """The 429 words of the 321-avoiding permutations are a basis of the operators that commute with isospin."""
    def reduced(p):
        p, w = list(p), []
        while any(p[i] > p[i + 1] for i in range(N - 1)):
            i = next(i for i in range(N - 1) if p[i] > p[i + 1])
            p[i], p[i + 1] = p[i + 1], p[i]
            w.append(i)
        return tuple(w)

    words = [reduced(p) for p in itertools.permutations(range(N))
             if not any(a > b > c for a, b, c in itertools.combinations(p, 3))]
    rep, iso = Rep(QS[0], N), Isospin(QS[0])
    T = np.zeros((128, 24), dtype=np.int64)
    T[COLS, range(24)] = 1
    rows, parts = [], [[] for _ in range(4)]
    for w in words:
        v = np.array([[b[x] for x in iso.pairs] for b in blocks_of(rep.word(T, w))]).T
        rows.append(v.reshape(-1))
        for k in range(4):
            parts[k].append(mm(iso.proj[k], v).reshape(-1))
    parts = [np.array(x) for x in parts]
    n = len(words)
    split = np.array([r for r, w in zip(rows, words) if 3 not in w])
    return {"all operators": n, "decay block is zero": n - len(echelon(np.array(rows))),
            "photon strands leave with isospin 0 only": n - len(echelon(np.hstack(parts[1:]))),
            "photon strands leave with isospin 0 and 1 only": n - len(echelon(np.hstack(parts[2:]))),
            "dimension of the decay blocks of split operators": len(echelon(split))}


# ---- series in ε up to ε²: the last axis is the order --------------------------------------------
D = 3
Q, QI, H = [1, 1, 0], [1, P - 1, 1], [0, 2, P - 1]  # q = 1 + ε, its inverse, h


def times(a, c):
    out = np.zeros_like(a)
    for i in range(D):
        for j in range(D - i):
            out[..., i + j] = (out[..., i + j] + a[..., i] * c[j]) % P
    return out


def product(a, b):
    out = np.zeros((a.shape[0], b.shape[1], D), dtype=np.int64)
    for i in range(D):
        for j in range(D - i):
            out[..., i + j] = (out[..., i + j] + mm(a[..., i], b[..., j])) % P
    return out


def power(k):
    r = [1, 0, 0]
    for _ in range(abs(k)):
        r = [sum(r[i] * (Q if k > 0 else QI)[m - i] for i in range(m + 1)) % P for m in range(D)]
    return r


def series_word(T, w, rep):
    for g in reversed(w):
        i, inv = (g, False) if g >= 0 else (-g - 1, True)
        same, diff, du, swap = rep.idx[i]
        out = np.empty_like(T)
        out[same] = times(T[same], Q)
        out[diff] = T[swap[diff]]
        out[du] = (out[du] + times(T[du], H)) % P
        T = (out - times(T, H)) % P if inv else out
    return T


def conditions():
    """A pure braid is 1 + Σ l_s (A_s − 1) + Σ c_st (A_s − 1)(A_t − 1) up to ε³, and A_s − 1 is of order ε.
    Returns the equations on l, c for E and F to commute with every entry of the block (T-paper), and, for
    T-phys, for E²·b = 0 at order ε²."""
    rep = Rep(2, N)
    one = np.zeros((128, 128, D), dtype=np.int64)
    one[range(128), range(128), 0] = 1
    E, F = np.zeros((8, 8, D), dtype=np.int64), np.zeros((8, 8, D), dtype=np.int64)
    for s in range(8):
        z = [1 - 2 * ((s >> (2 - i)) & 1) for i in range(3)]
        for i in range(3):
            t = s ^ (1 << (2 - i))
            if z[i] < 0:
                E[t, s] = power(sum(z[i + 1:]))
            else:
                F[t, s] = power(-sum(z[:i]))

    def bracket(x, b):
        return (product(x, b) - product(b, x)) % P

    def block(M):
        return M[ROWS][:, COLS].reshape(3, 8, 3, 8, D).transpose(0, 2, 1, 3, 4).reshape(9, 8, 8, D)

    def tests(M):
        B = block(M)
        paper = np.array([[bracket(E, b), bracket(F, b)] for b in B])
        E0 = E[..., 0]
        def ad(b):
            return (mm(E0, b) - mm(b, E0)) % P
        phys = np.array([ad(ad(b[..., 2])) for b in B])
        return paper, phys

    gen = {}
    for i, j in PAIRS:
        up = tuple(range(j - 1, i, -1))
        gen[i, j] = (series_word(one, up + (i, i) + tuple(-g - 1 for g in reversed(up)), rep) - one) % P
    labels, paper, phys = [], [], []
    for s in PAIRS:
        a, b = tests(gen[s])
        assert not gen[s][..., 0].any() and not a[..., :2].any()  # no condition at orders 0 and 1
        labels.append(f"l{s[0]}{s[1]}")
        paper.append(a[..., 2].reshape(-1))
        phys.append(b.reshape(-1))
    for s in PAIRS:
        for t in PAIRS:
            M = np.zeros_like(one)
            M[..., 2] = mm(gen[s][..., 1], gen[t][..., 1])
            a, b = tests(M)
            labels.append(f"c{s[0]}{s[1]},{t[0]}{t[1]}")
            paper.append(a[..., 2].reshape(-1))
            phys.append(b.reshape(-1))

    def show(vecs):
        V = np.array(vecs).T
        out = []
        for row in echelon(np.unique(V[V.any(axis=1)], axis=0)):
            for m in (1, 2):  # clear a denominator 2
                c = [int(x) * m % P for x in row]
                c = [x if x < P // 2 else x - P for x in c]
                if max(map(abs, c)) < 100:
                    break
            out.append(" ".join(f"{x:+d} {l}" for x, l in zip(c, labels) if x) + " = 0")
        return out

    return {"T-paper": show(paper), "T-phys": show(phys)}


# ---- lists of words --------------------------------------------------------------------------------
def word_list(kind, length):
    """All words whose permutation keeps the three groups. Letters are appended in the order in which they act.

    braids: letters σᵢ^{±1}, freely reduced, far letters in one order; the first and last are σ₂^{±1} or σ₃^{±1}, because
    letters inside a group can be taken off at both ends. vertices: products of V₀ … V₄."""
    if kind == "vertices":
        moves = [(-(i + 1) - 1, i) for i in range(5)]
    else:
        moves = [(g,) for i in range(6) for g in (i, -i - 1)]
    pos, W = np.arange(N)[None, :].astype(np.int8), np.zeros((1, 0), dtype=np.int8)
    for d in range(length):
        ps, ws = [], []
        for m in moves:
            ok = np.ones(len(pos), dtype=bool)
            if kind == "braids":
                i = m[0] if m[0] >= 0 else -m[0] - 1
                if d in (0, length - 1) and i not in (2, 3):
                    continue
                if d:
                    last = W[:, -1]
                    ok = (last != -m[0] - 1) & (np.where(last >= 0, last, -last - 1) <= i + 1)
            p = pos[ok].copy()
            for g in m:
                i = g if g >= 0 else -g - 1
                p[:, [i, i + 1]] = p[:, [i + 1, i]]
            w = np.concatenate([W[ok], np.tile(np.array(m, dtype=np.int8), (len(p), 1))], axis=1)
            keep = (GROUP[p] != GROUP).sum(axis=1) <= (length - d - 1) * (2 if kind == "braids" else 3)
            ps.append(p[keep])
            ws.append(w[keep])
        pos, W = np.concatenate(ps), np.concatenate(ws)
    return W[:, ::-1]


def search(kind, length, part, parts):
    reps, iso = [Rep(q, N) for q in QS], Isospin(QS[0])
    T, count, hits = start(reps[0]), Counter(), []
    for w in word_list(kind, length)[part::parts].tolist():
        B = blocks_of(reps[0].word(T, w))
        if not B.any():
            count["no decay"] += 1
            continue
        k = iso.parts(B)
        if k == (0,):
            if is_split(w, reps):
                count["split"] += 1
                continue
            hits.append(w)
        count["linked, isospin " + ",".join(map(str, k))] += 1
    return {"counts": dict(count), "T-paper hits": hits}


if __name__ == "__main__":
    random.seed(1)
    mode, tag = sys.argv[1], "-".join(sys.argv[1:]).replace("/", "of")
    if mode in ("operators", "conditions"):
        res = {"operators": operators, "conditions": conditions}[mode]()
    else:
        part, parts = map(int, sys.argv[3].split("/")) if len(sys.argv) > 3 else (0, 1)
        res = search(mode, int(sys.argv[2]), part, parts)
    print(tag, res if mode != "conditions" else {k: len(v) for k, v in res.items()})
    from qou_substrate.witness import WitnessBuilder  # noqa: PLC0415
    wb = WitnessBuilder(f"backward-{tag}", output_dir=_HERE)
    wb.set_description("Backward test for an emitted photon: PREREGISTRATION-backward.md, part B. Exact modulo a prime.")
    wb.add_data("results", res)
    wb.save({"q0Anchor": "independent", "q0AnchorReason": "arithmetic modulo a prime at random q; q0 is not read"})
