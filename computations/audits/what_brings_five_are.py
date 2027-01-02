"""Checks for docs/audits/2027-01-02-what-brings-five-are.md. Exact, no measured value."""
from itertools import combinations, permutations
from math import factorial, prod

# 1. Genus of a smooth curve cut out in P^(N-1) by one equation of each given degree
def genus(N, degrees):
    assert len(degrees) == N - 2
    return 1 + prod(degrees) * (sum(degrees) - N) // 2


for N in range(3, 8):
    g = genus(N, range(1, N - 1))
    assert 2 * g + 1 == 3 + factorial(N - 2) * ((N - 2) * (N - 1) // 2 - N)
    print("N =", N, " degrees 1 to N-2: genus", g)
print("five values, smooth curve of degrees 1, 1, 2 and 1, 2, 3:", genus(5, (1, 1, 2)), genus(5, (1, 2, 3)))

# 2. Bring's surface divided by a group H of permutations: genus from the covers with orders 2, 4, 5
S5 = list(permutations(range(5)))
mul = lambda a, b: tuple(a[x] for x in b)
E = tuple(range(5))


def order(g):
    k, h = 1, g
    while h != E:
        h, k = mul(h, g), k + 1
    return k


def closure(gens):
    seen, todo = {E}, [E]
    while todo:
        x = todo.pop()
        for s in gens:
            y = mul(x, s)
            if y not in seen:
                seen.add(y)
                todo.append(y)
    return seen


a, b = next((a, b) for a in S5 for b in S5 if order(a) == 2 and order(b) == 4
            and order(mul(a, b)) == 5 and len(closure((a, b))) == 120)


def quotient_genus(H):
    cosets = {frozenset(mul(h, g) for h in H) for g in S5}
    def cycles(s):
        left, n = set(cosets), 0
        while left:
            c = x = left.pop()
            n += 1
            while True:
                x = frozenset(mul(y, s) for y in x)
                if x == c:
                    break
                left.discard(x)
        return n
    chi = sum(cycles(s) for s in (a, b, mul(a, b))) - len(cosets)
    return (2 - chi) // 2


inside_V = [g for g in S5 if g[2:] == (2, 3, 4)]
inside_W = [g for g in S5 if g[:2] == (0, 1)]
both = [g for g in S5 if {g[0], g[1]} == {0, 1}]
result = {name: quotient_genus(H) for name, H in
          (("nothing forgotten", [E]), ("order in V forgotten", inside_V),
           ("order in W forgotten", inside_W), ("both forgotten", both))}
print(result)
assert result["nothing forgotten"] == 4 and result["both forgotten"] == 0

# 3. Weighted sums: singular only if some weights have the sum zero. Check over F_p, p = 1021: count the
#    singular points of sum w x = sum w x^2 = sum w x^3 = 0 for some weights.
p = 1021
cube = lambda w, x, k: sum(c * y ** k for c, y in zip(w, x)) % p


def singular(w):
    """Singular points have at most two different values: 0, 1 or t, 1 up to a factor."""
    bad = []
    for t in range(p):
        for r in range(1, 6):
            for ones in combinations(range(5), r):
                x = [1 if i in ones else t for i in range(5)]
                if all(cube(w, x, k) == 0 for k in (1, 2, 3)):
                    bad.append(tuple(x))
    return sorted(set(bad))


def zero_sum(w):
    return any(sum(w[i] for i in s) % p == 0 for r in range(1, 6) for s in combinations(range(5), r))


q = 3
qi = pow(q, -1, p)
cases = {"equal": (1, 1, 1, 1, 1), "V once, W twice": (1, 1, 2, 2, 2),
         "cap weights of V and W": (q, qi, q * q % p, 1, qi * qi % p), "V against W": (3, 3, p - 2, p - 2, p - 2),
         "one pair cancels": (1, p - 1, 1, 1, 1)}
for name, w in cases.items():
    print(name, w, "singular points:", len(singular(w)), " some sum is zero:", zero_sum(w))
    assert bool(singular(w)) == zero_sum(w)

# 4. The clock at a fifth of a turn, in the field with p elements (5 divides p - 1)
z = next(x for x in (pow(c, (p - 1) // 5, p) for c in range(2, p)) if x != 1)
tick = [pow(z, k, p) for k in range(5)]
assert [sum(pow(x, k, p) for x in tick) % p for k in range(1, 6)] == [0, 0, 0, 0, 5]
assert prod(tick) % p == 1 and sum(tick[:2]) % p == -sum(tick[2:]) % p != 0
print("all checks pass")
