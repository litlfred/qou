#!/usr/bin/env python3
"""nucleus_word_transfer_probe -- is the nucleus word bounded-depth and
translation-invariant, so that tr_M is a transfer-matrix contraction linear
in the strand count n = 3A?  Exact arithmetic throughout (fractions.Fraction).

Reads the word the code actually builds (`mass_at_3A_proper.atom_braid_word_3A`,
the 3A-strand chain), lifts every letter c*sigma_g + d*1 to an exact Fraction
by matching it against the exact templates {0, -h, -h/2, -h(1/2 - delta/4)},
and then:

  1. structural check: W = B_0 I_0 B_1 I_1 ... B_{A-1}, B_k on generators
     {3k, 3k+1} (strands 3k..3k+2), I_k on generator 3k+2; B_k depends only on
     the nucleon type, I_k only on the bond type.
  2. Markov-trace model check: the U_q(sl2) product state
     omega(x) = Tr(mu^{(x)n} x)/Tr(mu)^n, mu = diag(1, q^-2), against the
     repo's convention-D Ocneanu trace on H_3 (`pyhecke.gram.hm_exact` +
     `_TR_M_FRAC`, q = 111/100 fixed there).
  3. transfer evaluator: tr_M(W) = prod_k tr_M(B_k) * prod_k (c_k z + d_k),
     z = q^3/(q^2+1), against brute force on (C^2)^{3A} for A = 1, 2, 3.

The product formula in step 3 is a theorem, not only a check: Lean
`QOU.Mass.AtomTraceFactorisation.tr_atomWord` (and `tr_atomWord_colimit` on the
Hecke colimit), bean qou-5zl1, proves it for every Markov trace on a braided
tower, sorry-free. This probe confirms the Lean word matches what
`atom_braid_word_3A` builds, which the Lean file says it does not check.

No float64: the repo builder is called at an 80-dps mpf q; the only reason
`allow_float64=True` is passed is that its float64 guard round-trips the value
through `float` and so cannot tell an exact sweep value like 11/10 from a
17-digit one. Every letter is then re-identified exactly, to 1e-70.
"""
from __future__ import annotations

import sys
from fractions import Fraction as F
from itertools import product
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
for p in ("computations", "tools/pyhecke/python", "tools/qou-substrate/python"):
    sys.path.insert(0, str(ROOT / p))

import mpmath as mp  # noqa: E402

FAILED: list[str] = []


def check(name, ok, note=""):
    print(f"  [{'PASS' if ok else 'FAIL'}] {name}" + (f": {note}" if note else ""))
    if not ok:
        FAILED.append(name)


# ---------------------------------------------------------------- exact data

def consts(q: F):
    h = q - 1 / q
    delta = (q - 1) ** 2 * (1 - q ** -4) / 3          # flavor_split_leading
    z = q ** 3 / (q ** 2 + 1)                          # convention D
    templates = {"0": F(0), "-h": -h, "-h/2": -h / 2,
                 "-h(1/2-d/4)": -h * (F(1, 2) - delta / 4)}
    return h, delta, z, templates


def read_word(Z, N, q: F, include_inter=True, ordering=None):
    """The repo's word, letters lifted to exact Fractions."""
    from mass_at_3A_proper import atom_braid_word_3A
    _, _, _, tpl = consts(q)
    with mp.workdps(80):
        qm = mp.mpf(q.numerator) / q.denominator
        w = atom_braid_word_3A(Z, N, q=qm, include_inter=include_inter,
                               ordering=ordering, allow_float64=True)
        out = []
        for c, d, g in w:
            assert abs(c - 1) < mp.mpf(10) ** -70, c
            hits = [k for k, v in tpl.items()
                    if abs(d - mp.mpf(v.numerator) / v.denominator) < mp.mpf(10) ** -70]
            assert len(hits) == 1, (d, hits)
            out.append((F(1), tpl[hits[0]], int(g), hits[0]))
    return out


# ------------------------------------------------- brute force product state

def apply_letter(vec, c, d, g, q):
    """(c*R_g + d) on a sparse vector {bitstring tuple: coeff}."""
    h = q - 1 / q
    out = {}

    def add(k, v):
        if v:
            out[k] = out.get(k, 0) + v
    for s, a in vec.items():
        add(s, d * a)
        x, y = s[g], s[g + 1]
        if x == y:
            add(s, c * q * a)
        elif (x, y) == (0, 1):
            add(s, c * h * a)
            t = list(s); t[g], t[g + 1] = 1, 0
            add(tuple(t), c * a)
        else:  # (1,0) -> |01>
            t = list(s); t[g], t[g + 1] = 0, 1
            add(tuple(t), c * a)
    return out


