"""T15: invariant quadratics and quartics for the two candidate 4D point groups (exact)."""
import itertools
import json

import sympy as sp

k = sp.symbols("k0:4")


def monomials(deg):
    return [sp.Mul(*c) for c in itertools.combinations_with_replacement(k, deg)]


def invariant_dim(mats, deg):
    """Dimension of the span of Reynolds averages of degree-`deg` monomials."""
    vecs = []
    mons = monomials(deg)
    for m in mons:
        acc = 0
        for M in mats:
            sub = {k[i]: sum(M[i, j] * k[j] for j in range(4)) for i in range(4)}
            acc += sp.expand(m.subs(sub, simultaneous=True))
        acc = sp.expand(acc / len(mats))
        poly = sp.Poly(acc, *k)
        vecs.append([poly.coeff_monomial(mm) for mm in mons])
    return sp.Matrix(vecs).rank()


def hypercubic():
    out = []
    for perm in itertools.permutations(range(4)):
        for signs in itertools.product([1, -1], repeat=4):
            M = sp.zeros(4, 4)
            for i in range(4):
                M[i, perm[i]] = signs[i]
            out.append(M)
    return out


def s5_on_a4(with_minus):
    # orthonormal-free basis of the sum-zero hyperplane: b_i = e_i - e_4, i = 0..3
    B = sp.zeros(5, 4)
    for i in range(4):
        B[i, i] = 1
        B[4, i] = -1
    Bp = (B.T * B).inv() * B.T  # left inverse on the hyperplane
    out = []
    for perm in itertools.permutations(range(5)):
        P = sp.zeros(5, 5)
        for i in range(5):
            P[perm[i], i] = 1
        M = Bp * P * B
        out.append(M)
        if with_minus:
            out.append(-M)
    return out


if __name__ == "__main__":
    res = {}
    for name, mats in [("A_hypercubic", hypercubic()), ("B_S5_on_A4", s5_on_a4(False)),
                       ("Bprime_S5xZ2_on_A4", s5_on_a4(True))]:
        res[name] = {"order": len(mats), "deg2_dim": invariant_dim(mats, 2),
                     "deg4_dim": invariant_dim(mats, 4)}
        print(name, res[name], flush=True)
    json.dump(res, open("point_group_backup_results.json", "w"), indent=1)
