"""Exact (symbolic) verification of the 6_1 coloured Jones recursion and of its
A-polynomial, mirroring BraidKnotOctonion/AJSixOneAnnihilation.lean (bean qou-s8gi).

Checks
  [I]  Masbaum's p=-2 coefficient equals (-1)^n q^{-n(n+3)/2} u_n(1/q)  (n <= 5, rational functions)
  [H]  the order-2 recursion of h_n = q^n f_n                            (n <= 6)
  [J]  sum_j a_j(q,q^N) J_{N+j} = rhs(q,q^N)                             (N = 0..5)
  [A]  q = 1, x = M^2: homogeneous part = -(M-1)^4 (M+1)^4 (M^2+1)^3 A(L,M)
  [R]  A(L,M) is the A-polynomial of 6_1, recomputed from the Riley polynomial of the
       two-bridge knot (9,7) and its longitude, by a resultant
The operator was found by modular linear algebra and lifted to integers; the proof for every
N and every q != 0 is the Lean file. No measured value enters.

Run: python3 computations/probes/six_one_recursion/verify_recursion.py
"""
import sympy as sp

q, x, L, M, y = sp.symbols("q x L M y")

COEFF = [
    sp.sympify("-q**8*x**4*(x - 1)*(q**3*x - 1)*(q**3*x + 1)*(q**5*x**2 - 1)*(q**7*x**2 - 1)"),
    sp.sympify("q**5*x**2*(q*x - 1)**2*(q*x + 1)*(q**3*x - 1)*(q**3*x + 1)*(q**7*x**2 - 1)*(q**9*x**6 - q**8*x**5 - q**8*x**4 + q**7*x**4 + q**7*x**3 + q**6*x**4 - q**6*x**3 - q**6*x**2 - q**5*x**3 - q**5*x**2 - q**4*x**4 + q**3*x**3 + q**3*x**2 - q**3*x - q**2*x**2 - 2*q**2*x - q*x**2 + q + 1)"),
    sp.sympify("-q*(q*x**2 - 1)*(q**2*x - 1)**2*(q**2*x + 1)*(q**7*x**2 - 1)*(q**16*x**8 - q**15*x**7 - 2*q**14*x**7 - q**14*x**6 + q**13*x**6 + q**13*x**5 + q**12*x**6 + 2*q**12*x**5 - q**11*x**6 - q**11*x**5 - q**10*x**6 - 2*q**10*x**5 + q**9*x**5 + 3*q**9*x**4 + q**9*x**3 + 2*q**8*x**5 + 3*q**8*x**4 + 2*q**8*x**3 - q**7*x**3 - q**6*x**4 - 2*q**6*x**3 - q**6*x**2 + q**5*x**4 + q**5*x**3 + q**5*x**2 + 2*q**4*x**3 + q**4*x**2 - q**3*x**2 - q**3*x - q**2*x**2 - 2*q**2*x + 1)"),
    sp.sympify("(q*x - 1)*(q*x + 1)*(q*x**2 - 1)*(q**3*x - 1)**2*(q**3*x + 1)*(q**16*x**6 + q**15*x**6 - q**14*x**5 - 2*q**13*x**5 - q**13*x**4 - q**12*x**4 + q**10*x**4 + q**10*x**3 - q**9*x**4 - q**9*x**3 - q**8*x**4 - q**8*x**3 - q**7*x**2 + q**6*x**3 + q**6*x**2 + q**5*x**2 - q**3*x**2 - q**3*x + 1)"),
    sp.sympify("-q**12*x**4*(q*x - 1)*(q*x + 1)*(q*x**2 - 1)*(q**3*x**2 - 1)*(q**4*x - 1)"),
]
RHS = -sp.sympify("q**6*x**2*(q*x + 1)*(q*x**2 - 1)*(q**2*x + 1)*(q**3*x + 1)*(q**3*x**2 - 1)*(q**5*x**2 - 1)*(q**7*x**2 - 1)")


