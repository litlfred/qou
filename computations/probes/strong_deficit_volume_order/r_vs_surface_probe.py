"""Is R=(B_AME+Cc)/(B_prod+Cc) a function of A^(-1/3)? (beta-thread question, diagnostic, scope a). Exact rationals and surds (exact_rows); reads binding_error_budget/rows_cache.json.

The least-squares line is computed exactly: with x = A^(-1/3), the sums are
grouped by A (sum_x = sum_A n_A A^(-1/3), and so on) and combined by the
identities S_xx = sum x^2 - n xbar^2, S_xy = sum xy - n xbar ybar,
S_yy = sum y^2 - n ybar^2."""
import sys, os
from collections import defaultdict
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sympy as sp
from fractions import Fraction
from exact_rows import X, load, pw, nstr
d = load()
cnt, ysum, Y, A_ = defaultdict(int), defaultdict(Fraction), [], []
for r in d['rows']:
    A = r['Z'] + r['N']
    if A < 16: continue
    Cc, B, Ba = Fraction(r['Cc']), Fraction(r['Bwit']), Fraction(r['Bame'])
    y = (Ba + Cc) / (B + Cc)
    cnt[A] += 1; ysum[A] += y; Y.append(y); A_.append(A)
R = lambda f: sp.Rational(f.numerator, f.denominator)  # exact, sums kept as Fractions for speed
x = {A: pw(X(A), X(-1) / 3) for A in cnt}
n = len(Y)
Sx = sp.Add(*[cnt[A] * x[A] for A in cnt], evaluate=False)
Sxx = sp.Add(*[cnt[A] * pw(X(A), X(-2) / 3) for A in cnt], evaluate=False)
Sxy = sp.Add(*[R(ysum[A]) * x[A] for A in cnt], evaluate=False)
Sy = R(sum(Y)); Syy = R(sum(y * y for y in Y))
xm, ym = Sx / n, Sy / n
sxx = Sxx - n * xm ** 2; sxy = Sxy - n * xm * ym; syy = Syy - n * ym ** 2
b = sxy / sxx; a = ym - b * xm
print("n", n, "R =", nstr(a, 5), "+", nstr(b, 5), "A^-1/3; R^2", nstr(sxy ** 2 / (sxx * syy), 4))
for lo, hi, Rm in ((16, 40, "1.09305"), (41, 90, "1.08027"), (91, 150, "1.05083"), (151, 250, "1.02644")):
    s = sorted(A for A in A_ if lo <= A <= hi); Am = s[len(s) // 2]; xA = pw(X(Am), X(-1) / 3)
    print(lo, hi, "medA", Am, "x", nstr(xA, 4), "R_band", Rm, "fit", nstr(a + b * xA, 5))
