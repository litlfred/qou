"""Coefficients of S T S - T S T in the thirty words of TL_3 (flavour) x H_3 (colour).

Generator for `cf` in `QOU/StandardModel/RankTwoProductForm.lean` (bean qou-ijqk).
Exact symbolic arithmetic (sympy); no floating point. The Lean file re-derives the identity by
rewriting, so these coefficients are checked there, not trusted from this script.

S = a + b g + c g' + d g g',  T = a + b h + c h' + d h h'.
Flavour: g^2 = (q - qi) g + 1, hgh = ghg, ghg = q(gh + hg) - q^2(g + h) + q^3 (Temperley-Lieb).
Colour:  g'^2 = (p - pi) g' + 1, h'g'h' = g'h'g'.  Flavour letters commute with colour letters.
"""
import re
import sympy as sp

q, qi, p, pi_, a, b, c, d = sp.symbols("q qi p pi a b c d")


def reduce_word(w, t):
    """Normal form of a word in g, h modulo the Hecke and braid relations."""
    out, stack = {}, [(tuple(w), sp.Integer(1))]
    while stack:
        w, k = stack.pop()
        for i in range(len(w) - 1):
            if w[i] == w[i + 1]:
                stack.append((w[:i] + (w[i],) + w[i + 2:], k * t))
                stack.append((w[:i] + w[i + 2:], k))
                break
        else:
            for i in range(len(w) - 2):
                if w[i:i + 3] == ("h", "g", "h"):
                    stack.append((w[:i] + ("g", "h", "g") + w[i + 3:], k))
                    break
            else:
                out[w] = out.get(w, 0) + k
    return out


def mul(X, Y):
    Z = {}
    for (u1, v1), k1 in X.items():
        for (u2, v2), k2 in Y.items():
            for u, ku in reduce_word(u1 + u2, q - qi).items():
                for v, kv in reduce_word(v1 + v2, p - pi_).items():
                    Z[(u, v)] = Z.get((u, v), 0) + k1 * k2 * ku * kv
    return Z


S = {((), ()): a, (("g",), ()): b, ((), ("g",)): c, (("g",), ("g",)): d}
T = {((), ()): a, (("h",), ()): b, ((), ("h",)): c, (("h",), ("h",)): d}
X, Y = mul(mul(S, T), S), mul(mul(T, S), T)
D = {k: sp.expand(X.get(k, 0) - Y.get(k, 0)) for k in set(X) | set(Y)}

TL = [(("g", "h"), q), (("h", "g"), q), (("g",), -q**2), (("h",), -q**2), ((), q**3)]
E = {}
for (u, v), k in D.items():
    for u2, kk in (TL if u == ("g", "h", "g") else [(u, 1)]):
        E[(u2, v)] = E.get((u2, v), 0) + k * kk

A = [(), ("g",), ("h",), ("g", "h"), ("h", "g")]
B = [(), ("g",), ("h",), ("g", "h"), ("h", "g"), ("g", "h", "g")]
assert all(u in A and v in B for u, v in E)
for i, u in enumerate(A):
    for j, v in enumerate(B):
        e = sp.expand(E.get((u, v), 0))
        if e != 0:
            s = str(e).replace("**", "^")
            s = re.sub(r"\b(qi|pi|q|p)\b", lambda m: "X." + m.group(1), s)
            print(f"  | {i}, {j} => {s}")
print("  | _, _ => 0")