def trace_brute(word, n, q):
    """omega(W) = sum_s prod(mu) <s|W|s> / (1+q^-2)^n,  W = L_1 L_2 ... L_m."""
    mu = (F(1), q ** -2)
    tot = F(0)
    for s in product((0, 1), repeat=n):
        v = {s: F(1)}
        for c, d, g, _ in reversed(word):
            v = apply_letter(v, c, d, g, q)
        diag = v.get(s, 0)
        if diag:
            w = F(1)
            for b in s:
                w *= mu[b]
            tot += w * diag
    return tot / (1 + q ** -2) ** n


# ---------------------------------------------------------------- structure

def blocks(word, A):
    """Split W into B_0 I_0 B_1 ... and return (B_k shifted to 0, I_k)."""
    B, I = [[] for _ in range(A)], []
    last = -1                                  # sequence position: 2k (B_k), 2k+1 (I_k)
    for c, d, g, lab in word:
        k, r = divmod(g, 3)
        pos = 2 * k + (1 if r == 2 else 0)
        assert pos >= last, "word is not a left-to-right staircase"
        last = pos
        if r == 2:
            I.append((c, d, lab))
        else:
            B[k].append((c, d, r, lab))
    assert len(I) in (0, A - 1)
    return B, I


def trace_transfer(word, A, q):
    _, _, z, _ = consts(q)
    B, I = blocks(word, A)
    cache, t = {}, F(1)
    for b in B:
        key = tuple(x[3] + str(x[2]) for x in b)
        if key not in cache:
            cache[key] = trace_brute(b, 3, q)
        t *= cache[key]
    for c, d, _ in I:
        t *= c * z + d
    return t


# ---------------------------------------------------------------- main

def main():
    print("1. structure of atom_braid_word_3A (q = 11/10)")
    q = F(11, 10)
    for Z, N in [(1, 1), (2, 1), (2, 2), (3, 4), (6, 6)]:
        A = Z + N
        w = read_word(Z, N, q)
        B, I = blocks(w, A)
        kinds = {tuple(x[3] + str(x[2]) for x in b) for b in B}
        check(f"({Z},{N}) chain: {len(w)} letters = 12A-1, "
              f"{len(kinds)} distinct cells, bonds {[x[2] for x in I]}",
              len(w) == 12 * A - 1 and len(kinds) <= 2)

    print("2. product-state omega vs repo Ocneanu trace on H_3 (q = 111/100)")
    from pyhecke.gram import hm_exact, _TR_M_FRAC, _Q_FRAC
    qr = _Q_FRAC
    for Z, N in [(1, 0), (0, 1)]:
        w = read_word(Z, N, qr)
        nf = [F(1)] + [F(0)] * 5
        for c, d, g, _ in w:
            nf = hm_exact(nf, c, d, g)
        ref = sum(a * b for a, b in zip(nf, _TR_M_FRAC))
        got = trace_brute(w, 3, qr)
        check(f"({Z},{N}) omega == repo tr_M exactly", got == ref, f"{got}")
    for word in ([(F(1), F(0), 0, "0")], [(F(1), F(0), 0, "0"), (F(1), F(0), 1, "0")]):
        got = trace_brute(word, 3, qr)
        print(f"     omega({[x[2] for x in word]}) = {got}")
    check("omega(sigma_0) == z_D", trace_brute([(F(1), F(0), 0, "0")], 3, qr)
          == qr ** 3 / (qr ** 2 + 1))

    print("3. transfer (product) evaluator vs brute force, exact")
    for q in (F(11, 10), F(2)):
        for Z, N, order in [(1, 0, None), (1, 1, None), (2, 0, None), (0, 2, None),
                            (2, 1, None), (1, 2, None), (1, 2, ['n', 'p', 'n'])]:
            A = Z + N
            for inter in (True, False):
                w = read_word(Z, N, q, include_inter=inter, ordering=order)
                tb = trace_brute(w, 3 * A, q)
                tt = trace_transfer(w, A, q)
                check(f"q={q} ({Z},{N}) order={order} inter={inter}",
                      tb == tt, f"tr_M = {tt}" if A <= 2 else "")
    print(f"\n{len(FAILED)} failed")
    return 1 if FAILED else 0


if __name__ == "__main__":
    sys.exit(main())
