"""F12e item 6: is the SIGN of the tower functional (S <= 0 vs D = -S >= 0) the same datum as the
orientation, the S2 statistic, the Stokes sector or R vs R^-1?  mpmath at the proton q0, 60 dps.

f(x) = h ln E(x), E(x) = prod (1 + x q^-(2m+1)), g(x) = f(x) - f(1); x_k = 1/R^_k <= 1 (F10k).
S = Sum w_k g(x_k) <= 0, D = -S. Theta(x) = h (ln theta(x) - ln (p;p)), p = q^-2.
Illustration data: F11b/F11c committed link-chart r~_k (K = 1..4), w_k = tau(P_k) = [k+1]/[2]^k.
No AME value is used.

Run from the repository root:
    python3 computations/probes/mtower/f12e_sign_probe.py
"""
import mpmath as mp
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parents[3] / "computations" / "substrate"))  # registry
from q_parameter import Q_MP  # noqa: E402  (proton pin, 71 digits)

with mp.workdps(max(60, mp.mp.dps)):
    q = +Q_MP  # proton pin (registry)
    p, h = q ** -2, q - 1 / q
    NT = 4000
    E = lambda x: mp.fprod(1 + x * q ** (-(2 * m + 1)) for m in range(NT))
    f = lambda x: h * mp.log(E(x))
    g = lambda x: f(x) - f(1)
    th = lambda x: mp.fsum(p ** (mp.mpf(n) ** 2 / 2) * x ** n for n in range(-200, 201))
    pp = mp.fprod(1 - p ** (m + 1) for m in range(NT))
    Th = lambda x: h * (mp.log(th(x)) - mp.log(pp))
    br = lambda n: (q ** n - q ** -n) / h
    ok = fail = 0


    def check(name, c):
        global ok, fail
        print(("  PASS " if c else "  FAIL ") + name)
        ok += bool(c); fail += (not c)


    xs = [mp.mpf(v) for v in ("0.05", "0.3", "0.7", "0.99")]
    print("== orientation acts on the vacuum-subtracted g as  g(1/x) = -g(x) + [Theta(x) - Theta(1)] ==")
    check("Theta(1) = 2 f(1)  (E(1)^2 = theta(1)/(p;p))", abs(Th(1) - 2 * f(1)) < mp.mpf(10) ** -45)
    check("g(1/x) + g(x) = Theta(x) - Theta(1) at x = 0.05, 0.3, 0.7, 0.99",
          all(abs(g(1 / x) + g(x) - (Th(x) - Th(1))) < mp.mpf(10) ** -45 for x in xs))
    check("Theta(x) - Theta(1) >= 0 (theta symmetric, x^n + x^-n >= 2)", all(Th(x) - Th(1) >= 0 for x in xs))
    print("  => S evaluated in the other orientation = D + DeltaTheta, DeltaTheta = Sum w_k [Theta(x_k) - Theta(1)] >= 0")

    print("\n== S2 does not flip the sign: bosonic g_B(x) = -f(-x) + f(-1) on x in (0,1] ==")
    gB = lambda x: -f(-x) + f(-1)
    for x in xs:
        print(f"  x = {mp.nstr(x, 3):>5}:  exclusion g = {mp.nstr(g(x), 10):>14}   bosonic g_B = {mp.nstr(gB(x), 10):>14}")
    check("exclusion and bosonic both <= 0 on (0,1]: S2 preserves the S sign", all(g(x) <= 0 and gB(x) <= 0 for x in xs))

    print("\n== Illustration on the F11 link chart (x_k = 1/r~_k, w_k = tau(P_k)); not production ==")
    chart = {"p": ["1.34345850457", "1.03001322206", "1.39577321978", "3.71609288849"],
             "n": ["1.59044958441", "1.49075927449", "3.15939265356", "15.957277017"],
             "bond.p": ["2.70416942043", "1.58220850242", "2.0227620435", "5.84787178077"],
             "bond.n": ["3.19936471742", "2.26477205084", "4.34996689918", "22.5582486127"]}
    w = [br(k + 1) / br(2) ** k for k in range(1, 5)]
    S, DT = {}, {}
    for nm, rs in chart.items():
        xk = [1 / mp.mpf(r) for r in rs]
        S[nm] = mp.fsum(wk * g(x) for wk, x in zip(w, xk))
        DT[nm] = mp.fsum(wk * (Th(x) - Th(1)) for wk, x in zip(w, xk))
        print(f"  {nm:>6}:  S = {mp.nstr(S[nm], 10):>14}  D = {mp.nstr(-S[nm], 10):>14}  DeltaTheta = {mp.nstr(DT[nm], 10):>14}"
              f"   S_r = D + DeltaTheta = {mp.nstr(-S[nm] + DT[nm], 10)}")
    for Y in ("p", "n"):
        bS, bT = S[Y] - S["bond." + Y], DT[Y] - DT["bond." + Y]
        print(f"  bond {Y}: b_S = {mp.nstr(bS, 10)}   b_D = {mp.nstr(-bS, 10)}   b_DeltaTheta = {mp.nstr(bT, 10)}"
              f"   b(S_r) = b_D + b_DeltaTheta = {mp.nstr(-bS + bT, 10)}")

    print("\n== R vs R^-1 is the sign of the Hecke parameter: Rhat^-1 satisfies X^2 = -h X + 1 ==")
    R = mp.matrix([[0, 1], [1, h]]); Ri = R ** -1
    check("Rhat^-1 ^2 = -h Rhat^-1 + 1", mp.norm(Ri * Ri - (-h * Ri + mp.eye(2))) < mp.mpf(10) ** -50)
    print("  f = h ln E carries h as its prefactor, so h -> -h flips S <-> D AT THE PREFACTOR ONLY;")
    print("  E and R^_k also depend on q, so the mirror (q -> 1/q) is not just this sign: OPEN-with-route.")
    print(f"\n  PASS {ok}  FAIL {fail}")
