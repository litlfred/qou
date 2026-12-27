"""Hydrogen radial dipole elements and static polarizability, exact, no fitted input.
Preregistered: docs/audits/diatomic/2026-12-19-hydrogen-dipole-polarizability-preregistration.md (D1-D5).
Scope (a). Atomic units, a0 = 1. sympy exact arithmetic; mpmath only for the long bound-state sum."""
import json, sys
import sympy as sp
from sympy import Rational as Q, sqrt, factorial, exp, integrate, oo, symbols, simplify
from sympy.physics.hydrogen import R_nl
import pathlib
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[2] / "tools/qou-substrate/python"))
import mpmath as mp
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

r = symbols("r", positive=True)

def exact_elem(n, l, n2, l2):
    return simplify(integrate(r**3 * R_nl(n, l, r, 1) * R_nl(n2, l2, r, 1), (r, 0, oo)))

def gordon(n, l, n2, l2):
    """Gordon closed form for <n l | r | n' l-1> radial integral, n != n', mpmath."""
    assert l2 == l - 1 and n != n2
    n, l, n2 = mp.mpf(n), mp.mpf(l), mp.mpf(n2)
    x = -4 * n * n2 / (n - n2) ** 2
    F = lambda a, b: mp.hyp2f1(a, b, 2 * l, x)
    pre = (-1) ** int(n2 - l) / (4 * mp.factorial(2 * l - 1)) * mp.sqrt(
        mp.factorial(n + l) * mp.factorial(n2 + l - 1) / (mp.factorial(n - l - 1) * mp.factorial(n2 - l)))
    pre *= (4 * n * n2) ** (l + 1) * (n - n2) ** (n + n2 - 2 * l - 2) / (n + n2) ** (n + n2)
    t = F(-n + l + 1, -n2 + l) - ((n - l - 1) * (n2 - l) / ((n + l) * (n2 + l - 1))) * ((n - n2) / (n + n2)) ** 2 * F(-n + l - 1, -n2 + l)
    return pre * t

out = {"D1": [], "D3": {}, "D4": {}, "D5": {}}
set_compute_dps()
# D1: Gordon vs exact integral, n,n' <= 4, l' = l-1, n != n'
bad = 0
for n in range(1, 5):
    for l in range(1, n):
        for n2 in range(1, 5):
            l2 = l - 1
            if n2 <= l2 or n2 == n: continue
            ex = exact_elem(n, l, n2, l2)
            g = gordon(n, l, n2, l2)
            ok = abs(mp.mpf(sp.N(ex, 30)) - g) < mp.mpf(10) ** -20
            bad += (not ok)
            out["D1"].append({"n": n, "l": l, "n2": n2, "l2": l2, "exact": str(ex), "gordon": mp.nstr(g, 18), "match": bool(ok)})
out["D1_mismatches"] = bad
out["D2_2p_1s"] = str(sp.nsimplify(exact_elem(2, 1, 1, 0)))

# D3, D4: Dalgarno-Lewis in the k=1 Sturmian basis at l=1:  (H0 - E0) S_n = (n-1) S_n / r
def S(n):  # Sturmian S_{n,1} = r e^{-r} L^{3}_{n-2}(2r)
    return r * exp(-r) * sp.assoc_laguerre(n - 2, 3, 2 * r)
rhs = -2 * r**2 * exp(-r) / sqrt(3)          # -r * (r R_10 / sqrt3), R_10 = 2 e^{-r}
N = 6
c = symbols("c2:%d" % (N + 1))
resid = sp.expand(sum(c[i] * (i + 1) * S(i + 2) for i in range(N - 1)) - rhs) * exp(r)
sol = sp.solve(sp.Poly(sp.expand(resid), r).all_coeffs(), c, dict=True)[0]
nonzero = {str(k): str(v) for k, v in sol.items() if v != 0}
free = [str(x) for x in c if x not in sol]
out["D3"] = {"nonzero_coefficients": nonzero, "unsolved_symbols": free}
g = sum(sol.get(c[i], 0) * S(i + 2) for i in range(N - 1))
E2 = integrate(r**2 * (r * 2 * exp(-r) / sqrt(3)) * g, (r, 0, oo))
alpha = sp.simplify(-2 * E2)
out["D4"] = {"alpha": str(alpha), "equals_9_over_2": bool(alpha == Q(9, 2))}

# D5: bound-state sum with the closed form |<n p|r|1s>|^2 = 2^8 n^7 (n-1)^(2n-5) / (n+1)^(2n+5)
# (Gordon specialised to n'=1; checked here against the exact integral for n = 2..6 before use).
def sq(n):
    return sp.Rational(2**8 * n**7 * (n - 1)**(2 * n - 5), (n + 1)**(2 * n + 5)) if n > 2 else sp.Rational(2**8 * 2**7, 3**9)
chk = all(sp.simplify(exact_elem(n, 1, 1, 0)**2 - sq(n)) == 0 for n in range(2, 7))
out["D1_1s_np_closed_form_verified_n2_6"] = bool(chk)
set_compute_dps()
tot = mp.mpf(0)
for n in range(2, 51):
    dE = (1 - mp.mpf(1) / n**2) / 2
    tot += 2 * mp.mpf(sq(n).p) / mp.mpf(sq(n).q) / 3 / dE
out["D5"] = {"bound_sum_n_le_50": mp.nstr(tot, 12), "fraction_of_9_over_2": mp.nstr(tot / mp.mpf("4.5"), 8)}
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
json.dump(out, open(sys.argv[1] if len(sys.argv) > 1 else "/tmp/hdp.json", "w"), indent=1, default=_mpf_strict_json_default)
