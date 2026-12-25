#!/usr/bin/env python3
"""qou-qqm4 addendum C (PREREGISTRATION-all-A.md): c2 of the trace difference vanishes on every
split word for every A, Z, N and every set of gamma-gamma bonds joining different nucleons.

Exact: permutations, cycle counts and Fractions only. Run:
    python3 computations/probes/qqm4_gg_c2/all_a_shadow_probe.py
Output: all-a-shadow.json beside this file.
"""
import itertools
import json
import random
from fractions import Fraction as Fr
from pathlib import Path

HERE = Path(__file__).resolve().parent
Z1 = Fr(1, 2)  # convention D at q = 1: z = 1/(1 + 1)


def cyc(p):
    seen, c = [False] * len(p), 0
    for i in range(len(p)):
        if not seen[i]:
            c += 1
            j = i
            while not seen[j]:
                seen[j] = True
                j = p[j]
    return c


def comp(p, q):
    """p after q."""
    return tuple(p[q[i]] for i in range(len(p)))


def tr1(p):
    return Z1 ** (len(p) - cyc(p))


def three_cycle(n, x, y, z):
    p = list(range(n))
    p[x], p[y], p[z] = y, z, x
    return tuple(p)


S3 = list(itertools.permutations(range(3)))


def split(ps):
    return tuple(3 * k + x for k, pk in enumerate(ps) for x in pk)


def pattern(x, y, z):
    b = [x // 3, y // 3, z // 3]
    return tuple(sorted(b.count(k) for k in set(b)))


def shadow_c2(Y, c):
    """4 (tr1(Y c^-1) - tr1(Y c)); c^-1 written as the reversed 3-cycle."""
    n = len(Y)
    ci = tuple(sorted(range(n), key=lambda i: c[i]))  # inverse permutation
    return 4 * (tr1(comp(Y, ci)) - tr1(comp(Y, c)))


out = {}
for A in (2, 3):
    n = 3 * A
    Ys = [split(ps) for ps in itertools.product(S3, repeat=A)]
    by_pat = {}
    for x, y, z in itertools.combinations(range(n), 3):
        for c in (three_cycle(n, x, y, z), three_cycle(n, x, z, y)):
            pat = pattern(x, y, z)
            ok = all(cyc(comp(Y, c)) == cyc(comp(Y, tuple(sorted(range(n), key=lambda i: c[i])))) for Y in Ys)
            d = by_pat.setdefault(str(pat), {"cycles": 0, "all_equal": True})
            d["cycles"] += 1
            d["all_equal"] &= ok
    out[f"A{A}"] = {"split_words": len(Ys), "by_support_pattern": by_pat}

# C1, C2, C3
c1 = all(v["all_equal"] for k, v in out["A2"]["by_support_pattern"].items() if k != "(3,)")
c2 = all(v["all_equal"] for k, v in out["A3"]["by_support_pattern"].items() if k != "(3,)")
c3 = (not out["A2"]["by_support_pattern"]["(3,)"]["all_equal"]) and (not out["A3"]["by_support_pattern"]["(3,)"]["all_equal"])

# C4: the A = 2 junction bond V(2)^3 has c = (2 3 4) in one orientation; reproduce run3's values
t = lambda i: tuple(i + 1 if k == i else i if k == i + 1 else k for k in range(6))  # noqa: E731
e6 = tuple(range(6))
c_bond = comp(t(2), t(3))  # s2 s3 (q = 1 image of sigma2 sigma3), a 3-cycle on {2,3,4}
words = {"s2s3": comp(t(2), t(3)), "s3s2": comp(t(3), t(2)), "s1s2s3": comp(t(1), comp(t(2), t(3)))}
# trace_diff_bond: c2 = 4 (tr1(Y ba) - tr1(Y ab)), a = s2, b = s3
ab, ba = comp(t(2), t(3)), comp(t(3), t(2))
c2_of = lambda Y: 4 * (tr1(comp(Y, ba)) - tr1(comp(Y, ab)))  # noqa: E731
c4_vals = {k: str(c2_of(Y)) for k, Y in words.items()}
split_zero = all(c2_of(split(ps)) == 0 for ps in itertools.product(S3, repeat=2))
c4 = c4_vals == {"s2s3": "3", "s3s2": "-3", "s1s2s3": "3/2"} and split_zero

# C5: reduction tested at A = 4 on a seeded sample
rng = random.Random(20261215)
n4, bad, tested = 12, 0, 0
while tested < 2000:
    x, y, z = rng.sample(range(n4), 3)
    if pattern(x, y, z) == (3,):
        continue
    Y = split([rng.choice(S3) for _ in range(4)])
    c = three_cycle(n4, x, y, z)
    ci = tuple(sorted(range(n4), key=lambda i: c[i]))
    bad += cyc(comp(Y, c)) != cyc(comp(Y, ci))
    tested += 1
c5 = bad == 0

out["checks"] = {"C1_A2_exhaustive": c1, "C2_A3_exhaustive": c2, "C3_inside_one_nucleon_fails": c3,
                 "C4_matches_H6_run3": c4, "C4_values": c4_vals, "C5_A4_sample_2000": c5}
(HERE / "all-a-shadow.json").write_text(json.dumps(out, indent=1))
print(json.dumps(out, indent=1))
assert c1 and c2 and c3 and c4 and c5
