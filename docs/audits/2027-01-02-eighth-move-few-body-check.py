"""Exact check of the identities on the few-body pages that move to the speculations.

Run: python3 docs/audits/2027-01-02-eighth-move-few-body-check.py
"""
import sympy as sp

z, h, d, n, g, x, e = sp.symbols("z h d n g x e")


def right_mul(elt, i, size):
    """Right multiplication by sigma_i in the basis T_w, with sigma_i^2 = h sigma_i + 1."""
    out = {}
    for w, c in elt.items():
        s = list(w)
        s[i], s[i + 1] = s[i + 1], s[i]
        out[tuple(s)] = out.get(tuple(s), 0) + c
        if w[i] > w[i + 1]:
            out[w] = out.get(w, 0) + h * c
    return {w: sp.expand(c) for w, c in out.items()}


def word(letters, size):
    elt = {tuple(range(size)): sp.Integer(1)}
    for i, sign in letters:
        new = right_mul(elt, i, size)
        if sign < 0:
            for w, c in elt.items():
                new[w] = sp.expand(new.get(w, 0) - h * c)
        elt = new
    return elt


def trace(elt, size):
    """Normalised trace with tr(w sigma_last) = z tr(w)."""
    if size == 1:
        return sum(elt.values())
    total, peeled = 0, {}
    for w, c in elt.items():
        if w[-1] == size - 1:
            peeled[w[:-1]] = peeled.get(w[:-1], 0) + c
            continue
        # w = u * s_last * v: move the largest entry to the end, then use the trace property.
        pos = w.index(size - 1)
        u = w[:pos] + w[pos + 1:]
        part = {u: c}
        for i in range(size - 3, pos - 1, -1):
            part = right_mul(part, i, size - 1)
        for v, k in part.items():
            peeled[v] = peeled.get(v, 0) + z * k
    total = trace({w: sp.expand(c) for w, c in peeled.items()}, size - 1)
    return sp.expand(total)


core = [(0, 1), (1, -1)] * 3
shifted = [(1, 1), (2, -1)] * 3
quad = z**2 - h * z - 1
t3, t4 = trace(word(core, 3), 3), trace(word(shifted + core, 4), 4)
results = {
    "trace of one core": sp.expand(t3 - 1 - h**4 * quad) == 0,
    "trace of two cores": sp.expand(t4 - 1 - h**4 * (2 + h**2) * quad) == 0,
}


def port(size, edges):
    """Identity plus graph Laplacian plus skew coupling; edges are (i, j, shift, gyrator)."""
    m = sp.eye(size)
    for i, j, s, k in edges:
        m[i, i] += s
        m[j, j] += s
        m[i, j] += -s + k
        m[j, i] += -s - k
    return m


two = port(2, [(0, 1, d, g)]).det()
chain = port(3, [(0, 1, d, g), (1, 2, d, g)]).det()
ring = port(3, [(0, 1, d, g), (1, 2, n, g), (2, 0, d, g)]).det()
results["deuteron determinant"] = sp.expand(two - (1 + 2 * d + g**2)) == 0
results["open chain"] = sp.expand(chain - two**2 + (d + g**2) ** 2) == 0
results["closed triangle"] = sp.expand(ring - (1 + 2 * n + d) * (1 + 3 * d) - 3 * g**2) == 0


def jet(y):
    return 24 - 24 * y + 12 * y**2 - 4 * y**3 + y**4


tensor = 2 * (x**2 + 3 * x + 3) * jet(x) - 2 * (e**2 * x**2 + 3 * e * x + 3) * jet(e * x) - (e**2 - 1) * (e * x**3 + x**2) * jet(e * x)
tensor_rhs = 6 * (e**2 - 1) ** 2 * x**4 + (-6 * e**5 + 8 * e**3 - 2) * x**5 + (e**6 - 3 * e**4 + 2) * x**6 - (e**2 - 1) * e**5 * x**7
scalar = 2 * e * (jet(x) - jet(e * x)) - (e**2 - 1) * x * jet(e * x)
scalar_rhs = 24 * (e - 1) ** 2 * x - 4 * e * (e - 1) ** 2 * (e + 2) * x**3 + 2 * e * (e**2 - 1) ** 2 * x**4 - (e**2 - 1) * e**4 * x**5
results["tensor cancellation at the origin"] = sp.expand(tensor - tensor_rhs) == 0
results["scalar cancellation at the origin"] = sp.expand(scalar - scalar_rhs) == 0

for name, ok in results.items():
    print("holds" if ok else "FAILS", "-", name)
print("t3 =", t3)
