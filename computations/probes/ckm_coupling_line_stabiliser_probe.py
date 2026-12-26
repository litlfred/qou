#!/usr/bin/env python3
"""Which symmetry-breaking data can mark the CKM coupling line (bean qou-juqp)?

Setting (conj:ckm-three-plus-one-lines). A face rotation C5 of Bring's curve
splits H^{1,0} into four eigenlines, charges 1..4 in Z/5. The normaliser
N_{S5}(C5) = F20 acts on the lines through Aut(Z/5) = (Z/5)^x, simply
transitively. A rule that marks one line and is equivariant under a group H
of symmetries kept by the model exists only if H ∩ N(C5) acts trivially on
the lines (the marked line must be fixed by its own stabiliser).

Preregistered prediction (stated before the first run, 2026-12-19):
  3+2 split of the five points (colour triple, unordered weak pair):
      H ∩ N(C5) = {1, tau}, tau acting by -1, for every C5 and every split.
  4+1 split: H ∩ N(C5) = C4 acting by every unit.
  labelled weak pair (colour S3 only): H ∩ N(C5) trivial.

Exact integer arithmetic only (permutations of five points); no floats.
"""
from itertools import permutations, combinations
from collections import Counter

PTS = range(5)
PERMS = list(permutations(PTS))
ID = tuple(PTS)


def comp(a, b):
    return tuple(a[b[i]] for i in PTS)


def inv(a):
    out = [0] * 5
    for i, ai in enumerate(a):
        out[ai] = i
    return tuple(out)


def generated(g):
    s, x = {ID}, g
    while x != ID:
        s.add(x)
        x = comp(g, x)
    return frozenset(s)


C5S = {generated(p) for p in PERMS if len(generated(p)) == 5}


def normaliser(C):
    return [g for g in PERMS
            if frozenset(comp(comp(g, h), inv(g)) for h in C) == C]


def unit(g, C):
    """k in (Z/5)^x with g r g^-1 = r^k for a generator r of C."""
    r = next(h for h in C if h != ID)
    target, x = comp(comp(g, r), inv(g)), r
    for k in range(1, 5):
        if x == target:
            return k
        x = comp(x, r)
    raise ValueError("g does not normalise C")


def table(stabilisers):
    out = Counter()
    for H in stabilisers:
        for C in C5S:
            ks = frozenset(unit(g, C) for g in normaliser(C) if g in H)
            out[tuple(sorted(ks))] += 1
    return out


def main():
    assert len(C5S) == 6
    split32 = [frozenset(p for p in PERMS if {p[i] for i in b} == set(b))
               for b in combinations(PTS, 3)]
    split41 = [frozenset(p for p in PERMS if p[e] == e) for e in PTS]
    labelled = [frozenset(p for p in PERMS if p[a] == a and p[b] == b)
                for a in PTS for b in PTS if a != b]
    a5 = [frozenset(p for p in PERMS
                    if sum(p[j] > p[i] for i in PTS for j in range(i)) % 2 == 0)]
    rows = {
        "3+2 split (unordered weak pair)": table(split32),
        "4+1 split": table(split41),
        "labelled weak pair (S3 x 1)": table(labelled),
        "A5 (odd permutations broken)": table(a5),
    }
    for name, t in rows.items():
        print(f"{name:34s} units acting on the lines: {dict(t)}")
    checks = [
        rows["3+2 split (unordered weak pair)"] == Counter({(1, 4): 60}),
        rows["4+1 split"] == Counter({(1, 2, 3, 4): 30}),
        rows["labelled weak pair (S3 x 1)"] == Counter({(1,): 120}),
        rows["A5 (odd permutations broken)"] == Counter({(1, 4): 6}),
    ]
    print(f"{sum(checks)}/{len(checks)} preregistered checks pass")
    return 0 if all(checks) else 1


if __name__ == "__main__":
    raise SystemExit(main())
