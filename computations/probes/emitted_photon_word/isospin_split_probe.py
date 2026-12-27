#!/usr/bin/env python3
"""Which isospins do the photon strands carry away? Pre-registered: PREREGISTRATION-backward.md, part A.

Run:  python3 -u isospin_split_probe.py main 1,2,3,4      (also: extended 5,6; further 7; mirrors 1,2,3,4)
"""
from __future__ import annotations

import sys
from collections import Counter

import numpy as np

from emitted_photon_word_probe import _HERE, N, P, QS, Rep, blocks_of, is_split, mm, s3_words, start


class Isospin:
    """Adjoint action on End(V^{⊗3}): E·b = [E,b]K⁻¹ and F·b = Fb − K⁻¹bKF."""

    def __init__(self, q):
        wt = [3 - 2 * bin(s).count("1") for s in range(8)]
        self.K = np.diag([pow(q, w, P) for w in wt]).astype(np.int64)
        self.Ki = np.diag([pow(q, -w, P) for w in wt]).astype(np.int64)
        self.E, self.F = np.zeros((8, 8), dtype=np.int64), np.zeros((8, 8), dtype=np.int64)
        for s in range(8):
            z = [1 - 2 * ((s >> (2 - i)) & 1) for i in range(3)]
            for i in range(3):
                t = s ^ (1 << (2 - i))
                if z[i] < 0:  # d → u: ΔE = E⊗K + 1⊗E
                    self.E[t, s] = pow(q, sum(z[i + 1:]), P)
                else:         # u → d: ΔF = F⊗1 + K⁻¹⊗F
                    self.F[t, s] = pow(q, -sum(z[:i]), P)
        r = Rep(q, 3)
        eye = np.eye(8, dtype=np.int64)
        for g in (0, 1):
            s = r.word(eye, (g,))
            assert (mm(s, self.E) == mm(self.E, s)).all() and (mm(s, self.F) == mm(self.F, s)).all()
        hi = pow((q - pow(q, -1, P)) % P, -1, P)
        num = [(pow(q, n, P) - pow(q, -n, P)) * hi % P for n in range(5)]
        self.ev = [num[k] * num[k + 1] % P for k in range(4)]
        # matrix of FE on operators of weight 0
        self.pairs = [(a, b) for a in range(8) for b in range(8) if wt[a] == wt[b]]
        cols = []
        for a, b in self.pairs:
            m = np.zeros((8, 8), dtype=np.int64)
            m[a, b] = 1
            e = mm((mm(self.E, m) - mm(m, self.E)) % P, self.Ki)
            f = (mm(self.F, e) - mm(mm(mm(self.Ki, e), self.K), self.F)) % P
            cols.append([f[x] for x in self.pairs])
        C = np.array(cols, dtype=np.int64).T
        one = np.eye(20, dtype=np.int64)
        self.proj, self.dim = [], []
        for k in range(4):
            pr, c = one, 1
            for j in range(4):
                if j != k:
                    pr = mm(pr, (C - self.ev[j] * one) % P)
                    c = c * (self.ev[k] - self.ev[j]) % P
            pr = pr * pow(c, -1, P) % P
            self.proj.append(pr)
            self.dim.append(int(np.trace(pr) % P))
        assert (sum(self.proj) % P == one).all() and self.dim == [5, 9, 5, 1]

    def parts(self, blocks):
        v = np.array([[b[x] for x in self.pairs] for b in blocks], dtype=np.int64).T
        return tuple(k for k in range(4) if mm(self.proj[k], v).any())


if __name__ == "__main__":
    key, lengths = sys.argv[1], [int(x) for x in sys.argv[2].split(",")]
    reps, isos = [Rep(q, N) for q in QS], [Isospin(q) for q in QS]
    starts = [start(r) for r in reps]
    count, by, first = Counter(), {}, {}
    for length in lengths:
        for name, word in s3_words(length, key == "mirrors"):
            Bs = [blocks_of(r.word(T, word)) for r, T in zip(reps, starts)]
            if not any(b.any() for b in Bs) or is_split(word, reps):
                continue
            parts = sorted(set().union(*[i.parts(b) for i, b in zip(isos, Bs)]))
            k = "isospin " + ",".join(map(str, parts))
            count[k] += 1
            first.setdefault(k, " ".join(name))
            by.setdefault(k, []).append(" ".join(name))
    res = {"lengths": lengths, "linked words by isospins present": dict(count), "first": first,
           "words with isospin 0 and 1 only": [w for k, v in by.items() if k in ("isospin 0", "isospin 0,1", "isospin 1") for w in v]}
    print(key, lengths, dict(count), first)
    from qou_substrate.witness import WitnessBuilder  # noqa: PLC0415
    wb = WitnessBuilder(f"isospin-split-{key}-{sys.argv[2].replace(',', '')}", output_dir=_HERE)
    wb.set_description("Isospins on the photon strands: PREREGISTRATION-backward.md, part A. Exact modulo a prime.")
    wb.add_data("results", res)
    wb.save({"q0Anchor": "independent", "q0AnchorReason": "arithmetic modulo a prime at random q; q0 is not read"})
