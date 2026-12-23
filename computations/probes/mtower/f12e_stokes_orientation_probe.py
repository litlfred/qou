"""F12e: is the slot statistic S2 the same choice as the Stokes sector / orientation, and does
any derived principle select either?  Pre-registered in f12e_preregistration.md.

mpmath at the proton q0 (no float64). Objects: p = q^-2, K_m = q^-(2m+1),
  E(x) = prod_m (1 + x K_m)      exclusion slot product (tower term f = h ln E)
  B(x) = prod_m (1 - x K_m)^-1   bosonic slot product
  theta(x) = sum_n p^(n^2/2) x^n,  (p;p)_inf.
Chart fugacities: F11b/F11c committed outputs (claude/mtower-f11-consistency), never AME.

Run from the repository root:
    python3 computations/probes/mtower/f12e_stokes_orientation_probe.py
"""
import mpmath as mp
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parents[3] / "computations" / "substrate"))  # registry
from q_parameter import Q_MP  # noqa: E402  (proton pin, 71 digits)

with mp.workdps(max(60, mp.mp.dps)):
    q = +Q_MP  # proton pin (registry)
    p = q ** -2
    NT = 4000  # product/series truncation; p^NT is far below 1e-60


    def K(m):
        return q ** (-(2 * m + 1))


    def E(x):
        return mp.fprod(1 + x * K(m) for m in range(NT))


    def B(x):
        return 1 / mp.fprod(1 - x * K(m) for m in range(NT))


    def theta(x):
        return mp.fsum(p ** (mp.mpf(n) ** 2 / 2) * x ** n for n in range(-NT // 20, NT // 20 + 1))


    pp = mp.fprod(1 - p ** (m + 1) for m in range(NT))
    ok = fail = 0


    def check(name, cond):
        global ok, fail
        print(("  PASS " if cond else "  FAIL ") + name)
        ok += bool(cond)
        fail += (not cond)


    def rel(a, b):
        return abs(a - b) / max(abs(a), abs(b))


    xs = [mp.mpf(v) for v in ("0.3", "0.9", "1.0", "1.7", "4.2")]
    print(f"q0 = {mp.nstr(q, 20)}   p = q^-2 = {mp.nstr(p, 20)}   (p;p)_inf = {mp.nstr(pp, 20)}")

    print("\n== Q1 exact relations ==")
    check("(i)  E(x) B(-x) = 1                       (S2 is x -> -x with f -> -f)",
          all(rel(E(x) * B(-x), 1) < mp.mpf(10) ** -50 for x in xs))
    check("(ii) Jacobi triple product E(x)E(1/x) = theta(x)/(p;p)  (O is f -> Theta - f)",
          all(rel(E(x) * E(1 / x), theta(x) / pp) < mp.mpf(10) ** -50 for x in xs))
    check("(iii) composite: B(-1/x) theta(x) = (p;p) E(x)  (exclusion at x = bosonic at -1/x, mod theta)",
          all(rel(B(-1 / x) * theta(x), pp * E(x)) < mp.mpf(10) ** -50 for x in xs))
    print("  Mod theta, with F = ln E:  O: F(x) -> -F(x),  S2: F(x) -> -F(-x).")
    print("  They generate {F(x), -F(x), -F(-x), F(-x)} = Z2 x Z2: two independent choices.")
    check("S2 differs from O on x > 0: at x = 0.9, -ln E(-x) != -ln E(x)",
          rel(-mp.log(E(-mp.mpf("0.9"))), -mp.log(E(mp.mpf("0.9")))) > mp.mpf("0.1"))

    print("\n== Q2(a) positivity / analyticity on the fugacity half-line x > 0 ==")
    check("E(x) > 0 at sampled x > 0 (entire, all zeros at x = -q^(2m+1) < 0)", all(E(x) > 0 for x in xs))
    print(f"  B(x) has poles at x = q^(2m+1): {', '.join(mp.nstr(q ** (2 * m + 1), 8) for m in range(4))}, ...")
    check("B(x) < 0 just above the first pole (x = 1.2 > q): ln B is not real there",
          B(mp.mpf("1.2")) < 0)
    chart = {  # F11b/F11c committed outputs, link chart, K = 1..4
        "p": ["1.34345850457", "1.03001322206", "1.39577321978", "3.71609288849"],
        "n": ["1.59044958441", "1.49075927449", "3.15939265356", "15.957277017"],
        "bond.p": ["2.70416942043", "1.58220850242", "2.0227620435", "5.84787178077"],
        "bond.n": ["3.19936471742", "2.26477205084", "4.34996689918", "22.5582486127"],
        "G": ["4.03789202151", "2.228429843", "1.506640449", "0.5278072968"],
        "bond.G": ["8.10758168249", "3.267810496", "1.571502768", "0.3836208377"]}
    allr = [mp.mpf(v) for vs in chart.values() for v in vs]
    over_r = sum(1 for r in allr if r >= q)
    over_inv = sum(1 for r in allr if 1 / r >= q)
    print(f"  chart fugacities: {len(allr)} values r~ in [{mp.nstr(min(allr), 6)}, {mp.nstr(max(allr), 6)}]")
    print(f"  orientation r   : {over_r}/{len(allr)} at or above the first bosonic pole q")
    print(f"  orientation 1/r : {over_inv}/{len(allr)} at or above q")
    check("bosonic slot product fails (crosses a pole) in BOTH orientations on the chart's own data",
          over_r > 0 and over_inv > 0)
    pn = [mp.mpf(v) for k in ("p", "n", "bond.p", "bond.n") for v in chart[k]]
    print(f"  but on the p, n and bond.p/n pieces alone: orientation 1/r has "
          f"{sum(1 for r in pn if 1 / r >= q)}/{len(pn)} at or above q (only the G pieces cross);")
    print("  so the chart data exclude bosonic+r, and exclude bosonic+1/r only through the G pieces.")
    check("Q2(a) does NOT select the orientation: E(x) and E(1/x) are both positive for all sampled x",
          all(E(x) > 0 and E(1 / x) > 0 for x in xs))

    print("\n== Q2(c,d) Stokes data of the q-difference equation ==")
    check("E(q^2 x) = (1 + q x) E(x)  (first order, rank 1)", all(rel(E(q * q * x), (1 + q * x) * E(x)) < mp.mpf(10) ** -50 for x in xs))
    print("  Rank 1 => one slope => Ramis-Sauloy-Zhang dim F = sum_{i<j} r_i r_j (mu_j - mu_i) = 0:")
    print("  no analytic Stokes moduli. The solution at 0 (E) and at infinity (theta/((p;p) E(1/x))) are")
    print("  both convergent (|q| > 1), so there is no divergent series for a q-Borel sum to resolve.")
    print(f"\n  PASS {ok}  FAIL {fail}")