def binom(n, k):
    num = den = sp.Integer(1)
    for i in range(1, k + 1):
        num *= 1 - q ** (n - k + i)
        den *= 1 - q ** i
    return sp.cancel(num / den)


def poch(n):
    r = sp.Integer(1)
    for i in range(1, n + 1):
        r *= 1 - q ** i
    return r


def u(n):
    return sp.expand(sum(q ** (k * k + k) * binom(n, k) for k in range(n + 1)))


def h(n):
    return sp.expand((-1) ** n * q ** (-n * (n + 1) // 2) * u(n).subs(q, 1 / q))


def masbaum(n, p):
    """Masbaum 2003, Thm 3.2, coefficient f_n of the twist knot K_p."""
    return sum(
        (-1) ** k * q ** (k * (k + 1) * p + k * (k - 1) // 2) * (1 - q ** (2 * k + 1))
        * poch(n) / (poch(n + k + 1) * poch(n - k))
        for k in range(n + 1)
    )


def jones(N):
    total, colour = sp.Integer(0), sp.Integer(1)
    for n in range(N):
        if n:
            colour = sp.expand(colour * (1 - q ** (N + n)) * (1 - q ** (n - N)))
        total += h(n) * colour
    return sp.expand(total)


def check(name, ok):
    print(f"[{name}] {'PASS' if ok else 'FAIL'}")
    assert ok, name


def a_polynomial():
    a = sp.Matrix([[M, 1], [0, 1 / M]])
    b = sp.Matrix([[M, 0], [-y, 1 / M]])
    eps = [(-1) ** ((7 * i) // 9) for i in range(1, 9)]
    clean = lambda m: m.applyfunc(lambda e: sp.together(sp.expand(e)))

    def word(letters):
        w = sp.eye(2)
        for g, e in letters:
            w = clean(w * g ** e)
        return w

    letters = [((a, b)[i % 2], eps[i]) for i in range(8)]
    w = word(letters)
    riley = sp.Integer(0)
    for entry in clean(w * a - b * w):
        riley = sp.gcd(riley, sp.expand(sp.numer(sp.together(entry))))
    longitude = clean(clean(word(letters[::-1]) * w) * a ** (-2 * sum(eps)))
    assert all(
        sp.rem(sp.numer(sp.together(e)), riley, y) == 0 for e in clean(longitude * a - a * longitude)
    )
    num, den = sp.fraction(sp.together(longitude[0, 0]))
    res = sp.resultant(sp.expand(L * den - num), riley, y)
    return max((f for f, _ in sp.factor_list(res)[1]), key=lambda f: len(f.args))


def main():
    check("I", all(
        sp.cancel(masbaum(n, -2) * q ** n - h(n)) == 0 for n in range(6)))
    qi = 1 / q
    check("H", all(sp.expand(
        h(n + 2) + (1 + qi - qi ** (n + 2) + qi ** (2 * n + 4)) * qi ** (n + 2) * h(n + 1)
        + qi * (1 - qi ** (n + 1)) * qi ** (2 * n + 3) * h(n)) == 0 for n in range(7)))
    J = [jones(N) for N in range(10)]
    check("J", all(sp.expand(
        sum(COEFF[j].subs(x, q ** N) * J[N + j] for j in range(5)) - RHS.subs(x, q ** N)) == 0
        for N in range(6)))
    spec = sum(COEFF[j].subs({q: 1, x: M ** 2}) * L ** j for j in range(5))
    A = sp.cancel(spec / (-(M - 1) ** 4 * (M + 1) ** 4 * (M ** 2 + 1) ** 3))
    check("A", sp.denom(sp.together(A)) == 1)
    print("     A =", sp.expand(A))
    R = a_polynomial()
    check("R", sp.expand(A - R) == 0 or sp.expand(A + R) == 0)


if __name__ == "__main__":
    main()
