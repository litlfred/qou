"""First-order dependence of the descendants of 4_1 on m, exactly.
y_m = z^m (1 + t p(m) + O(t^2)) y_0 in y_{m+1} - (2 - q^m) y_m + y_{m-1} = 0, q = e^{-t}, z = (1 + s)/2, s^2 = -3.
Numbers a + b s with a, b rational, standard library only.
"""
from fractions import Fraction as F


def mul(x, y):
    return (x[0] * y[0] - 3 * x[1] * y[1], x[0] * y[1] + x[1] * y[0])


def add(*xs):
    return (sum(x[0] for x in xs), sum(x[1] for x in xs))


Z, ZB = (F(1, 2), F(1, 2)), (F(1, 2), F(-1, 2))
A, B = (F(0), F(-1, 6)), (F(1, 6), F(0))  # p(m) = A m^2 + B m, A = 1/(2 s), B = 1/6


def p(m):
    return add(mul(A, (F(m * m), F(0))), mul(B, (F(m), F(0))))


def main():
    assert add(Z, ZB) == (1, 0) and mul(Z, ZB) == (1, 0)
    # order t: z p(m+1) - p(m) + z^-1 p(m-1) = m. Both sides are quadratic in m, so five values prove it for all m.
    for m in range(-2, 3):
        assert add(mul(Z, p(m + 1)), mul((F(-1), F(0)), p(m)), mul(ZB, p(m - 1))) == (m, 0), m
    print("p(m) = m^2/(2 sqrt(-3)) + m/6 solves the recursion at order t")
    print("phase term: -m^2/(2 sqrt 3) = -36 m^2/(72 sqrt 3), to be added to +-11/(72 sqrt 3)")
    print("first reading: the correction 11 - 36 m^2 (sign fixed by the numerical run) must vanish")
    print("11 + 36 m^2 and 11 - 36 m^2 are 11 modulo 36, so never 0; smallest size:",
          min(abs(11 + e * 36 * m * m) for m in range(0, 50) for e in (1, -1)), "at m = 0")
    # second reading: 11 - 36 m^2 + 6 sqrt(3) V must vanish. 1.732 < sqrt 3 < 1.7321 and 2.029 < V < 2.030.
    lo, hi = 11 + 6 * F("1.732") * F("2.029"), 11 + 6 * F("1.7321") * F("2.030")
    assert 0 < lo and hi < 36
    print("second reading: 36 m^2 would lie between", float(lo), "and", float(hi), "so between 0 and 36: no whole m")


if __name__ == "__main__":
    main()
