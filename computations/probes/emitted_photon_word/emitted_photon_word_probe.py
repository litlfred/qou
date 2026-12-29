#!/usr/bin/env python3
"""Does the γγ search give a word that emits a photon on its own three strands?

Pre-registered: PREREGISTRATION.md. Strands 0-2 nucleon, 3 lepton, 4-6 photon. The process word is
W = X·β with β = (σ₀σ₁⁻¹)³ applied first. Arithmetic is modulo a prime at two random values of q; words
reported as passing are then checked over ℤ[q, q⁻¹] by `confirm.py`.

Run:  python3 -u emitted_photon_word_probe.py main 1,2,3,4      (also: extended 5,6; mirrors 1,2,3,4)
"""
from __future__ import annotations

import itertools
import random
import sys
from collections import Counter
from pathlib import Path

import numpy as np

_HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(_HERE.parents[2] / "tools/qou-substrate/python"))

P = 2147483629
N = 7
random.seed(20261226)
QS = [random.randrange(2, P - 1) for _ in range(2)]
SITES = np.arange(2 ** N)
NUC_N, NUC_P = (0b011, 0b101, 0b110), (0b100, 0b010, 0b001)  # u = 0, d = 1, strand 0 first
SHORT = [(), (0,), (-1,), (1,), (-2,)]
for _ in range(2):
    SHORT = SHORT + [w + (g,) for w in SHORT if w for g in (0, -1, 1, -2)
                     if g != -w[-1] - 1 and w + (g,) not in SHORT]


def bit(state, i, n):
    return (state >> (n - 1 - i)) & 1


class Rep:
    """Jimbo's matrices on V^{⊗n} at one value of q (conventions of jimbo.py)."""

    def __init__(self, q, n):
        self.q, self.h, self.n = q, (q - pow(q, -1, P)) % P, n
        s = np.arange(2 ** n)
        self.idx = []
        for i in range(n - 1):
            a, b = bit(s, i, n), bit(s, i + 1, n)
            swap = s ^ ((1 << (n - 1 - i)) | (1 << (n - 2 - i)))
            self.idx.append((np.where(a == b)[0], np.where(a != b)[0], np.where((a == 1) & (b == 0))[0], swap))

    def gen(self, T, g):
        """Left multiplication by σ_g (g ≥ 0) or σ_{-g-1}⁻¹ (g < 0)."""
        i, inv = (g, False) if g >= 0 else (-g - 1, True)
        same, diff, du, swap = self.idx[i]
        out = np.empty_like(T)
        out[same] = T[same] * self.q % P
        out[diff] = T[swap[diff]]
        out[du] = (out[du] + self.h * T[du]) % P
        return (out - self.h * T) % P if inv else out

    def word(self, T, w):
        for g in reversed(w):
            T = self.gen(T, g)
        return T


def mm(a, b):
    """Matrix product modulo P without overflow."""
    out = np.zeros((a.shape[0], b.shape[1]), dtype=np.int64)
    for k in range(a.shape[1]):
        out = (out + a[:, k:k + 1] * b[k:k + 1, :] % P) % P
    return out


def solve_inverse(M):
    n = len(M)
    A = [[int(x) for x in r] + [int(i == j) for j in range(n)] for i, r in enumerate(M)]
    for c in range(n):
        p = next(r for r in range(c, n) if A[r][c] % P)
        A[c], A[p] = A[p], A[c]
        v = pow(A[c][c], -1, P)
        A[c] = [x * v % P for x in A[c]]
        for r in range(n):
            if r != c and A[r][c]:
                f = A[r][c]
                A[r] = [(x - f * y) % P for x, y in zip(A[r], A[c])]
    return np.array([r[n:] for r in A], dtype=np.int64)


class Photon:
    """The invariant part of an operator on V^{⊗3}, in the basis 1, σ₀, σ₁, σ₀σ₁, σ₁σ₀."""

    def __init__(self, q):
        r = Rep(q, 3)
        eye = np.eye(8, dtype=np.int64)
        self.h = r.h
        self.X = [r.word(eye, w) for w in [(), (0,), (1,), (0, 1), (1, 0)]]
        K = [pow(q, 3 - 2 * bin(s).count("1"), P) for s in range(8)]
        self.K = np.array(K, dtype=np.int64)
        gram = np.array([[self.qtr(mm(a, b)) for b in self.X] for a in self.X])
        self.gi = solve_inverse(gram)
        # functional a: B ↦ qtr(B x_a) = Σ B[s,t] x_a[t,s] K[s]
        self.F = np.array([(x.T * self.K[:, None] % P).reshape(64) for x in self.X])
        self.conj = [(r.word(eye, tuple(-g - 1 for g in reversed(u))), r.word(eye, u)) for u in SHORT]

    def qtr(self, m):
        return int(sum(int(m[s, s]) * int(self.K[s]) for s in range(8)) % P)

    def coeffs(self, blocks):
        """blocks: (m, 8, 8). Returns (m, 5) coefficients of the invariant part."""
        t = mm(blocks.reshape(-1, 64), self.F.T)
        return mm(t, self.gi.T)

    def element(self, c):
        return sum(int(ci) * x % P for ci, x in zip(c, self.X)) % P


