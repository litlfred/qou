"""Isospin times spin: the q-degree of the action is the span of the Kauffman state sum.

Independent of degrees.py: every crossing is q - U or 1/q - U, with U = cup after cap, and a closed
loop has the value q + 1/q.  For each diagram: crossings c, loops of the two extreme states, the
bound c + (loops of both), and the span, which is the degree of (isospin trace)(spin trace).
"""
import random
from collections import defaultdict
from degrees import words, full2, mirror, top, mul, core

def loops(word, n, cut):
    """Loops of the closed diagram when crossing k is replaced by cup-cap (cut[k]) or passed."""
    m = len(word); par = list(range(n * (2 * m + 1)))
    def f(x):
        while par[x] != x: par[x] = par[par[x]]; x = par[x]
        return x
    def j(a, b): par[f(a)] = f(b)
    # point (k, side, strand): side 0 before the crossing k, 1 after
    P = lambda k, s, i: (2 * k + s) * n + i
    for k, (i, _) in enumerate(word):
        for s in range(n):
            if s not in (i, i + 1): j(P(k, 0, s), P(k, 1, s))
        if cut[k]: j(P(k, 0, i), P(k, 0, i + 1)); j(P(k, 1, i), P(k, 1, i + 1))
        else: j(P(k, 0, i), P(k, 1, i)); j(P(k, 0, i + 1), P(k, 1, i + 1))
        for s in range(n): j(P(k, 1, s), P((k + 1) % m, 0, s))
    return len({f(x) for x in range(2 * m * n)})

def state_sum(word, n):
    pol = defaultdict(int); m = len(word)
    from math import comb
    for b in range(1 << m):
        cut = [b >> k & 1 for k in range(m)]
        L = loops(word, n, cut)
        e = sum(s for (i, s), c in zip(word, cut) if not c); sg = (-1) ** sum(cut)
        for t in range(L + 1): pol[e + L - 2 * t] += sg * comb(L, t)
    return {e: c for e, c in pol.items() if c}

def pieces(word, n):
    touched = [any(i == k for i, _ in word) for k in range(n - 1)]
    return n - sum(touched)

def extreme(word, n):
    """Loops of the state with the top power (positive passed, negative cut) and of the other one."""
    return loops(word, n, [s < 0 for _, s in word]), loops(word, n, [s > 0 for _, s in word])

if __name__ == "__main__":
    for name, w in [("core", core(0))] + [(k, v) for k, v in words.items() if len(v) <= 14]:
        n = 3 if name == "core" else 6
        if len(w) <= 12: assert state_sum(w, n) == full2(w, n), name
        print("state sum =" if len(w) <= 12 else "           ", name)
    random.seed(1)
    for _ in range(40):
        w = tuple((random.randrange(3), random.choice((1, -1))) for _ in range(8))
        assert state_sum(w, 4) == full2(w, 4)
    print("40 random words on four strands: both programs agree")
    print("word | c | pieces k | loops | bound c + loops | 2c + 2k | degree of isospin x spin")
    for name, w in [("core", core(0))] + list(words.items()):
        n = 3 if name == "core" else 6
        a, b = extreme(w, n); k = pieces(w, n)
        print(name, len(w), k, (a, b), len(w) + a + b, 2 * len(w) + 2 * k, top(mul(full2(w, n), full2(mirror(w), n)))[0], sep=" | ")
