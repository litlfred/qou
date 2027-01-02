"""Hurwitz B3 orbit of Bring's dessin monodromy triple (bean qou-dmkk). Exact, finite.

Bring's surface is the regular dessin of the (2,4,5) triangle group with group S5.
A monodromy triple is (g1, g2, g3) in S5 with g1 g2 g3 = 1, orders (2, 4, 5), generating S5.
B3 acts by Hurwitz moves (product convention: (p*q)(i) = p(q(i))):
  s0: (g1, g2, g3) -> (g1 g2 g1^-1, g1, g3)
  s1: (g1, g2, g3) -> (g1, g2 g3 g2^-1, g2)
These preserve the product and the multiset of cycle types, and satisfy the braid relation.
Exposition only (bean): no physics identification.
"""
import itertools, json, os
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped, WitnessBuilder as _WB  # noqa: E402,F401
from collections import Counter

N = 5
ID = tuple(range(N))


def mul(p, q):
    return tuple(p[q[i]] for i in range(N))


def inv(p):
    r = [0] * N
    for i, x in enumerate(p):
        r[x] = i
    return tuple(r)


def order(p):
    k, q = 1, p
    while q != ID:
        q = mul(q, p); k += 1
    return k


def cyc_type(p):
    seen, t = set(), []
    for i in range(N):
        if i in seen:
            continue
        j, l = i, 0
        while j not in seen:
            seen.add(j); j = p[j]; l += 1
        t.append(l)
    return tuple(sorted(t, reverse=True))


def generated(gs):
    S = {ID}; frontier = [ID]
    while frontier:
        new = []
        for x in frontier:
            for g in gs:
                y = mul(x, g)
                if y not in S:
                    S.add(y); new.append(y)
        frontier = new
    return len(S)


def s0(t):
    g1, g2, g3 = t
    return (mul(mul(g1, g2), inv(g1)), g1, g3)


def s1(t):
    g1, g2, g3 = t
    return (g1, mul(mul(g2, g3), inv(g2)), g2)


def s0i(t):
    g1, g2, g3 = t
    return (g2, mul(mul(inv(g2), g1), g2), g3)


def s1i(t):
    g1, g2, g3 = t
    return (g1, g3, mul(mul(inv(g3), g2), g3))


MOVES = {"s0": s0, "s1": s1, "s0^-1": s0i, "s1^-1": s1i}


def apply_word(word, t):
    """word: list of move names, applied left to right (first letter first)."""
    for w in word:
        t = MOVES[w](t)
    return t


perms = list(itertools.permutations(range(N)))
triples = []
for g1 in perms:
    if order(g1) != 2:
        continue
    for g2 in perms:
        if order(g2) != 4:
            continue
        g3 = inv(mul(g1, g2))
        if order(g3) == 5 and generated([g1, g2]) == 120:
            triples.append((g1, g2, g3))

# Hurwitz orbits on all triples with cycle types in some order (the moves permute positions)
types = Counter(tuple(cyc_type(g) for g in t) for t in triples)
start = triples[0]
orbit = {start}; frontier = [start]
while frontier:
    new = []
    for t in frontier:
        for f in MOVES.values():
            u = f(t)
            if u not in orbit:
                orbit.add(u); new.append(u)
    frontier = new

pos_types = Counter(tuple(order(g) for g in t) for t in orbit)
# braid relation check on the orbit
br = all(apply_word(["s0", "s1", "s0"], t) == apply_word(["s1", "s0", "s1"], t) for t in orbit)
# words of the corpus (read left to right)
words = {
    "e = s0 s1 s0": ["s0", "s1", "s0"],
    "mu = s0^4 s1^-1": ["s0"] * 4 + ["s1^-1"],
    "tau candidate s0^6 s1^-1": ["s0"] * 6 + ["s1^-1"],
    "(s0 s1)^3 (full twist)": ["s0", "s1"] * 3,
}
res = {}
olist = sorted(orbit)
idx = {t: i for i, t in enumerate(olist)}
for name, w in words.items():
    perm = [idx[apply_word(w, t)] for t in olist]
    # cycle type of the induced permutation of the orbit
    seen, ct = set(), Counter()
    for i in range(len(perm)):
        if i in seen:
            continue
        j, l = i, 0
        while j not in seen:
            seen.add(j); j = perm[j]; l += 1
        ct[l] += 1
    fixed = sum(1 for i, j in enumerate(perm) if i == j)
    res[name] = {"cycle_type": dict(sorted(ct.items())), "fixed": fixed}

# orbits modulo simultaneous conjugation (Nielsen classes)
def conj_class_key(t):
    return min(tuple(mul(mul(h, g), inv(h)) for g in t) for h in perms)
nielsen = len({conj_class_key(t) for t in orbit})

out = {
    "generating (2,4,5) triples in S5 (position order 2,4,5)": len(triples),
    "orbit size": len(orbit),
    "orbit position-order patterns": {str(k): v for k, v in pos_types.items()},
    "braid relation holds on orbit": br,
    "orbit modulo simultaneous conjugation": nielsen,
    "words": res,
}
W = _WB.stamp_staleness_metadata(q0_stamped(out, "independent", "finite permutation-group computation on Bring's dessin (S5 monodromy); no q is involved"), script_path=__file__, engine=None, q0_anchor=False)
print(json.dumps(W, indent=1, default=_mpfj))
_awj(os.path.join(os.path.dirname(os.path.abspath(__file__)), "hurwitz.witness.json"), W, indent=1)
