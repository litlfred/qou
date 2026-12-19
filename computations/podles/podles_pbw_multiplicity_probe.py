#!/usr/bin/env python3
"""Podleś sphere: PBW basis by the diamond lemma, and each integer spin once.

Preregistered in docs/audits/2026-12-19-podles-pullback-before-tau.md §3d (P5, P6)
before this script first ran.

Algebra O(S²_{q,c}) in Podleś's (7a) presentation (as read from
Dąbrowski–D'Andrea–Landi–Wagner, arXiv:math/0606480 §2), with p = q²:

    BA  -> p·AB          AB* -> p·B*A
    B*B -> A - A² + c    BB* -> p·A - p²·A² + c

All coefficients lie in Z[p, c]: no inverse, no fraction, no float.  Letters:
'S' = B*, 'A', 'B'.  Order: length, then lex with S < A < B.

P5: the five overlap ambiguities resolve, so {S^k A^i, A^i B^j} is a basis.
P6: in degree <= n, normal words of K-weight m (B* = +1, A = 0, B = -1) number
    n - |m| + 1 for |m| <= n: the character of V_0 + V_1 + ... + V_n.
"""
import sys
import sympy as sp

p, c = sp.symbols("p c")

RULES = {
    ("B", "A"): {("A", "B"): p},
    ("A", "S"): {("S", "A"): p},
    ("S", "B"): {("A",): sp.Integer(1), ("A", "A"): sp.Integer(-1), (): c},
    ("B", "S"): {("A",): p, ("A", "A"): -p**2, (): c},
}


def add(acc, word, coeff):
    v = sp.expand(acc.get(word, 0) + coeff)
    if v == 0:
        acc.pop(word, None)
    else:
        acc[word] = v


def reduce(elem):
    """Fully reduce a dict word -> coefficient (exact)."""
    out = {}
    stack = list(elem.items())
    while stack:
        word, coeff = stack.pop()
        for i in range(len(word) - 1):
            pair = (word[i], word[i + 1])
            if pair in RULES:
                for rhs, r in RULES[pair].items():
                    stack.append((word[:i] + rhs + word[i + 2:], sp.expand(coeff * r)))
                break
        else:
            add(out, word, coeff)
    return out


def overlaps():
    lhs = list(RULES)
    found = []
    for x in lhs:
        for y in lhs:
            if x[1] == y[0]:
                found.append((x[0], x[1], y[1]))
    return found


def check_p5():
    ok = True
    for w in overlaps():
        left = {}
        for rhs, r in RULES[(w[0], w[1])].items():
            add(left, rhs + (w[2],), r)
        right = {}
        for rhs, r in RULES[(w[1], w[2])].items():
            add(right, (w[0],) + rhs, r)
        diff = reduce(left)
        for word, coeff in reduce(right).items():
            add(diff, word, -coeff)
        res = "resolves" if not diff else f"FAILS: {diff}"
        print(f"  overlap {''.join(w).replace('S', 'B*')}: {res}")
        ok = ok and not diff
    return ok


def is_normal(word):
    return all((word[i], word[i + 1]) not in RULES for i in range(len(word) - 1))


def words(n):
    if n == 0:
        yield ()
        return
    for w in words(n - 1):
        for l in "SAB":
            yield w + (l,)


WEIGHT = {"S": 1, "A": 0, "B": -1}


def check_p6(nmax):
    ok = True
    for n in range(nmax + 1):
        counts = {}
        for d in range(n + 1):
            for w in words(d):
                if is_normal(w):
                    m = sum(WEIGHT[l] for l in w)
                    counts[m] = counts.get(m, 0) + 1
        want = {m: n - abs(m) + 1 for m in range(-n, n + 1)}
        good = counts == want
        print(f"  degree <= {n}: {sum(counts.values())} normal words (want {(n + 1) ** 2}); "
              f"weight counts {'match' if good else 'DIFFER'} V_0+...+V_{n}")
        ok = ok and good
    return ok


def main():
    print("P5: overlap ambiguities over Z[p, c]")
    a = check_p5()
    print("P6: weight counts of normal words")
    b = check_p6(6)
    print("RESULT:", "P5 and P6 hold" if a and b else "FALSIFIED")
    return 0 if a and b else 1


if __name__ == "__main__":
    sys.exit(main())