def is_photon(c):
    """c in the basis 1, σ₀, σ₁, σ₀σ₁, σ₁σ₀: c·γ(φ) with c ≠ 0 and φ ≠ 0."""
    return c[4] == 0 and c[0] != 0 and any(c[1:4])


def vertex_class(ph, c):
    """Does c have the block characters of some s(1 + xV), s, x ≠ 0? Characters do not change under
    conjugation, so a failure excludes the whole class of the photon γ(0,0,x) of the γγ words."""
    m = ph.element(c)
    m2, one = mm(m, m), (1, 2, 4)
    t = int(m[0, 0])
    tr = (sum(int(m[s, s]) for s in one) - t) % P
    det = (tr * tr - (sum(int(m2[s, s]) for s in one) - t * t)) * pow(2, -1, P) % P
    v = (-1 - ph.h ** 2) % P  # trace of V on the two-dimensional block; its determinant is 1
    x = (tr - 2 * t) * pow(v - 2, -1, P) % P
    s = (t - x) % P
    return x != 0 and s != 0 and (s * s + s * x * v + x * x - det) % P == 0


def classify(ph, blocks):
    """Returns the set of tests passed by the 9 operators on the photon strands."""
    nz = [b for b in blocks if b.any()]
    if not nz:
        return None
    out = set()
    nz = np.array(nz)
    base = ph.coeffs(nz)
    exact = all((ph.element(c) == b).all() for c, b in zip(base, nz))
    if exact:
        out.add("B invariant")
    rows = [r for r in base.tolist() if any(r)]
    if rows:
        p = next(i for i in range(5) if rows[0][i])
        if all((a * rows[0][p] - b * r[p]) % P == 0 for r in rows for a, b in zip(r, rows[0])):
            out.add("one element")
            if vertex_class(ph, rows[0]):
                out.add("class of 1 + xV")
            if is_photon(rows[0]) and (rows[0][0] * rows[0][3] - rows[0][1] * rows[0][2]) % P == 0:
                out.add("product (1 + a s0)(1 + b s1)")
    for k, (ui, u) in enumerate(ph.conj):
        m = nz if k == 0 else np.array([mm(mm(ui, b), u) for b in nz]) if exact else None
        if k and not exact:  # conjugating the invariant part
            m = np.array([mm(mm(ui, ph.element(c)), u) for c in base])
        c = base if k == 0 else ph.coeffs(m)
        rows = [r for r in c.tolist() if any(r)]
        if not rows:
            out.add("neutral part zero")
            break
        tag = "" if k == 0 else " (class)"
        if all(is_photon(r) for r in rows):
            out.add("P3" + tag)
            r0 = rows[0]
            if all((a * r0[0] - b * r[0]) % P == 0 for r in rows for a, b in zip(r, r0)):
                out.add("P2" + tag)
                if exact:
                    out.add("P1" + tag)
    return out


def start(rep):
    """β applied to n ⊗ ν ⊗ V^{⊗3}: a (128, 24) matrix."""
    T = np.zeros((128, 24), dtype=np.int64)
    for j, n in enumerate(NUC_N):
        for t in range(8):
            T[(n << 4) | t, 8 * j + t] = 1
    return rep.word(T, (0, -2) * 3)


ROWS = np.array([(p << 4) | 8 | s for p in NUC_P for s in range(8)])


def blocks_of(T):
    B = T[ROWS].reshape(3, 8, 3, 8)
    return B.transpose(0, 2, 1, 3).reshape(9, 8, 8)


def permutes(word):
    pos = list(range(N))
    for g in reversed(word):
        i = g if g >= 0 else -g - 1
        pos[i], pos[i + 1] = pos[i + 1], pos[i]
    return set(pos[:3]) == {0, 1, 2} and pos[3] == 3


def restrict(word, keep):
    """The word on the strands of `keep` (starting positions), renumbered; letters act right to left."""
    pos, out = list(range(N)), []
    for g in reversed(word):
        i = g if g >= 0 else -g - 1
        a, b = pos[i], pos[i + 1]
        if a in keep and b in keep:
            j = sum(1 for p in pos[:i] if p in keep)
            out.append(j if g >= 0 else -j - 1)
        pos[i], pos[i + 1] = b, a
    return tuple(reversed(out))


def is_split(word, reps):
    """S2′ fails: the operator is the product of the words on strands 0-3 and on 4-6 (S3 assumed)."""
    left, right = restrict(word, {0, 1, 2, 3}), restrict(word, {4, 5, 6})
    right = tuple(g + 4 if g >= 0 else g - 4 for g in right)
    for r in reps:
        x = np.array([[random.randrange(P)] for _ in range(128)], dtype=np.int64)
        if (r.word(x, word) != r.word(x, left + right)).any():
            return False
    return True


