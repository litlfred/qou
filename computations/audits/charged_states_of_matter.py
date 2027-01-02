"""Does [9][10] count the charged states of matter?  Exact, integers only.

Laurent polynomials in q are dictionaries exponent -> coefficient.
Note: docs/audits/2027-01-02-charged-states-of-matter.md
"""
from collections import Counter
from itertools import combinations, product


def clean(a):
    return {k: v for k, v in a.items() if v}


def mul(*fs):
    out = {0: 1}
    for f in fs:
        new = Counter()
        for (a, x), (b, y) in product(out.items(), f.items()):
            new[a + b] += x * y
        out = clean(new)
    return out


def add(*fs):
    out = Counter()
    for f in fs:
        for k, v in f.items():
            out[k] += v
    return clean(out)


def sh(k, f):
    return {a + k: v for a, v in f.items()}


def br(n, step=1):
    """[n] in q^step"""
    return dict(Counter(step * (n - 1 - 2 * i) for i in range(n)))


def size(f):
    return sum(f.values())


def exterior(letters, k):
    return dict(Counter(sum(c) for c in combinations(letters, k)))


TARGET = mul(br(9), br(10))

# 1. one generation, line weight q^(k 6Y)


def generation(k):
    return add(sh(k, mul(br(3), br(2))), sh(-4 * k, br(3)), sh(2 * k, br(3)), sh(-3 * k, br(2)), {6 * k: 1})


assert generation(1) == mul(br(3), br(5)) == generation(-1)
# exponents doubled, so that half steps are allowed: [n] in q^(s/2)
double = lambda f: {2 * k: v for k, v in f.items()}


def half(n, s):
    return dict(Counter(s * (n - 1 - 2 * i) for i in range(n)))


products = {}
for a, b in ((1, 15), (3, 5)):
    for s, t in product(range(1, 17), repeat=2):
        products.setdefault(tuple(sorted(mul(half(a, s), half(b, t)).items())), (a, s / 2, b, t / 2))
hit = {k: products[tuple(sorted(double(generation(k)).items()))] for k in range(-8, 9)
       if tuple(sorted(double(generation(k)).items())) in products}
print("line weight q^(6kY), k = -8..8, that give [a]_(q^s)[b]_(q^t), as k: (a, s, b, t):", hit)
assert hit == {-1: (3, 1, 5, 1), 0: (3, .5, 5, .5), 1: (3, 1, 5, 1)}
print("k = 0:", dict(sorted(generation(0).items())))

# 2. general degrees: with the charges of S1 the letters of W and V make one string
for d in range(1, 8):
    for e in range(1, 8):
        assert add(sh(e, br(d)), sh(-d, br(e))) == br(d + e)
# the even part without the neutral state, for n letters in one string
print("n letters: charged even states, and the factorisation in q-integers of step one, if any")
for n in range(2, 10):
    letters = [n - 1 - 2 * i for i in range(n)]
    even = add(*[exterior(letters, k) for k in range(2, n + 1, 2)])
    N = size(even)
    f = [(a, N // a) for a in range(1, N + 1) if N % a == 0 and a <= N // a and mul(br(a), br(N // a)) == even]
    print("  ", n, N, f)
# matter and antimatter have the same character, without any shift
letters = [4, 2, 0, -2, -4]
ev = add(*[exterior(letters, k) for k in (0, 2, 4)])
od = add(*[exterior(letters, k) for k in (1, 3, 5)])
assert ev == od == add({0: 1}, mul(br(3), br(5)))

# 3. the steps
for a, b in product(range(1, 9), repeat=2):
    assert br(a * b) == mul(br(a), br(b, a))
steps = [(s, t) for s in range(13) for t in range(13)
         if mul(br(3), br(5), {s: 1, 0: 1, -s: 1} if s else {0: 3}, {t: 1, -t: 1} if t else {0: 2}) == TARGET]
print("steps that give [9][10]:", steps)
assert steps == [(6, 5)]
# a weight q^s for each generation and q^-s for its antimatter
one = mul(br(3), br(5))
family = [c for c in combinations(range(18), 3)
          if add(*[sh(e * v, one) for v in c for e in (1, -1)]) == TARGET]
print("family weights |s| that give [9][10]:", family)
assert family == [(1, 5, 11)]
assert TARGET[max(TARGET)] == 1        # not a multiple of 3
# a weight i a + j b of the levels that is the same number c on all charged matter positions
positions = [(0, 2), (1, 1), (2, 0), (2, 2), (3, 1)]
sol = [(a, b) for a in range(-30, 31) for b in range(-30, 31)
       if len({i * a + j * b for i, j in positions}) == 1]
assert sol == [(0, 0)]

# 4. the states of matter: (name, colours, 6Y, 2T3 values)
mult = [("Q", 3, 1, (1, -1)), ("u^c", 3, -4, (0,)), ("d^c", 3, 2, (0,)), ("L", 1, -3, (1, -1)), ("e^c", 1, 6, (0,))]
states = [(name, c, y, t) for name, colours, y, ts in mult for t in ts for c in range(colours)]
assert len(states) == 15
charge = lambda s: s[2] + 3 * s[3]           # 6 Q
charged = [s for s in states if charge(s)]
print("states with any charge:", len(states), " electrically charged:", len(charged),
      " all generations and antimatter:", 6 * len(states), 6 * len(charged), " with W+ and W-:", 6 * len(charged) + 6)
assert 6 * len(charged) + 6 == 90
q2 = lambda ss: sum(charge(s) ** 2 for s in ss)
print("sum of Q^2 over the matter states:", 6 * q2(states), "/ 36 ; of Y^2:", 6 * sum(s[2] ** 2 for s in states), "/ 36")
assert 6 * q2(states) == 32 * 36
# the response is the second derivative of the character at q = 1, the count is its value
second = lambda f: sum(k * k * v for k, v in f.items())
print("[9][10]: value at 1", size(TARGET), ", second derivative", second(TARGET),
      "; without steps:", 6 * second(mul(br(3), br(5))))
for m, n in product(range(1, 12), repeat=2):
    assert 3 * second(mul(br(m), br(n))) == m * n * (m * m + n * n - 2)

# 5. graded form of the count with W+ and W-
for orient in (1, -1):                       # which place of V is the neutrino
    for eps in (1, -1):                      # direction of the line weight
        nu = -3 * eps + orient
        fam = add(*[{5 + nu + 6 * g: 1, -(5 + nu + 6 * g): 1} for g in (-1, 0, 1)])
        need = dict(sorted(fam.items()))
        for shift in range(-12, 13):
            for spin in (br(3), {0: 3}):
                for w in (2, -2):
                    W = sh(shift + w, spin)
                    assert add(W, {-k: v for k, v in W.items()}) != fam
        print("weights the six W states would need:", need)
# without the steps
rest = add(*[{k: 3 * v for k, v in mul(br(3), br(5)).items()}] * 2)
for nu in (-4, -2, 2, 4):
    need = add(TARGET, {k: -v for k, v in rest.items()}, {nu: 3, -nu: 3})
    assert min(need.values()) < 0
print("without the steps the W states would need negative numbers")
print("all checks pass")
