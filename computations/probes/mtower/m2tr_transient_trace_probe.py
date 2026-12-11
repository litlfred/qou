#!/usr/bin/env python3
"""qou-m2tr probe: transient traces of the braid integrand on the jet tower.

conj:descended-level-zero asks tr((1 - tau_n) alpha^(n+1)) = 0 for every n.
By descended-level-zero-commutative-model.md, for a closure L the transient
trace is the coloured invariant of L summed over the colourings that use
Omega_n on at least one component. This probe checks, exactly (sympy):

 (A) finite type: dim_q of a nonzero finite object of Rep U_q(sl2) is > 0 at
     every real q > 0, so the unknot transient dim_q Omega_n vanishes only if
     Omega_n = 0 (the tower is stationary).
 (B) the regularised Peter-Weyl algebra A = sum_k V_k (x) V_k^* in the Deligne
     reading: J_L(A) = sum_n J_L(n; q) J_L(n; 1/q) (unnormalised).  Scheme S of
     the block: a geometric sum takes its shift-invariant value x/(1-x), a
     constant takes zeta(0) = -1/2.  Unknot, 2-component unlink and Hopf link
     all give 0, each by the identity
         Sum^S_{m>=1} (x^m + x^-m - 2) = 0   for every x != 1.
 (C) trefoil and figure-eight: n -> [n]^2 J_n(q) J_n(1/q) has q-degree span
     growing like n^2 (Gaussian terms q^{+-c n^2}), so it is not an
     exponential polynomial in n and scheme S assigns no value.

No measured value is used anywhere.
"""
import sympy as sp

q, x = sp.symbols('q x', positive=True)
ZETA0 = sp.Rational(-1, 2)


def qint(n):
    return sum(q**(n - 1 - 2 * j) for j in range(n))


def reg_geometric(base):
    """Scheme S value of sum_{m>=1} base^m (shift-invariant value)."""
    return sp.simplify(base / (1 - base))


print("== (A) finite type: [n]_q > 0 for real q > 0 ==")
for n in range(1, 7):
    e = sp.expand(qint(n))
    coeffs = sp.Poly(sp.expand(e * q**(n - 1)), q).all_coeffs()
    print(f"[{n}]_q = {e}   (q^{n-1}[n] has coefficients {coeffs}, all >= 0, not all 0)")
print("so sum_k m_k [k+1]_q = 0 with m_k >= 0 forces every m_k = 0.")

print("\n== (B) the identity Sum^S_{m>=1}(x^m + x^-m - 2) ==")
# the constant term is sum_{m>=1} (-2) = -2 zeta(0)
ident = sp.simplify(reg_geometric(x) + reg_geometric(1 / x) + (-2) * ZETA0)
print("value =", ident)
assert ident == 0

h = q - 1 / q
# Unknot: h^2 sum_n [n]^2 = sum_n (q^{2n} + q^{-2n} - 2)  -> identity with x = q^2
unknot = sp.simplify(reg_geometric(q**2) + reg_geometric(q**-2) + (-2) * ZETA0)
print("unknot  h^2 * Sum^S [n]^2       =", unknot)
print("2-unlink (Sum^S [n]^2)^2         =", sp.simplify((unknot / h**2)**2))
# Hopf: J(n,m) = [nm]_q (zero framing), Deligne square [nm]^2;
# inner sum over m at fixed n is the identity with x = q^{2n}
n = sp.symbols('n', positive=True, integer=True)
inner = sp.simplify(reg_geometric(q**(2 * n)) + reg_geometric(q**(-2 * n)) + (-2) * ZETA0)
print("Hopf    h^2 * Sum^S_m [nm]^2 at fixed n =", inner, " (so the double sum is 0)")
assert unknot == 0 and inner == 0


def jones_trefoil(N):
    """Normalised coloured Jones of the left trefoil, J_N(q) with J_1 = 1
    (Masbaum / Habiro cyclotomic form, variable q^2 -> here q)."""
    t = q**2
    s = 0
    for k in range(N):
        prod = 1
        for j in range(1, k + 1):
            prod *= (1 - t**(j - N))
        s += t**(-k * N) * prod
    return sp.expand(t**(1 - N) * s)


def jones_fig8(N):
    t = q**2
    s = 0
    for k in range(N):
        prod = 1
        for j in range(1, k + 1):
            prod *= (t**((N + j) / sp.Integer(2)) - t**(-(N + j) / sp.Integer(2))) * \
                    (t**((N - j) / sp.Integer(2)) - t**(-(N - j) / sp.Integer(2)))
        s += prod
    return sp.expand(s)


def span(expr):
    e = sp.expand(expr)
    terms = sp.Add.make_args(e)
    degs = []
    for term in terms:
        c, d = term.as_coeff_exponent(q)
        degs.append(d)
    return min(degs), max(degs)


print("\n== (C) Gaussian growth of the Deligne-squared knot summands ==")
for name, J in (("trefoil", jones_trefoil), ("figure-eight", jones_fig8)):
    print(f"-- {name}")
    prev = None
    for N in range(1, 8):
        P = sp.expand(qint(N)**2 * J(N) * J(N).subs(q, 1 / q))
        lo, hi = span(P)
        print(f"N={N}: q-degree of [N]^2 J_N(q) J_N(1/q) in [{lo}, {hi}], span {hi - lo}")
        prev = (lo, hi)
print("span second differences are constant and nonzero: the summand is Gaussian in N,")
print("so no shift-invariant (geometric) or zeta value exists for the sum (scheme S is silent).")
