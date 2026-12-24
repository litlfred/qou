#!/usr/bin/env python3
"""Bond letters against corpus principles (preregistration.md, committed first).

Part 1: reading 3 (every two-row level character of F·X >= 0), exact over Q(q) with
        ../bond_word_options/hecke_exact.py, evaluated at the proton pin and at q = 1.
Part 2: the isospin channel sign at q = 1 for every word of the gg_enum alphabet
        ({V(1), V(2)}, 1..6 vertices) and for the swap; exact Fractions, classical spin.
No measured value enters any computed quantity.
"""
from __future__ import annotations

import itertools
import json
import sys
from fractions import Fraction as Fr
from pathlib import Path

import mpmath as mp
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import atomic_write_json
from sympy import lambdify, symbols

set_compute_dps(max(50, mp.mp.dps))

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "bond_word_options"))
sys.path.insert(0, str(HERE.parents[1] / "substrate"))
from hecke_exact import P, Rep, V  # noqa: E402
from q_parameter import Q_MP  # noqa: E402

Q0 = +Q_MP
qs = symbols("q")
N = 6
DIM = 2 ** N


# ---------------- Part 1: reading 3 ----------------
def reading3(R, F, word):
    _, chi = R.evaluate(F + word)
    vals0, vals1 = [], []
    for m in chi:
        for r, c in enumerate(chi[m]):
            e = c.as_expr()
            vals0.append((lambdify(qs, e, "mpmath")(Q0), m, (m - r, r)))
            vals1.append((e.subs(qs, 1), m, (m - r, r)))
    m0 = min(vals0, key=lambda t: t[0])
    m1 = min(vals1, key=lambda t: t[0])
    return m0, m1


# ---------------- Part 2: classical isospin channels at q = 1 ----------------
def bit(i, s):
    return (i >> (N - 1 - s)) & 1


def swap_index(i, s):
    a, b = bit(i, s), bit(i, s + 1)
    if a == b:
        return i
    return i ^ (1 << (N - 1 - s)) ^ (1 << (N - 2 - s))


def matmul(A, B):
    n = len(A)
    Bt = list(zip(*B))
    return [[sum(A[i][k] * Bt[j][k] for k in range(n) if A[i][k]) for j in range(n)] for i in range(n)]


def eye():
    return [[Fr(int(i == j)) for j in range(DIM)] for i in range(DIM)]


def casimir(strands):
    """S^2 = 3n/4 + sum_{a<b} (2 P_ab - 1)/2 on the given strands (classical)."""
    C = [[Fr(0)] * DIM for _ in range(DIM)]
    n = len(strands)
    for i in range(DIM):
        C[i][i] += Fr(3 * n, 4)
    for a, b in itertools.combinations(strands, 2):
        for i in range(DIM):
            j = i
            ba, bb = bit(i, a), bit(i, b)
            if ba != bb:
                j = i ^ (1 << (N - 1 - a)) ^ (1 << (N - 1 - b))
            C[j][i] += Fr(1)
            C[i][i] -= Fr(1, 2)
    return C


def projector(C, j, others):
    Pm = eye()
    for k in others:
        M = [[C[r][c] - (Fr(k * (k + 1)) if r == c else 0) for c in range(DIM)] for r in range(DIM)]
        Pm = matmul(Pm, M)
        d = Fr(j * (j + 1)) - Fr(k * (k + 1))
        Pm = [[x / d for x in row] for row in Pm]
    return Pm


def word_perm(gens):
    """index map of the q = 1 operator of the word (generators s, applied left to right as a product)."""
    def act(i):
        for s in reversed(gens):
            i = swap_index(i, s)
        return i
    return [act(i) for i in range(DIM)]


def channel_ratio(M, perm):
    # tr(M W) with W e_i = e_{perm[i]}: sum_i M[i][perm[i]]
    num = sum(M[i][perm[i]] for i in range(DIM))
    den = sum(M[i][i] for i in range(DIM))
    return num / den


