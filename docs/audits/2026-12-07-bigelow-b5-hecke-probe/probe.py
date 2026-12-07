"""Exact Q(q) probe: Bigelow's B5 Burau-kernel word in every irreducible H5(q) module.

Preregistered in PREREG.md (committed before this script ran).
H_n(q): (T_i - q)(T_i + 1) = 0. Modules in Young's seminormal form.
Run: python3 -I probe.py
"""
import sys
from itertools import permutations
from sympy import symbols, QQ
from sympy.polys.matrices import DomainMatrix

q = symbols("q")
K = QQ.frac_field(q)
Q = K.convert(q)
ONE, ZERO = K.one, K.zero
N = 5


def partitions(n, mx=None):
    mx = n if mx is None else mx
    if n == 0:
        yield ()
        return
    for k in range(min(n, mx), 0, -1):
        for rest in partitions(n - k, k):
            yield (k,) + rest


def standard_tableaux(shape):
    """Each tableau as a dict entry -> (row, col)."""
    n = sum(shape)
    out = []

    def rec(filled, k, pos):
        if k > n:
            out.append(dict(pos))
            return
        for r in range(len(shape)):
            c = filled[r]
            if c < shape[r] and (r == 0 or filled[r - 1] > c):
                filled[r] += 1
                pos[k] = (r, c)
                rec(filled, k + 1, pos)
                del pos[k]
                filled[r] -= 1

    rec([0] * len(shape), 1, {})
    return out


def key(T):
    # row word, used to order tableaux
    n = len(T)
    return tuple(T[k][0] for k in range(1, n + 1))


def qpow(d):
    return Q ** d if d >= 0 else ONE / Q ** (-d)


def module(shape):
    tabs = sorted(standard_tableaux(shape), key=key)
    idx = {key(T): j for j, T in enumerate(tabs)}
    dim = len(tabs)
    gens = []
    for i in range(1, N):
        M = [[ZERO] * dim for _ in range(dim)]
        for j, T in enumerate(tabs):
            (r1, c1), (r2, c2) = T[i], T[i + 1]
            if r1 == r2:
                M[j][j] = Q
                continue
            if c1 == c2:
                M[j][j] = -ONE
                continue
            d = (c2 - r2) - (c1 - r1)  # content(i+1) - content(i)
            a = (Q - ONE) / (ONE - qpow(-d))
            ap = (Q - ONE) / (ONE - qpow(d))
            S = dict(T)
            S[i], S[i + 1] = T[i + 1], T[i]
            k = idx[key(S)]
            M[j][j] = a
            # column j = image of v_T; coefficient on v_S
            M[k][j] = ONE if k > j else a * ap + Q
        gens.append(DomainMatrix(M, (dim, dim), K))
    return dim, gens


def word_matrix(gens, word, dim, inv):
    R = DomainMatrix.eye(dim, K)
    for g in word:  # left-to-right product: word g1 g2 ... -> rho(g1) rho(g2) ...
        R = R * (gens[g - 1] if g > 0 else inv[-g - 1])
    return R


def inverse(w):
    return [-g for g in reversed(w)]


def reduce(w):
    out = []
    for g in w:
        if out and out[-1] == -g:
            out.pop()
        else:
            out.append(g)
    return out


def comm(a, b):
    return reduce(inverse(a) + inverse(b) + a + b)


def parse(spec):
    w = []
    for g, e in spec:
        w += [g if e > 0 else -g] * abs(e)
    return w


psi1 = parse([(3, -1), (2, 1), (1, 2), (2, 1), (4, 3), (3, 1), (2, 1)])
psi2 = parse([(4, -1), (3, 1), (2, 1), (1, -2), (2, 1), (1, 2), (2, 2), (1, 1), (4, 5)])
a = inverse(psi1) + [4] + psi1
b = inverse(psi2) + parse([(4, 1), (3, 1), (2, 1), (1, 2), (2, 1), (3, 1), (4, 1)]) + psi2
beta = comm(a, b)
print("word length (freely reduced):", len(beta))  # Bigelow states 120; transcription checked by control C1
x3 = [1, 2] * 3
x4 = [1, 2, 3] * 4
variants = {"beta": beta, "[(s1s2)^3,beta]": comm(x3, beta), "[(s1s2s3)^4,beta]": comm(x4, beta)}


def check_relations(dim, gens):
    I = DomainMatrix.eye(dim, K)
    for g in gens:
        assert ((g - I * Q) * (g + I)).is_zero_matrix
    for i in range(N - 1):
        for j in range(N - 1):
            gi, gj = gens[i], gens[j]
            if abs(i - j) == 1:
                assert (gi * gj * gi - gj * gi * gj).is_zero_matrix, (i, j)
            elif i != j:
                assert (gi * gj - gj * gi).is_zero_matrix, (i, j)


def char_at_1(shape, dim, gens):
    # trace of each transposition-generator at q=1 equals chi_shape(transposition)
    tr = sum((gens[0][k, k].element for k in range(dim)), ZERO)
    return K.to_sympy(tr).subs(q, 1)


def main():
    results = {}
    for shape in partitions(N):
        dim, gens = module(shape)
        check_relations(dim, gens)
        inv = [g.inv() for g in gens]
        I = DomainMatrix.eye(dim, K)
        name = "(" + ",".join(map(str, shape)) + ")"
        print(f"{name}: dim {dim}, relations OK, chi(transposition) at q=1 = {char_at_1(shape, dim, gens)}")
        for vn, w in variants.items():
            R = word_matrix(gens, w, dim, inv)
            ident = (R - I).is_zero_matrix
            line = f"  {vn}: {'IDENTITY' if ident else 'NOT identity'}"
            if not ident:
                D = (R - I).to_Matrix()
                # first nonzero entry, exact and at q = 2
                for r in range(dim):
                    for c in range(dim):
                        e = D[r, c].factor()
                        if e != 0:
                            line += f"; entry ({r},{c}) of rho-I = {e}; at q=2: {e.subs(q, 2)}"
                            break
                    else:
                        continue
                    break
            print(line)
            results[(name, vn)] = ident
        sys.stdout.flush()
    return results


if __name__ == "__main__":
    main()
