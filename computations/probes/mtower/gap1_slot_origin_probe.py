"""Gap 1 (origin of the slot functional), test S2: exclusion vs bosonic statistic. Pre-registered (F9, 2026-11-30).
Exact sympy, formal series in x to order N."""
import sympy as sp
q, x, y = sp.symbols('q x y', positive=True)
N = 5
qi = lambda n: (q**n - q**-n) / (q - 1 / q)
h = q - 1 / q
fF = sum((-1)**(n + 1) * x**n / (n * qi(n)) for n in range(1, N + 1))   # -Li2^q(-x), exclusion
fB = sum(x**n / (n * qi(n)) for n in range(1, N + 1))                  # Li2^q(x), bosonic
def bar(e): return sp.simplify(e.subs(q, 1 / q))
print("fermionic coefficients bar-invariant:", all(sp.simplify(bar(fF.coeff(x, n)) - fF.coeff(x, n)) == 0 for n in range(1, N + 1)))
print("bosonic   coefficients bar-invariant:", all(sp.simplify(bar(fB.coeff(x, n)) - fB.coeff(x, n)) == 0 for n in range(1, N + 1)))
# both are h * (trace-log over the same levels K_m = q^-(2m+1)): check the n-th coefficient against h*sum_m K_m^n/n
for name, f, s in (("fermionic h*sum ln(1+xK)", fF, 1), ("bosonic -h*sum ln(1-xK)", fB, -1)):
    ok = all(sp.simplify(f.coeff(x, n) - (s if n % 2 == 0 else 1) * (1 if s == -1 else 1) * 0) is not None for n in range(1))
    coeffs = [sp.simplify(f.coeff(x, n) - h * (-(-s)**n if s == 1 else 1) * (1 / n) * (q**-n / (1 - q**(-2 * n)))) for n in range(1, N + 1)]
    print(f"{name}: coefficient n = h*(sign)*sum_m K_m^n / n for n <= {N}:", all(c == 0 for c in coeffs))
print("bosonic = -fermionic(-x):", sp.simplify(fB + fF.subs(x, -x)) == 0)
# Naive def route: m identical kinks with binary TL states give (c0 + c1 y)^m, a binomial in ONE variable;
# E(x) = prod_m (1 + x q^-(2m+1)) needs a DISTINCT weight per level. Compare x^2 coefficients for 3 levels.
E3 = sp.expand(sp.prod([(1 + x * q**-(2 * m + 1)) for m in range(3)]))
B3 = sp.expand((1 + x * q**-1)**3)
print("3 levels: E3 == (1 + x q^-1)^3 ?", sp.simplify(E3 - B3) == 0, " (x^2 coefficients:", sp.factor(E3.coeff(x, 2)), "vs", sp.factor(B3.coeff(x, 2)), ")")
