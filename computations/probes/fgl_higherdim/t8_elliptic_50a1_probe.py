"""T8 elliptic curve 50a1: y^2 + xy + y = x^3 - x - 2. Exact integers / Fractions only. See PREREGISTRATION.md."""
from fractions import Fraction
import sympy as sp

res = {}


def chk(name, cond):
    res[name] = bool(cond)
    print(name, 'PASS' if cond else 'FAIL')


PRIMES = [p for p in range(2, 61) if sp.isprime(p)]


def count_general(p, a1, a2, a3, a4, a6):
    """#E(F_p) incl. infinity for y^2 + a1 xy + a3 y = x^3 + a2 x^2 + a4 x + a6 (naive affine count + 1)."""
    n = 1
    for x in range(p):
        for y in range(p):
            if (y * y + a1 * x * y + a3 * y - (x**3 + a2 * x * x + a4 * x + a6)) % p == 0:
                n += 1
    return n


def disc(a1, a2, a3, a4, a6):
    b2 = a1 * a1 + 4 * a2
    b4 = 2 * a4 + a1 * a3
    b6 = a3 * a3 + 4 * a6
    b8 = a1 * a1 * a6 + 4 * a2 * a6 - a1 * a3 * a4 + a2 * a3 * a3 - a4 * a4
    return -b2 * b2 * b8 - 8 * b4**3 - 27 * b6 * b6 + 9 * b2 * b4 * b6, (b2, b4, b6, b8)


E = (1, 0, 1, -1, -2)
D, bs = disc(*E)
print('discriminant of the model =', D, '=', sp.factorint(D), ' b2,b4,b6,b8 =', bs)
bad = sorted(sp.factorint(abs(D)).keys())
chk('E1a_bad_primes_are_2_and_5_only', bad == [2, 5])

# completed-square model Y^2 = f(x) with exact rational coefficients: Y = y + (a1 x + a3)/2
# y^2 + (x+1) y = x^3 - x - 2  ->  (y+(x+1)/2)^2 = x^3 - x - 2 + (x+1)^2/4
fco = [Fraction(-7, 4), Fraction(-1, 2), Fraction(1, 4), Fraction(1)]  # constant, x, x^2, x^3
check_poly = sp.expand(sp.Symbol('x')**3 - sp.Symbol('x') - 2 + (sp.Symbol('x') + 1)**2 / 4 - sum(sp.Rational(c.numerator, c.denominator) * sp.Symbol('x')**i for i, c in enumerate(fco)))
chk('E2_completed_square_model_exact', check_poly == 0)


def hasse_coeff(f, p):
    """coefficient of x^(p-1) in f^((p-1)/2) mod p; f rational coeffs invertible mod p (p odd, p != 2)."""
    fm = [(c.numerator * pow(c.denominator, -1, p)) % p for c in f]
    poly = [1]
    for _ in range((p - 1) // 2):
        new = [0] * (len(poly) + len(fm) - 1)
        for i, a in enumerate(poly):
            for j, b in enumerate(fm):
                new[i + j] = (new[i + j] + a * b) % p
        poly = new
    return poly[p - 1] if p - 1 < len(poly) else 0


rows = []
allhasse = True
allbound = True
for p in PRIMES:
    n = count_general(p, *E)
    ap = p + 1 - n
    good = p not in bad
    ss = (ap % p == 0)
    if good:
        allbound &= (ap * ap <= 4 * p)
    h = None
    if good and p > 2:
        h = hasse_coeff(fco, p)
        allhasse &= ((ap - h) % p == 0)
    rows.append((p, n, ap, 'bad' if not good else ('supersingular' if ss else 'ordinary'), h))
print('p   #E(F_p)  a_p  class           Hasse-coeff mod p (should == a_p mod p)')
for p, n, ap, cl, h in rows:
    print(f'{p:<3} {n:<7}  {ap:<4} {cl:<14}  {h if h is not None else "-"}   (a_p mod p = {ap % p})')
chk('E1b_Hasse_bound_integers_at_good_primes', allbound)
chk('E2b_a_p_equals_Hasse_invariant_mod_p_all_odd_good_primes', allhasse)
good_rows = [r for r in rows if r[3] != 'bad']
ordinary = [r[0] for r in good_rows if r[3] == 'ordinary']
supers = [r[0] for r in good_rows if r[3] == 'supersingular']
print('ordinary good primes <=60:', ordinary)
print('supersingular good primes <=60:', supers)
chk('E3_at_least_one_ordinary_good_prime', len(ordinary) > 0)
# E4: unit-root=1 impossible
chk('E4_a_p=p+1_never_satisfies_Hasse_(p>=2)', all((p + 1)**2 > 4 * p for p in PRIMES))
# bad primes: reduction type via c4
b2, b4, b6, b8 = bs
c4 = b2 * b2 - 24 * b4
print('c4 =', c4, ' factor', sp.factorint(abs(c4)))
for p in bad:
    print(f'   bad prime {p}: p | c4 ? {c4 % p == 0}  ->', 'additive (p|c4)' if c4 % p == 0 else 'multiplicative (p∤c4)')

# decoys
def ss_pattern(a4, a6, cond, label):
    ok = True
    for p in PRIMES:
        if p <= 3:
            continue
        n = count_general(p, 0, 0, 0, a4, a6)
        ap = p + 1 - n
        ok &= ((ap % p == 0) == cond(p))
    chk(label, ok)


ss_pattern(-1, 0, lambda p: p % 4 == 3, 'decoy_y2=x3-x_supersingular_iff_p=3_mod_4')
ss_pattern(0, 1, lambda p: p % 3 == 2, 'decoy_y2=x3+1_supersingular_iff_p=2_mod_3')
print('SUMMARY', res)
print('ALL PASS' if all(res.values()) else 'SOME FAIL')
