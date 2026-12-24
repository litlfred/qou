"""PREREGISTRATION.md (issue #12704). Diagnostic only, scope (b) for the transform, nothing wired.

The deuteron-wall series f(x) = sum_n a_n x^n, a_n = Z_n(q0)/n, and its q-Borel transform with
divisor q0^{n^2}, phi(xi) = sum_n b_n xi^n, b_n = a_n / q0^{n^2} (beans qou-hok7, qou-ix0x).

P1  H_min(n) = min_{lambda |- n} sum of hook lengths, closed form (greedy antidiagonals).
P2  deg Z_n = n^2 - H_min(n), top coefficient >= 1 (Stanley's q-hook-length formula; exact
    integer polynomials against the transfer operator).
P6  divergence certificate at the 2026-08-21 couplings: certified lower bound of one term.
P7  root test b_n^{1/n} with exact Z_n(q0) as Arb balls.

Exact only: Python integers, Fraction, python-flint arb balls (q0 = qou_substrate.exact.q0_ball).
Usage: python3 probe.py
"""
import json
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped  # noqa: E402,F401
import os
import sys
from collections import defaultdict
from fractions import Fraction as Q

HERE = os.path.dirname(os.path.abspath(__file__))
R = os.path.join(HERE, "..", "..", "..")
sys.path[:0] = [os.path.join(R, "tools", "qou-substrate", "python")]
from flint import arb, ctx, fmpz_poly  # noqa: E402

PREC = 400
ctx.prec = PREC
from qou_substrate.exact import q0_ball  # noqa: E402


# ---------------------------------------------------------------- partitions and hooks
def partitions(n, maxpart=None):
    if maxpart is None:
        maxpart = n
    if n == 0:
        yield ()
        return
    for k in range(min(n, maxpart), 0, -1):
        for rest in partitions(n - k, k):
            yield (k,) + rest


def conjugate(lam):
    return tuple(sum(1 for p in lam if p > j) for j in range(lam[0])) if lam else ()


def hooks(lam):
    lc = conjugate(lam)
    return [lam[i] - j + lc[j] - i - 1 for i in range(len(lam)) for j in range(lam[i])]


def n_of(lam):
    return sum(i * p for i, p in enumerate(lam))


def tri(m):
    return m * (m + 1) // 2


def hmin_closed(n):
    """P1: n + (m-1)m(m+1)/3 + m(n - T_m), m the largest integer with T_m <= n."""
    m = 0
    while tri(m + 1) <= n:
        m += 1
    return n + (m - 1) * m * (m + 1) // 3 + m * (n - tri(m))


def hmin_bean(n):
    """qou-hok7, 2026-09-07: 2n - 1 + sum_{k>=2, T_k <= n-1} (n - T_k)."""
    s, k = 2 * n - 1, 2
    while tri(k) <= n - 1:
        s += n - tri(k)
        k += 1
    return s


# ---------------------------------------------------------------- exact polynomials
def zn_transfer(nmax):
    """Z_n(q) as integer polynomials {exponent: coeff} from the transfer operator of
    deuteron_wall_qborel_resummation_probe.py (cell (i,j) weight q^(j-i); a descent at
    step k weight q^(2k)). Exponents may be negative; returned as dicts."""
    def corners(lam):
        out = [(i, lam[i]) for i in range(len(lam)) if i == 0 or lam[i - 1] > lam[i]]
        out.append((len(lam), 0))
        return out

    def add(lam, i):
        return lam + (1,) if i == len(lam) else lam[:i] + (lam[i] + 1,) + lam[i + 1:]

    states = {((1,), 0): {0: 1}}
    out = {1: {0: 1}}
    for k in range(1, nmax):
        nxt = defaultdict(lambda: defaultdict(int))
        for (lam, r), poly in states.items():
            for (i, j) in corners(lam):
                e = (j - i) + (2 * k if i > r else 0)
                tgt = nxt[(add(lam, i), i)]
                for d, c in poly.items():
                    tgt[d + e] += c
        states = {s: dict(p) for s, p in nxt.items()}
        tot = defaultdict(int)
        for p in states.values():
            for d, c in p.items():
                tot[d] += c
        out[k + 1] = dict(tot)
    return out


def zn_hook(n):
    """Z_n(q) = sum_lambda q^{n(lambda') + n(lambda)} prod_{i<=n}(1-Q^i) / prod_c (1-Q^h), Q = q^2."""
    num = fmpz_poly([1])
    for i in range(1, n + 1):
        num *= fmpz_poly([1] + [0] * (2 * i - 1) + [-1])
    tot = fmpz_poly([0])
    for lam in partitions(n):
        den = fmpz_poly([1])
        for h in hooks(lam):
            den *= fmpz_poly([1] + [0] * (2 * h - 1) + [-1])
        quo, rem = divmod(num, den)
        assert rem == 0
        shift = n_of(conjugate(lam)) + n_of(lam)
        tot += quo * fmpz_poly([0] * shift + [1])
    return tot


