#!/usr/bin/env python3
"""qou-60sp, Addendum 1: S5-equivariant abelian images and A5 rank-8 images.

Part A: exact character checks over every subgroup of S5 (and of A5).
Part B: the n = 15 construction, checked on the faithful Artin action of B_15.
Exact integers and fractions only.
"""
import itertools
import json
import pathlib
from fractions import Fraction

# ---------------- Part A: subgroups of S5 ----------------
PTS = range(5)
S5 = list(itertools.permutations(PTS))
E = tuple(PTS)


def mul(a, b):  # (a*b)(x) = a(b(x))
    return tuple(a[b[x]] for x in PTS)


def sgn(p):
    s, seen = 1, set()
    for i in PTS:
        if i in seen:
            continue
        j, L = i, 0
        while j not in seen:
            seen.add(j); j = p[j]; L += 1
        s *= (-1) ** (L - 1)
    return s


def fix(p):
    return sum(1 for x in PTS if p[x] == x)


def closure(gens):
    G = {E}
    frontier = [E]
    while frontier:
        new = []
        for g in frontier:
            for h in gens:
                k = mul(g, h)
                if k not in G:
                    G.add(k); new.append(k)
        frontier = new
    return frozenset(G)


subs = set()
for a in S5:
    for b in S5:
        subs.add(closure([a, b]))
subs = sorted(subs, key=len)
A5 = frozenset(p for p in S5 if sgn(p) == 1)


def linear_chars(H):
    """All homomorphisms H -> {+1,-1}, as dicts; from index-2 subgroups of H."""
    chars = [{h: 1 for h in H}]
    for K in subs:
        if 2 * len(K) == len(H) and K <= H:
            chars.append({h: (1 if h in K else -1) for h in H})
    return chars


def mult(chi, psi, H):
    return Fraction(sum(chi(h) * psi[h] for h in H), len(H))


chi_21111 = lambda g: sgn(g) * (fix(g) - 1)   # (2,1^3) of S5
chi_V4 = lambda g: fix(g) - 1                 # V4 of A5

res = {"n_subgroups_S5": len(subs), "S1_index_le_7": [], "A5_index_le_7": []}
s1_ok = True
for H in subs:
    idx = 120 // len(H)
    if idx <= 7:
        triv = mult(chi_21111, {h: 1 for h in H}, H)
        lin = [str(mult(chi_21111, psi, H)) for psi in linear_chars(H)]
        res["S1_index_le_7"].append({"order": len(H), "index": idx,
                                      "mult_trivial": str(triv), "mult_linear": lin})
        s1_ok &= (triv == 0)
res["checks"] = {"S1_no_fixed_vector_index_le_7": s1_ok}

a5_ok = True
for H in subs:
    if H <= A5 and len(H) < 60 and 60 // len(H) <= 7:
        ms = [mult(chi_V4, psi, H) for psi in linear_chars(H)]
        res["A5_index_le_7"].append({"order": len(H), "index": 60 // len(H),
                                      "mult_linear": [str(m) for m in ms]})
        a5_ok &= max(ms) <= 1
res["checks"]["A1_each_small_orbit_at_most_one_V4"] = a5_ok

# ---------------- Part B: n = 15 on F_15 ----------------
N = 15


def reduce(w):
    out = []
    for a in w:
        if out and out[-1] == -a:
            out.pop()
        else:
            out.append(a)
    return tuple(out)


def inv(w):
    return tuple(-a for a in reversed(w))


def sigma(i, e):
    m = {j: (j,) for j in range(1, N + 1)}
    if e == 1:
        m[i] = (i, i + 1, -i); m[i + 1] = (i,)
    else:
        m[i] = (i + 1,); m[i + 1] = (-(i + 1), i, i + 1)
    return m


def apply(m, w):
    out = []
    for a in w:
        out.extend(m[a] if a > 0 else inv(m[-a]))
    return reduce(out)


def compose(word):
    m = {j: (j,) for j in range(1, N + 1)}
    for g in word:
        s = sigma(abs(g), 1 if g > 0 else -1)
        m = {j: apply(m, s[j]) for j in m}
    return m


binv = lambda w: [-g for g in reversed(w)]
eq = lambda a, b: compose(a) == compose(b)

base = lambda i: 3 * (i - 1)                     # tube i = strands base+1..base+3
PHI = {i: [base(i) + 1, -(base(i) + 2)] for i in range(1, 6)}
HALF = {i: [base(i) + 1, base(i) + 2, base(i) + 1] for i in range(1, 6)}
TW = {i: HALF[i] + HALF[i] for i in range(1, 6)}   # tube full twist


def cable(j):  # 3-cable of sigma_j: tube j crosses tube j+1
    o = base(j)
    w = []
    for r in range(3):
        w += [o + 3 + r - k for k in range(3)]
    return w


LIFT = {j: cable(j) + sum((HALF[i] for i in range(1, 6)), []) for j in range(1, 5)}
s = lambda j, i: j + 1 if i == j else j if i == j + 1 else i

c = res["checks"]
c["phi_commute"] = all(eq(PHI[a] + PHI[b], PHI[b] + PHI[a]) for a in PHI for b in PHI)
c["phi_commute_with_tube_twists"] = all(
    eq(PHI[a] + TW[b], TW[b] + PHI[a]) for a in PHI for b in TW)
c["lift_inverts_and_permutes_phi"] = all(
    eq(LIFT[j] + PHI[i] + binv(LIFT[j]), binv(PHI[s(j, i)])) for j in LIFT for i in PHI)
c["lift_permutes_tube_twists"] = all(
    eq(LIFT[j] + TW[i] + binv(LIFT[j]), TW[s(j, i)]) for j in LIFT for i in TW)
c["half_twist_inverts_phi_in_B3"] = eq(HALF[1] + PHI[1] + binv(HALF[1]), binv(PHI[1]))
# G ∩ Z = 1: every phi_i and tube twist maps x1 into <x1,x2,x3>; Delta^{2m}(x1) does not.
sub = lambda w: all(abs(a) <= 3 for a in w)
c["generators_preserve_<x1,x2,x3>"] = all(
    all(sub(compose(W)[k]) for k in (1, 2, 3)) for W in list(PHI.values()) + list(TW.values()))
P = tuple(range(1, N + 1))
ok = True
for m in (1, 2, 3):
    for w in (reduce(P * m + (1,) + inv(P * m)), reduce(inv(P * m) + (1,) + P * m)):
        ok &= not sub(w)
c["Delta^(2m)(x1) leaves <x1,x2,x3>, 1<=|m|<=3"] = ok
delta = [g for k in range(N - 1, 0, -1) for g in range(1, k + 1)]
c["Delta2_is_conjugation_by_P"] = all(
    compose(delta + delta)[j] == reduce(P + (j,) + inv(P)) for j in range(1, N + 1))
res["all_pass"] = all(c.values())

out = pathlib.Path(__file__).with_suffix(".out.json")
out.write_text(json.dumps(res, indent=2) + "\n")
print(json.dumps(res, indent=2))
