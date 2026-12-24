"""Left-greedy Garside normal form in B_n (exact; decides equality of braids).
A braid is (inf, [simple factors]) = Delta^inf * s_1 ... s_k, simples as permutations (one-line,
right action: word a then b has (a*b)[k] = a[b[k]])."""
import random

def mul(a, b): return tuple(a[x] for x in b)
def ident(n): return tuple(range(n))
def gen(n, i):
    p = list(range(n)); p[i - 1], p[i] = p[i], p[i - 1]; return tuple(p)
def w0(n): return tuple(range(n - 1, -1, -1))
def length(p): return sum(1 for i in range(len(p)) for j in range(i + 1, len(p)) if p[i] > p[j])

def normal_form(word, n):
    D, e = w0(n), ident(n)
    tau = lambda w: mul(mul(D, w), D)
    inf, fac = 0, []
    for (i, s) in word:
        if s > 0:
            fac.append(gen(n, i))
        else:
            inf -= 1
            fac = [tau(f) for f in fac]
            fac.append(mul(D, gen(n, i)))
    changed = True
    while changed:
        changed = False
        for k in range(len(fac) - 1):
            a, b = fac[k], fac[k + 1]
            moved = True
            while moved:
                moved = False
                for i in range(1, n):
                    # a*s_i longer and b starts with s_i (s_i*b shorter)
                    if a[i - 1] < a[i] and b.index(i - 1) > b.index(i):
                        si = gen(n, i)
                        a, b = mul(a, si), mul(si, b)
                        moved = changed = True
            fac[k], fac[k + 1] = a, b
        fac = [f for f in fac if f != e]
    while fac and fac[0] == D:
        inf += 1; fac.pop(0)
    assert D not in fac
    return inf, tuple(fac)

def selftest(n=5, trials=300, seed=1):
    rng = random.Random(seed)
    rw = lambda L: [(rng.randint(1, n - 1), rng.choice((1, -1))) for _ in range(L)]
    for _ in range(trials):
        u, v = rw(rng.randint(0, 12)), rw(rng.randint(0, 12))
        i = rng.randint(1, n - 2); j = rng.randint(1, n - 1)
        rels = [[(i, 1), (i + 1, 1), (i, 1), (i + 1, -1), (i, -1), (i + 1, -1)],
                [(j, 1), (j, -1)], [(j, -1), (j, 1)]]
        k = rng.randint(1, n - 1); l = rng.randint(1, n - 1)
        if abs(k - l) >= 2: rels.append([(k, 1), (l, 1), (k, -1), (l, -1)])
        r = rng.choice(rels)
        assert normal_form(u + r + v, n) == normal_form(u + v, n)
    assert normal_form([(1, 1), (2, 1)], n) != normal_form([(2, 1), (1, 1)], n)
    assert normal_form([(1, 1)] * 2, n) != normal_form([], n)
    return True