# ---------------------------------------------------------------- Arb evaluation
def zn_ball(n, q):
    Q2 = q * q
    num = arb(1)
    for i in range(1, n + 1):
        num *= (1 - Q2 ** i)
    tot = arb(0)
    for lam in partitions(n):
        den = arb(1)
        for h in hooks(lam):
            den *= (1 - Q2 ** h)
        tot += q ** (n_of(conjugate(lam)) + n_of(lam)) * num / den
    return tot


def lower(b):
    return b.mid() - b.rad()


def main():
    res, ok = {}, {}

    # P1
    brute = {}
    for n in range(1, 31):
        brute[n] = min(sum(hooks(lam)) for lam in partitions(n))
    p1a = all(brute[n] == hmin_closed(n) for n in brute)
    p1b = all(hmin_closed(n) == hmin_bean(n) for n in range(1, 2001))
    ok["P1"] = p1a and p1b
    res["P1"] = {"brute_vs_closed_n_le_30": p1a, "closed_vs_bean_n_le_2000": p1b,
                 "H_min_1_to_12": [hmin_closed(n) for n in range(1, 13)]}
    print("P1 closed form of H_min:", "PASS" if ok["P1"] else "FAIL")

    # P2
    NP = 14
    tr = zn_transfer(NP)
    p2 = True
    rows = []
    for n in range(1, NP + 1):
        hk = zn_hook(n)
        coeffs = [int(c) for c in hk.coeffs()]
        as_dict = {d: c for d, c in enumerate(coeffs) if c}
        same = as_dict == {d: c for d, c in tr[n].items() if c}
        deg = len(coeffs) - 1
        top = coeffs[-1]
        p2 &= same and deg == n * n - hmin_closed(n) and top >= 1 and min(as_dict) >= 0
        rows.append({"n": n, "transfer_eq_hook": same, "deg": deg,
                     "n2_minus_Hmin": n * n - hmin_closed(n), "top_coeff": top,
                     "Z_n(1)": sum(coeffs)})
    ok["P2"] = p2
    res["P2"] = rows
    print("P2 deg Z_n = n^2 - H_min, transfer operator = hook formula (n <= 14):",
          "PASS" if p2 else "FAIL")

    # P6
    q = q0_ball(PREC)
    hbar = 1 - 1 / q
    couplings = {"hbar_q^2": hbar ** 2, "hbar_q": hbar, "ln_q0": q.log()}
    windows = {"hbar_q^2": (50, 62), "hbar_q": (28, 38), "ln_q0": (28, 38)}
    p6 = {}
    for name, x in couplings.items():
        first = None
        for n in range(1, 400):
            term = q ** (n * n - hmin_closed(n)) * x ** n / n
            if lower(term) > 10 ** 6:
                first = n
                break
        lo, hi = windows[name]
        t = q ** (first * first - hmin_closed(first)) * x ** first / first
        p6[name] = {"x": x.str(20), "first_n_term_lower_bound_ge_1e6": first,
                    "window": [lo, hi], "in_window": lo <= first <= hi,
                    "certified_term_lower_bound": lower(t).str(10)}
        print(f"P6 x={name}: first n with q0^(n^2-H_min) x^n/n >= 1e6 is n={first}"
              f" (window {lo}-{hi}: {'in' if lo <= first <= hi else 'MISS'})")
    ok["P6_windows"] = all(v["in_window"] for v in p6.values())
    res["P6"] = p6

    # P7
    NR = 40
    roots = {}
    for n in range(10, NR + 1):
        b = zn_ball(n, q) / n / q ** (n * n)
        roots[n] = b.log() / n
    dec = all(lower(roots[n] - roots[n + 1]) > 0 for n in range(20, NR))
    thr = arb(1000) / 955
    below = [n for n in range(10, NR + 1)
             if (roots[n].exp() - thr).mid() + (roots[n].exp() - thr).rad() < 0]
    ok["P7_decreasing_20_40"] = dec
    ok["P7_below_1.047_by_40"] = bool(below) and below[0] <= 40
    res["P7"] = {"root_b_n": {n: roots[n].exp().str(8) for n in roots},
                 "decreasing_on_20_40": dec, "first_n_below_1/0.955": below[0] if below else None}
    print("P7 root test b_n^(1/n):",
          ", ".join(f"{n}:{roots[n].exp().str(5)}" for n in range(10, NR + 1, 5)))
    print("   decreasing on 20..40:", dec, "; first n below 1/0.955:",
          below[0] if below else None)

    witness = {"probe": "computations/probes/qborel_deuteron_wall_entire/probe.py",
               "preregistration": "PREREGISTRATION.md", "issue": 12704,
               "q0": q.str(30), "arb_prec_bits": PREC, "results": res, "checks": ok}
    _awj(os.path.join(HERE, "qborel-deuteron-wall-entire.witness.json"),
         dict(sorted(q0_stamped(witness, "proton").items())), indent=1, default=str)
    print("checks:", ok)
    return 0 if ok["P1"] and ok["P2"] else 1


if __name__ == "__main__":
    raise SystemExit(main())