def vertices(mirrors):
    out = {f"V{i}": (i, -(i + 1) - 1) for i in range(5)}
    if mirrors:
        out |= {f"W{i}": (-i - 1, i + 1) for i in range(5)}
    return out


def s3_words(length, mirrors):
    """Names and words of `length` vertices whose permutation keeps {0,1,2}, {3}, {4,5,6}."""
    vs = vertices(mirrors)
    for name in itertools.product(vs, repeat=length):
        word = sum((vs[v] for v in name), ())
        if permutes(word):
            yield name, word


def run(lengths, mirrors, reps, phs):
    stats, hits = Counter(), []
    starts = [start(r) for r in reps]
    for length in lengths:
        for name, word in s3_words(length, mirrors):
            stats["S3"] += 1
            blocks = [blocks_of(r.word(T, word)) for r, T in zip(reps, starts)]
            if not any(b.any() for b in blocks):
                continue
            stats["S3 S1"] += 1
            split = is_split(word, reps)
            stats["S3 S1 " + ("split" if split else "linked")] += 1
            if split:
                continue
            cl = set.intersection(*[classify(ph, b) or set() for ph, b in zip(phs, blocks)])
            for t in cl:
                stats["linked: " + t] += 1
            if any(t.startswith("P") for t in cl):
                hits.append({"X": " ".join(name), "passes": sorted(cl)})
    return {"stats": dict(stats), "hits": hits}


def four_strand_count(reps):
    """Control (a): words in V₀, V₁ of 1 to 4 vertices with a decay block, the lepton label
    being read where the lepton strand ends, as in the earlier search."""
    vs, n = vertices(False), 0
    starts = [start(r) for r in reps]
    for length in range(1, 5):
        for name in itertools.product(("V0", "V1"), repeat=length):
            w = sum((vs[v] for v in name), ())
            pos = list(range(4))
            for g in reversed(w):
                i = g if g >= 0 else -g - 1
                pos[i], pos[i + 1] = pos[i + 1], pos[i]
            end = pos.index(3)
            rows = [(s << 3) | t for s in range(16) for t in range(8)
                    if bin(s).count("1") == 2 and bit(s, end, 4) == 1]
            n += any(r.word(T, w)[rows].any() for r, T in zip(reps, starts))
    return n


def controls(reps, phs):
    out = {}
    v1 = (1, -3)
    for r, ph in zip(reps, phs):
        T = start(r)
        T = r.word(T, v1 * 3)
        phi = [random.randrange(1, P) for _ in range(3)]
        g = (T + phi[0] * r.word(T, (4,)) % P + phi[1] * r.word(T, (5,)) % P
             + phi[2] * r.word(T, (4, -6)) % P) % P
        cl = classify(ph, blocks_of(g))
        out["b photon by hand passes P1"] = out.get("b photon by hand passes P1", True) and "P1" in cl
        cl = classify(ph, blocks_of(r.word(T, (4, 5, 4, -6))))
        out["c separate word is invariant"] = out.get("c separate word is invariant", True) and "B invariant" in cl
        T1 = (T + phi[0] * r.word(T, (4, -6))) % P
        cl = classify(ph, blocks_of(T1))
        out["e 1 + xV is recognised"] = out.get("e 1 + xV is recognised", True) and "class of 1 + xV" in cl
        # σ₃σ₃ carries isospin on the photon strands: the neutral part must differ from B
        cl = classify(ph, blocks_of(r.word(T, (3, 3))))
        out["d σ₃² is not invariant"] = out.get("d σ₃² is not invariant", True) and "B invariant" not in cl
    return out


if __name__ == "__main__":
    key = sys.argv[1]
    lengths = [int(x) for x in sys.argv[2].split(",")]
    reps, phs = [Rep(q, N) for q in QS], [Photon(q) for q in QS]
    res = {"prime": P, "q": QS, "conjugators": len(SHORT), "lengths": lengths,
           "controls": controls(reps, phs) | {"a decay words in V0, V1": four_strand_count(reps)}}
    res |= run(lengths, key == "mirrors", reps, phs)
    print(key, lengths, res["controls"], res["stats"])
    for hit in res["hits"][:40]:
        print("  ", hit)
    from qou_substrate.witness import WitnessBuilder  # noqa: PLC0415
    wb = WitnessBuilder(f"emitted-photon-{key}-{sys.argv[2].replace(',', '')}", output_dir=_HERE)
    wb.set_description("Emitted-photon test on seven strands: PREREGISTRATION.md, RESULT.md. Exact modulo a prime.")
    wb.add_data("results", res)
    wb.save({"q0Anchor": "independent", "q0AnchorReason": "arithmetic modulo a prime at random q; q0 is not read"})
