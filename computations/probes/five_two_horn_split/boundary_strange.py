"""5₂ boundary values as strange functions (exploratory probe, exact arithmetic).

Checks exactly in Z[ζ] = Z[x]/Φ_N(x), for N = 2..40:
  (BOPR)  Σ_{n<N} ζ^{n+1} (ζ;ζ)_n² = Σ_{n<N} (ζ⁻¹;ζ⁻¹)_n
  (Fine)  Σ_{n<N} (ζ;ζ)_n² = Σ_{n<N} Ψ_n (ζ⁻¹;ζ⁻¹)_n,  Ψ_n = Σ_{c≤n} (−1)^c ζ^{c(c+1)/2}
Both are proved in Lean (QOU/BraidsAndKnots/StrangeFineRootOfUnity.lean); this probe only
cross-checks the statements. Integer coefficients only; ζ⁻¹ = ζ^{N−1}.
"""
from sympy import cyclotomic_poly, Poly, symbols

X = symbols("x")


class Cyc:
    """Arithmetic in Z[x]/Φ_N(x) with integer coefficient lists (Φ_N is monic)."""

    def __init__(self, N):
        self.N = N
        self.phi = [int(c) for c in Poly(cyclotomic_poly(N, X), X).all_coeffs()][::-1]
        self.d = len(self.phi) - 1

    def red(self, a):
        a = list(a)
        for k in range(len(a) - 1, self.d - 1, -1):
            c = a[k]
            if c:
                for i in range(self.d + 1):
                    a[k - self.d + i] -= c * self.phi[i]
        a = a[: self.d] + [0] * max(0, self.d - len(a))
        return a

    def mul(self, a, b):
        r = [0] * (len(a) + len(b) - 1)
        for i, x in enumerate(a):
            if x:
                for j, y in enumerate(b):
                    r[i + j] += x * y
        return self.red(r)

    def add(self, a, b):
        return [x + y for x, y in zip(a, b)]

    def mono(self, k, c=1):
        r = [0] * (k % self.N + 1)
        r[k % self.N] = c
        return self.red(r)


def check(N):
    C = Cyc(N)
    one = C.mono(0)
    zero = [0] * C.d
    a, b = one, one
    S = U = Bs = R = Psi = zero
    for n in range(N):
        Psi = C.add(Psi, C.mono(n * (n + 1) // 2, (-1) ** n))
        a2 = C.mul(a, a)
        S = C.add(S, a2)
        U = C.add(U, C.mul(C.mono(n + 1), a2))
        Bs = C.add(Bs, b)
        R = C.add(R, C.mul(Psi, b))
        a = C.mul(a, C.add(one, C.mono(n + 1, -1)))
        b = C.mul(b, C.add(one, C.mono(N - n - 1, -1)))
    return U == Bs, S == R


if __name__ == "__main__":
    bad = [N for N in range(2, 41) if check(N) != (True, True)]
    print("BOPR and Fine identities exact for N = 2..40:", "all hold" if not bad else f"FAIL at {bad}")
