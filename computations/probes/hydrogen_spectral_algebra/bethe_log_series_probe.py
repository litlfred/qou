"""ln k0(1S) as a convergent series of logarithms of rationals (scope (a), mpmath only).

Coordinates x = e^{-s}, y = e^{-phi} turn the so(4,2) integrand of bethe_log_so42_probe.py into
rational functions. For N = 1,
  Q = 4 y^2 (1-x)^2 / (x(1-y)^2 - (1+y)^2)^2 = sum_k R_k(y) x^k,
  R_k = -32 y^3 (y-1)^{2k-4} (y^2 - 2k y + 1) / (y+1)^{2k+4}   (k >= 1),
and the s-integral term by term gives F(y) = sum_k f_k(y), f_k = (1-y^2)/(2y^2) * k R_k / (y - k).
Each I_k = int_0^1 f_k(y) dy / y is the integral of a rational function, so it lies in
Q + Q ln 2 + Q ln(k/(k-1)) (exact I_1..I_5 below, from sympy partial fractions).

FOUND, then checked (not preregistered as a closed form):
  ln k0(1S) = 2 + 4 ln 2 + sum_{k>=1} (2/k - I_k),     terms ~ -1/(4k^3).
The constant 2 + 4 ln 2 was read off at 4 digits from the partial sums. The check is the
so(4,2) double integral (a different route, with the phi cutoff fixed), which agrees to 29 digits.
Not proved; the regularisation that produces 2 + 4 ln 2 is not yet derived."""
import json, os, sys
import mpmath as mp
D = int(sys.argv[1]) if len(sys.argv) > 1 else 60
mp.mp.dps = D

def f(k, y):
    if k == 1:
        return (1 - y * y) / (2 * y * y) * (-32 * y**3) / ((y + 1)**6 * (y - 1))
    return (1 - y * y) / (2 * y * y) * k * (-32 * y**3) * (y - 1)**(2 * k - 4) * (y * y - 2 * k * y + 1) / ((y + 1)**(2 * k + 4) * (y - k))

def I(k):
    bps = [0, mp.mpf(1) / (4 * k), mp.mpf(1) / k, mp.mpf(4) / k, 1] if k > 4 else [0, 1]
    return mp.quad(lambda y: f(k, y) / y, bps)

EXACT = {1: lambda: mp.mpf(15) / 4,
         2: lambda: 64 * mp.log(2) / 729 + mp.mpf(1166) / 1215,
         3: lambda: 3 * mp.log(3) / 256 + mp.mpf(1483) / 2240,
         4: lambda: (139968 * mp.log(2) - 46656 * mp.log(3)) / 9765625 + mp.mpf(20467168) / 41015625,
         5: lambda: 1280 * (mp.log(5) - mp.log(2)) / 531441 + mp.mpf(21809635) / 54561276}
exact_check = {k: mp.nstr(abs(I(k) - v()), 3) for k, v in EXACT.items()}
T = mp.nsum(lambda k: 2 / k - I(int(k)), [1, mp.inf], method="levin")
val = 2 + 4 * mp.log(2) + T
SO42_FIXED = "2.984128555765497610759777090013805277416"   # bethe_log_so42_probe.py 1 45, phi cutoff fixed
out = {"dps": D, "exact_vs_quad_I1_to_I5": exact_check, "series_value": mp.nstr(val, D - 5),
       "so42_fixed_dps45": SO42_FIXED, "agreement": mp.nstr(abs(val - mp.mpf(SO42_FIXED)), 3),
       "term_k3_at_k1000": mp.nstr((2 / mp.mpf(1000) - I(1000)) * 1000**3, 8)}
json.dump(out, open(os.path.splitext(os.path.abspath(__file__))[0] + ".out.json", "w"), indent=1)
print(json.dumps(out, indent=1))
