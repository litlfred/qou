"""Exact checks for the five leads on the muon gap (audit 2026-12-28-muon-five-leads).

Symbolic and integer arithmetic only. No measured value enters.
"""
from sympy import Matrix, Poly, cancel, eye, factor_list, resultant, symbols, zeros

q, t, x = symbols("q t x")


def hecke_block():
    """Lead 2: common eigenvalues of mu and tau on the two-dimensional block of the three-strand Hecke algebra.

    X mu = tau X has a solution X != 0 exactly when mu and tau share an eigenvalue, that is, when the resultant of
    their characteristic polynomials vanishes.
    """
    a = Matrix([[q, 1], [0, -1 / q]])
    b = Matrix([[-1 / q, 0], [1, q]])
    assert (a * b * a - b * a * b).applyfunc(cancel) == zeros(2)
    b_inv = Matrix([[-q, 0], [1, 1 / q]])
    assert (b * b_inv).applyfunc(cancel) == eye(2)

    def char_poly(n):
        # a^n is upper triangular; its corner is (q^n - (-1/q)^n) / (q + 1/q)
        power = Matrix([[q**n, cancel((q**n - (-1 / q) ** n) / (q + 1 / q))], [0, (-1 / q) ** n]])
        word = (power * b_inv).applyfunc(cancel)
        return t**2 - cancel(word.trace()) * t + cancel(word.det())

    res = cancel(resultant(char_poly(4), char_poly(6), t))
    cofactor = cancel((q**14 + 1) / (q**2 + 1))
    assert cancel(res + (q**2 - 1) ** 2 * cofactor**2 / q**14) == 0
    print("lead 2: resultant = -(q^2-1)^2 ((q^14+1)/(q^2+1))^2 / q^14, so every zero is a root of unity")


def character(shape, cycles):
    """Murnaghan-Nakayama on beta numbers."""
    if not cycles:
        return 1
    size, rest = cycles[0], cycles[1:]
    beta = [part + len(shape) - 1 - i for i, part in enumerate(shape)]
    total = 0
    for i, b in enumerate(beta):
        new = b - size
        if new < 0 or new in beta:
            continue
        sign = (-1) ** sum(1 for c in beta if new < c < b)
        moved = sorted(beta[:i] + beta[i + 1:] + [new], reverse=True)
        total += sign * character([c - (len(moved) - 1 - j) for j, c in enumerate(moved)], rest)
    return total


def five_cycle():
    """Lead 5: dimension, five-cycle trace and fixed vectors of the five-fold turn on each block of S5."""
    shapes = [(5,), (4, 1), (3, 2), (3, 1, 1), (2, 2, 1), (2, 1, 1, 1), (1, 1, 1, 1, 1)]
    for shape in shapes:
        dim, trace = character(list(shape), [1] * 5), character(list(shape), [5])
        dual = tuple(sum(1 for part in shape if part > i) for i in range(shape[0]))
        assert character(list(dual), [5]) == trace
        print(f"lead 5: block {shape} dim {dim} trace {trace} fixed {(dim + 4 * trace) // 5} sign twin {dual}")


def tau_shape():
    """Lead 4: the shape equation of the tau's bundle m023, from the gluing equations of its four tetrahedra."""
    y = 1 + (1 - x) ** 2 / x**2          # from (1-x)^2 = -x^2 (1-y)
    numerator = Poly(cancel((y**2 * x**2 + (1 - x)) * x**2), x)   # from 1-y = y^2 (1-x)
    quartic = Poly(4 * x**4 - 9 * x**3 + 9 * x**2 - 4 * x + 1, x)
    assert numerator == quartic
    factors = factor_list(quartic.as_expr())[1]
    assert len(factors) == 1 and factors[0][1] == 1
    print("lead 4: 4x^4 - 9x^3 + 9x^2 - 4x + 1 = 0, irreducible over Q, degree 4")


if __name__ == "__main__":
    hecke_block()
    five_cycle()
    tau_shape()
