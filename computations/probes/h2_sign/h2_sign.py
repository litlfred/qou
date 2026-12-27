"""Is the central block sign u = 1 - 2 e_(2,1) of H_3(q) conserved by the joining crossing in H_6(q)? Exact, q = 2."""
from fractions import Fraction as F
import itertools, json
q = F(2); h = q - 1 / q
def length(p): return sum(1 for i in range(len(p)) for j in range(i + 1, len(p)) if p[i] > p[j])
def rmul(x, i):  # x * T_i, positions i, i+1
    out = {}
    for w, c in x.items():
        ws = list(w); ws[i], ws[i + 1] = ws[i + 1], ws[i]; ws = tuple(ws)
        if length(ws) > length(w): out[ws] = out.get(ws, 0) + c
        else:
            out[ws] = out.get(ws, 0) + c; out[w] = out.get(w, 0) + h * c
    return {k: v for k, v in out.items() if v}
def lmul(i, x):  # T_i * x: act on values i+1, i+2 (1-based values i, i+1 in 0-based)
    out = {}
    for w, c in x.items():
        ws = tuple(i + 1 if v == i else i if v == i + 1 else v for v in w)
        if length(ws) > length(w): out[ws] = out.get(ws, 0) + c
        else:
            out[ws] = out.get(ws, 0) + c; out[w] = out.get(w, 0) + h * c
    return {k: v for k, v in out.items() if v}
def reduced_word(p):
    p = list(p); word = []
    while True:
        for i in range(len(p) - 1):
            if p[i] > p[i + 1]:
                p[i], p[i + 1] = p[i + 1], p[i]; word.append(i); break
        else: return word[::-1]
def T(w, n):
    x = {tuple(range(n)): F(1)}
    for i in reduced_word(w): x = rmul(x, i)
    return x
def add(*xs):
    out = {}
    for s, x in xs:
        for k, v in x.items(): out[k] = out.get(k, 0) + s * v
    return {k: v for k, v in out.items() if v}
def mul(x, y, n):
    out = {}
    for w, c in y.items():
        z = dict(x)
        for i in reduced_word(w): z = rmul(z, i)
        out = add((1, out), (c, z))
    return out
S3 = list(itertools.permutations(range(3)))
P = sum(q ** (2 * length(w)) for w in S3); Pm = sum(q ** (-2 * length(w)) for w in S3)
e3 = {}; e111 = {}
for w in S3:
    for k, v in T(w, 3).items():
        e3[k] = e3.get(k, 0) + q ** length(w) * v / P
        e111[k] = e111.get(k, 0) + (-q) ** (-length(w)) * v / Pm
one3 = {tuple(range(3)): F(1)}
e21 = add((1, one3), (-1, e3), (-1, e111))
# sanity: idempotent and central in H_3
assert mul(e21, e21, 3) == e21
for i in (0, 1): assert rmul(e21, i) == lmul(i, e21)
u = add((1, one3), (-2, e21))
assert mul(u, u, 3) == one3
# u (x) u in H_6: strands 0-2 and 3-5
uu = {}
for a, ca in u.items():
    for b, cb in u.items():
        uu[tuple(list(a) + [3 + v for v in b])] = uu.get(tuple(list(a) + [3 + v for v in b]), 0) + ca * cb
comm = add((1, rmul(uu, 2)), (-1, lmul(2, uu)))
swap = [2, 1, 3, 2]
x = dict(uu)
for i in swap: x = rmul(x, i)
y = dict(uu)
for i in reversed(swap): y = lmul(i, y)
comm2 = add((1, x), (-1, y))
res = {"q": "2", "e21_idempotent_central": True, "u_squared_is_one": True,
       "commutator_uu_T3_terms": len(comm), "commutator_uu_swapword_terms": len(comm2),
       "block_sign_conserved_by_crossing": len(comm) == 0}
print(res); json.dump(res, open("h2_sign_results.json", "w"), indent=1)
