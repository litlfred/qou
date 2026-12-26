"""Is [c]!/q^(c(c-1)/2) forced for c components? PREREGISTRATION.md, candidates P1 to P7.
Exact identities in Q(q), with the rational functions of ../proton_slope_gluing/probe.py. Standard library only.
"""
import importlib.util
from itertools import product
from pathlib import Path

spec = importlib.util.spec_from_file_location("slope", Path(__file__).resolve().parents[1] / "proton_slope_gluing/probe.py")
s = importlib.util.module_from_spec(spec)
spec.loader.exec_module(s)
K, P, Q, H = s.K, s.P, s.Q, s.H
WORDS = {0: [], 1: [1], 2: [2], 3: [1, 2], 4: [2, 1], 5: [1, 2, 1]}  # reduced words of S_3
BOR = [1, -2] * 3
L3 = P * P * P * s.Q2 * s.Q3


def perm(word):
    a = [0, 1, 2]
    for g in word:
        a[g - 1], a[g] = a[g], a[g - 1]
    return tuple(a)


INDEX = {perm(w): i for i, w in WORDS.items()}


def times(vec, g):
    """vec * T_g in the basis T_w, with T_g^2 = 1 + h T_g; negative g is the inverse."""
    out = [K(0)] * 6
    for i, c in enumerate(vec):
        j = INDEX[perm(WORDS[i] + [abs(g)])]
        out[j] = out[j] + c
        if len(WORDS[j]) < len(WORDS[i]):
            out[i] = out[i] + H * c
        if g < 0:
            out[i] = out[i] - H * c
    return out


def element(word):
    v = [K(1)] + [K(0)] * 5
    for g in word:
        v = times(v, g)
    return v


def mult(u, v):
    out = [K(0)] * 6
    for i, c in enumerate(v):
        w = u
        for g in WORDS[i]:
            w = times(w, g)
        out = [a + c * b for a, b in zip(out, w)]
    return out


def total(xs):
    t = K(0)
    for x in xs:
        t = t + x
    return t


def power(x, n):
    out = K(1)
    for _ in range(n):
        out = out * x
    return out


def name(r):
    for lab, v in (("L_3", L3), ("1", K(1)), ("6", K(6)), ("1/L_3", L3.inv()), ("[3]!", s.Q2 * s.Q3), ("0", K(0))):
        if r == v:
            return lab
    return f"none of these; at q = 1 it is {r.at_one():g}"


def main():
    x = [power(K(0) - P, len(WORDS[i])) for i in range(6)]
    assert all(a == K(0) - P * b for g in (1, 2) for a, b in zip(times(x, g), x))
    lam = mult(x, x)[0]
    assert all(a == lam * b for a, b in zip(mult(x, x), x))
    print("P1 x^2 = L x, x monic:", name(lam), "| c x has scalar c L, so the scale of x decides; as a projector:", name(K(1)))
    inv = lambda w: [-g for g in reversed(w)]
    rev = lambda w: list(reversed(w))
    print("P2 canonical trace, T_w T_w^-1:", name(total(element(w + inv(w))[0] for w in WORDS.values())),
          "| T_w T_{w^-1}:", name(total(element(w + rev(w))[0] for w in WORDS.values())))
    tb = s.trace(BOR).inv()
    print("P3 closed strands, conjugation:", name(total(s.trace(w + BOR + inv(w)) for w in WORDS.values()) * tb),
          "| T_w b T_{w^-1}:", name(total(s.trace(w + BOR + rev(w)) for w in WORDS.values()) * tb))
    print("P4 singlet inserted:", name(total(power(K(0) - P, len(w)) * s.trace(w + BOR) for w in WORDS.values()) * tb))
    one = lambda k: K(1) - power(P, 2 * k)
    sym = (one(1) * one(2) * one(3)).inv()
    full = power(one(1).inv(), 3)
    print("P5 identical components, invariants over all functions:", name(sym * full.inv()))
    print("P6 labelled components, all functions over invariants:", name(full * sym.inv()))
    # P7: x_1^2 modulo the ideal of e_1, e_2, e_3. In degree 2 the ideal is spanned by e_1 x_i and e_2.
    for c in (2, 3):
        mons = [m for m in product(range(3), repeat=c) if sum(m) == 2]
        unit = lambda i: tuple(int(j == i) for j in range(c))
        add = lambda a, b: tuple(u + v for u, v in zip(a, b))
        rows = [[sum(add(unit(j), unit(i)) == m for j in range(c)) for m in mons] for i in range(c)]
        rows.append([int(max(m) == 1) for m in mons])
        sq = [int(m == add(unit(0), unit(0))) for m in mons]
        print(f"P7 c = {c}: x_1^2 = 0 in H*(Fl_c):", rank(rows) == rank(rows + [sq]))


def rank(rows):
    from fractions import Fraction
    m, r = [[Fraction(v) for v in row] for row in rows], 0
    for col in range(len(m[0])):
        piv = next((i for i in range(r, len(m)) if m[i][col]), None)
        if piv is None:
            continue
        m[r], m[piv] = m[piv], m[r]
        for i in range(len(m)):
            if i != r and m[i][col]:
                f = m[i][col] / m[r][col]
                m[i] = [a - f * b for a, b in zip(m[i], m[r])]
        r += 1
    return r


if __name__ == "__main__":
    main()
