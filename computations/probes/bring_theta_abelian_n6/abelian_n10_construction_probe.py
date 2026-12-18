#!/usr/bin/env python3
"""qou-60sp, P2: exact check of the n = 10 abelian construction.

Braids act on the free group F_n by the Artin representation, which is faithful,
so two braids are equal iff their automorphisms agree on every generator.
Words are tuples of non-zero ints; +i is x_i, -i its inverse. Exact; no floats.
"""
import json
import pathlib

N = 10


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


def sigma(i, e=1):
    """Artin automorphism of sigma_i^{e}, e = +-1, as dict gen -> word."""
    m = {j: (j,) for j in range(1, N + 1)}
    if e == 1:
        m[i] = (i, i + 1, -i)
        m[i + 1] = (i,)
    else:
        m[i] = (i + 1,)
        m[i + 1] = (-(i + 1), i, i + 1)
    return m


def apply(m, w):
    out = []
    for a in w:
        out.extend(m[a] if a > 0 else inv(m[-a]))
    return reduce(out)


def compose(word):
    """Braid word (list of +-i) -> automorphism, acting on the left like the
    product read left to right: (b1 b2)(x) = b1(b2(x)) convention irrelevant for
    equality tests as long as it is used consistently."""
    m = {j: (j,) for j in range(1, N + 1)}
    for g in word:
        s = sigma(abs(g), 1 if g > 0 else -1)
        m = {j: apply(m, s[j]) for j in m}
    return m


def binv(word):
    return [-g for g in reversed(word)]


def eq(w1, w2):
    return compose(w1) == compose(w2)


T = {i: [2 * i - 1, 2 * i - 1] for i in range(1, 6)}          # twist of tube i
C = {j: [2 * j, 2 * j - 1, 2 * j + 1, 2 * j] for j in range(1, 5)}  # cabled sigma_j
delta = [g for k in range(N - 1, 0, -1) for g in range(1, k + 1)]  # half twist
delta2 = delta + delta

res = {"n": N, "checks": {}}

# (i) twists commute
res["checks"]["twists_commute"] = all(
    eq(T[a] + T[b], T[b] + T[a]) for a in T for b in T)

# (ii) cabled generators permute the twists by transpositions
perm_ok = True
for j in C:
    for i in T:
        target = j + 1 if i == j else j if i == j + 1 else i
        if not eq(C[j] + T[i] + binv(C[j]), T[target]):
            perm_ok = False
res["checks"]["cabled_generators_permute_twists"] = perm_ok

# cabled generators satisfy the B5 relations (so they define B5 -> B10)
rel_ok = all(eq(C[j] + C[j + 1] + C[j], C[j + 1] + C[j] + C[j + 1]) for j in range(1, 4))
rel_ok &= all(eq(C[a] + C[b], C[b] + C[a]) for a in C for b in C if abs(a - b) > 1)
res["checks"]["cabled_generators_satisfy_braid_relations"] = rel_ok

# (iii) <T_i> meets Z(B10) = <Delta^2> trivially. Every T_i maps the subgroup
# <x_1, x_2> into itself (T_1 conjugates both by x1 x2; T_i, i > 1, fixes them),
# so every element of <T_i> maps x_1 into <x_1, x_2>. Delta^{2m} maps x_1 to
# P^m x_1 P^-m with P = x_1 ... x_10, whose reduced form contains x_3 for m != 0
# (checked for |m| <= 3; in general P^m is cyclically reduced and not a power of
# x_1, so the conjugate is reduced as written up to one cancellation).
sub12 = lambda w: all(abs(a) in (1, 2) for a in w)
res["checks"]["twists_preserve_<x1,x2>"] = all(
    sub12(compose(T[i])[1]) and sub12(compose(T[i])[2]) for i in T)
res["checks"]["delta2_central"] = all(eq(delta2 + [g], [g] + delta2) for g in range(1, N))
d2 = compose(delta2)
P = tuple(range(1, N + 1))
res["checks"]["delta2_is_conjugation_by_P"] = all(
    d2[j] == reduce(P + (j,) + inv(P)) for j in range(1, N + 1))
ok = True
for m in (1, 2, 3):
    Pm = P * m
    for w in (reduce(Pm + (1,) + inv(Pm)), reduce(inv(Pm) + (1,) + Pm)):
        ok &= not sub12(w)
res["checks"]["Delta^(2m)(x1) leaves <x1,x2>, 1<=|m|<=3"] = ok
res["all_pass"] = all(res["checks"].values())

out = pathlib.Path(__file__).with_suffix(".out.json")
out.write_text(json.dumps(res, indent=2) + "\n")
print(json.dumps(res, indent=2))