def main() -> int:
    out: dict = {"q0": mp.nstr(Q0, 40)}
    checks = []
    # Part 1
    R = Rep(6)
    F = V(0) * 3 + V(3) * 3
    letters1 = {"swap s2": [P(2)], "V(2)^3": V(2) * 3,
                "B10": V(1) + V(2) * 2 + V(1) + V(2) * 2,
                "B10 reverse": V(2) * 2 + V(1) + V(2) * 2 + V(1)}
    for k in range(1, 7):
        letters1[f"V(2)^{k}"] = V(2) * k
    r3 = {}
    for name, w in letters1.items():
        m0, m1 = reading3(R, F, w)
        r3[name] = {"min_char_q0": mp.nstr(m0[0], 15), "at_q0": [m0[1], list(m0[2])],
                    "pass_q0": bool(m0[0] >= -mp.mpf(10) ** -40),
                    "min_char_q1": str(m1[0]), "pass_q1": bool(m1[0] >= 0)}
        print("reading 3", name, r3[name], flush=True)
    out["reading3"] = r3
    checks.append(("P1 swap s2 passes reading 3 at q0", r3["swap s2"]["pass_q0"]))
    passers = [k for k in range(1, 7) if r3[f"V(2)^{k}"]["pass_q0"]]
    checks.append(("P2 V(2)^k passers at q0 are exactly {3, 6}", passers == [3, 6]))
    out["V2k_passers_q0"] = passers

    # Part 2
    PA = projector(casimir([0, 1, 2]), Fr(1, 2), [Fr(3, 2)])
    PB = projector(casimir([3, 4, 5]), Fr(1, 2), [Fr(3, 2)])
    Ct = casimir(list(range(6)))
    AB = matmul(PA, PB)
    M = {T: matmul(projector(Ct, Fr(T), [Fr(t) for t in range(4) if t != T]), AB) for T in (0, 1)}
    def gens_of(vertices):
        g = []
        for s in vertices:
            g += [s, s + 1]  # V(s) = sigma_s sigma_{s+1}^{-1}; at q = 1 both letters are swaps
        return g
    sw = word_perm([2])
    rs = {T: channel_ratio(M[T], sw) for T in (0, 1)}
    checks.append(("calibration: swap r0 = 1/3, r1 = 5/9", rs[0] == Fr(1, 3) and rs[1] == Fr(5, 9)))
    b10 = word_perm(gens_of([1, 2, 2, 1, 2, 2]))
    rb = {T: channel_ratio(M[T], b10) for T in (0, 1)}
    checks.append(("calibration: B10 r0 = -1/6, r1 = 1/18", rb[0] == Fr(-1, 6) and rb[1] == Fr(1, 18)))
    enum, wrong, trivial = [], [], 0
    for L in range(1, 7):
        for w in itertools.product([1, 2], repeat=L):
            p = word_perm(gens_of(list(w)))
            r = {T: channel_ratio(M[T], p) for T in (0, 1)}
            ident = p == list(range(DIM))
            sign = (r[1] > r[0]) - (r[1] < r[0])  # +1 = T = 0 binds more (physical)
            if ident:
                trivial += 1
            elif sign <= 0:
                wrong.append(("".join(map(str, w)), str(r[0]), str(r[1])))
            enum.append({"word": "".join(map(str, w)), "identity_at_q1": ident,
                         "r0": str(r[0]), "r1": str(r[1]), "sign": sign})
    out["enum_q1"] = {"words": len(enum), "identity_at_q1": trivial, "nontrivial_not_physical": wrong}
    print("enum:", len(enum), "words;", trivial, "identity at q=1; non-trivial without physical sign:", wrong)
    checks.append(("P3 (as preregistered, strict) every non-trivial gg_enum word has the physical sign at q = 1", not wrong))
    # group level: distinct q = 1 permutations of the alphabet, with cycle type on strands 1..4
    distinct = {}
    for L in range(0, 7):
        for w in itertools.product([1, 2], repeat=L):
            p = tuple(word_perm(gens_of(list(w))))
            if p not in distinct:
                distinct[p] = "".join(map(str, w)) or "(empty)"
    grp = []
    for p, w in distinct.items():
        r = {T: channel_ratio(M[T], list(p)) for T in (0, 1)}
        grp.append({"shortest_word": w, "r0": str(r[0]), "r1": str(r[1]),
                    "sign": (r[1] > r[0]) - (r[1] < r[0])})
    out["gamma_gamma_group_q1"] = grp
    print("distinct q=1 elements of the alphabet:", len(grp))
    for g in grp:
        print("  ", g)
    checks.append(("P3' the alphabet's q = 1 group has 12 elements (A4 on strands 1-4)", len(grp) == 12))
    checks.append(("P3' no element of that group has the wrong sign (r0 > r1)", all(g["sign"] >= 0 for g in grp)))
    # contrast: all of S6
    s6_wrong = 0
    for perm in itertools.permutations(range(6)):
        def act(i, perm=perm):
            nb = [0] * 6
            for st in range(6):
                nb[perm[st]] = bit(i, st)
            return sum(b << (5 - st) for st, b in enumerate(nb))
        pm = [act(i) for i in range(DIM)]
        if channel_ratio(M[0], pm) > channel_ratio(M[1], pm):
            s6_wrong += 1
    out["S6_wrong_sign_count"] = s6_wrong
    print("S6 permutations with r0 > r1:", s6_wrong, "of 720")
    checks.append(("contrast: some S6 permutations have the wrong sign", s6_wrong > 0))
    atomic_write_json(HERE / "bond-letter-comparison.result.json",
                      {**out, "enum_rows": enum, "checks": [[n, bool(ok)] for n, ok in checks]}, indent=1)
    for n, ok in checks:
        print(("PASS " if ok else "FAIL ") + n)
    return 0


if __name__ == "__main__":
    sys.exit(main())
