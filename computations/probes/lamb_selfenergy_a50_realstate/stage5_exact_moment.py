"""Stage 5 of the real-state route: the moment K of the LITERATURE cut, in closed form.

Bean qou-l5re, conj:lamb-self-energy-real-state.  The conjecture states
    768 K = pi (95 + 192 ln 2),   K = Int_0^inf (g(t) - (2/3) t/(1+t)) / t^(5/2) dt,
for the real-state cut g.  Stage 3 showed numerically that g equals the cut
g_lit(t) = -Im R(-t + i0)/pi of the literature electron factor (hep-ph/9610443
eq. 3) to 1e-19 .. 1e-28.  This stage evaluates the moment of g_lit EXACTLY.  The
derivation is written out in docs/audits/2026-12-29-lamb-real-state-moment-exact.md;
this script checks each step:

  1. Closed form of g_lit (no logarithms; only arctan and square roots):
       g_lo(t) = t/pi * [pi/2 - pi t/(8(1+t)) + 2 pi/t - c(t) pi atan(sqrt t)/sqrt t]
       g_hi(t) = t/pi * [h-terms + c(t) pi atan(sqrt(t-4)/2)/sqrt t]   (t > 4 only)
       c(t) = 1/2 - t/8 + 2/t,  h = pi sqrt((t-4)/t)
     checked against stage2b's numerical Im R at sample t.
  2. The partial-fraction identities of the two integrands (sympy, exact).
  3. The two pieces with a common cutoff T:
       I1(T) = (pi/16) ln T + 7 pi/24 + o(1)
       I2(T) = -(pi/16) ln T - 43 pi/256 + (pi/4) ln 2 + o(1)
     so K = 95 pi/768 + (pi/4) ln 2 = pi (95 + 192 ln 2)/768 exactly.
  4. A 50-digit quadrature of K from the closed form, as a cross-check.

What this does NOT do: it does not show that the REAL-STATE cut equals g_lit
identically.  That pointwise identity is still numerical (stage 3), so the
conjecture is reduced, not closed.

mpmath + sympy only.  Usage: python3 stage5_exact_moment.py
"""
import json
import os
import sys

import mpmath as mp
import sympy as sp

HERE = os.path.dirname(os.path.abspath(__file__))
_SUBSTRATE_PY = os.path.abspath(os.path.join(HERE, "..", "..", "..", "tools", "qou-substrate", "python"))
if os.path.isdir(_SUBSTRATE_PY) and _SUBSTRATE_PY not in sys.path:
    sys.path.insert(0, _SUBSTRATE_PY)
sys.path.insert(0, HERE)
from qou_substrate._witness_io import _mpf_strict_json_default  # noqa: E402
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # noqa: E402
import stage2b_virtuality_dispersion as lit  # noqa: E402  (check object only)

mp.mp.dps = 50


def g_closed(t):
    """Closed form of g_lit(t) = -Im R(-t + i0)/pi (step 1)."""
    t = mp.mpf(t)
    s = mp.sqrt(t)
    c = mp.mpf(1) / 2 - t / 8 + 2 / t
    im_l = mp.pi / 2 - mp.pi * t / (8 * (1 + t)) + 2 * mp.pi / t - c * mp.pi * mp.atan(s) / s
    if t > 4:
        h = mp.pi * mp.sqrt((t - 4) / t)
        im_l += -h / 2 + h / (4 - t) - 3 * h / (2 * t)
        im_l += c * mp.pi * mp.atan(mp.sqrt(t - 4) / 2) / s
    return t * im_l / mp.pi


def gbase(t):
    return mp.mpf(2) / 3 * t / (1 + t)


def step1():
    rows, worst = [], mp.mpf(0)
    with mp.workdps(30):
        for ts in ["0.01", "0.3", "1", "3.5", "4.5", "10", "100", "10000"]:
            a = -lit.im_cut(mp.mpf(ts)) / mp.pi
            b = g_closed(ts)
            gap = abs(a - b) / abs(a)
            worst = max(worst, gap)
            rows.append({"t": ts, "g_lit_numeric": mp.nstr(a, 20), "g_closed": mp.nstr(b, 20),
                         "rel_gap": mp.nstr(gap, 3)})
    return rows, worst


def step2():
    u, th = sp.symbols("u theta", positive=True)
    t = sp.symbols("t", positive=True)
    at = sp.atan(u)
    # I1 integrand, t = u^2: (g_lo - gbase) t^(-5/2) dt
    c = sp.Rational(1, 2) - t / 8 + 2 / t
    s = sp.sqrt(t)
    g_lo = t * (sp.pi / 2 - sp.pi * t / (8 * (1 + t)) + 2 * sp.pi / t
                - c * sp.pi * sp.atan(s) / s) / sp.pi
    i1 = ((g_lo - sp.Rational(2, 3) * t / (1 + t)) * t ** sp.Rational(-5, 2)).subs(t, u ** 2) * 2 * u
    i1_pf = (at * (1 / (4 * u) - 1 / u ** 3 - 4 / u ** 5)
             + 4 / u ** 4 - 1 / (3 * u ** 2) + sp.Rational(13, 12) / (1 + u ** 2))
    ok1 = sp.simplify(i1 - i1_pf) == 0
    # after integrating by parts with A(u) = ln(u)/4 + 1/(2u^2) + 1/u^4:
    A = sp.log(u) / 4 + 1 / (2 * u ** 2) + 1 / u ** 4
    ok_A = sp.simplify(sp.diff(A, u) - (1 / (4 * u) - 1 / u ** 3 - 4 / u ** 5)) == 0
    rest = (4 / u ** 4 - 1 / (3 * u ** 2) + sp.Rational(13, 12) / (1 + u ** 2)) - A / (1 + u ** 2)
    rest_pf = 3 / u ** 4 + sp.Rational(1, 6) / u ** 2 + sp.Rational(7, 12) / (1 + u ** 2) \
        - sp.log(u) / (4 * (1 + u ** 2))
    ok_rest = sp.simplify(rest - rest_pf) == 0
    # I2 integrand, t = 4 sec^2 theta
    cs = sp.cos(th)
    w = sp.sqrt(t - 4)
    hh = sp.pi * sp.sqrt((t - 4) / t)
    g_hi = t * (-hh / 2 + hh / (4 - t) - 3 * hh / (2 * t) + c * sp.pi * sp.atan(w / 2) / s) / sp.pi
    i2 = (g_hi * t ** sp.Rational(-5, 2)).subs(t, 4 / cs ** 2) * 8 * sp.tan(th) / cs ** 2
    i2_pf = th * sp.sin(th) * (cs ** 3 + cs - 1 / cs) / 4 - (4 + cs ** 2 - 3 * cs ** 4) / 8
    pts = [sp.Rational(1, 10), sp.Rational(7, 10), sp.Rational(3, 2)]
    ok2 = all(abs(sp.N((i2 - i2_pf).subs(th, p), 40)) < sp.Float("1e-35") for p in pts)
    return {"I1_partial_fractions_exact": bool(ok1), "I1_primitive_A_exact": bool(ok_A),
            "I1_remainder_exact": bool(ok_rest), "I2_theta_form_at_3_points_1e-35": bool(ok2)}


def step3():
    """The constants, assembled exactly (sympy) from the hand evaluation."""
    pi, ln2 = sp.pi, sp.log(2)
    I1_const = sp.Rational(7, 12) * pi / 2                     # (7/12) atan(inf)
    nonth = -sp.Rational(1, 8) * (4 * pi / 2 + pi / 4 - 3 * sp.Rational(3, 16) * pi)
    th_poly = sp.Rational(1, 4) * (pi / 8 + sp.Rational(3, 64) * pi)
    th_tan = pi / 8 * ln2 + pi / 8 * ln2                       # -(1/4)Int ln cos, and Theta ln cos Theta
    I2_const = nonth + th_poly + th_tan
    K = sp.simplify(I1_const + I2_const)
    target = pi * (95 + 192 * ln2) / 768
    # each closed sub-integral, by sympy, on [0, pi/2] (all finite)
    th = sp.symbols("theta")
    checks = {
        "int_cos2": sp.integrate(sp.cos(th) ** 2, (th, 0, pi / 2)) == pi / 4,
        "int_cos4": sp.integrate(sp.cos(th) ** 4, (th, 0, pi / 2)) == 3 * pi / 16,
        "int_th_sin_cos": sp.simplify(sp.integrate(th * sp.sin(th) * sp.cos(th), (th, 0, pi / 2)) - pi / 8) == 0,
        "int_th_sin_cos3": sp.simplify(sp.integrate(th * sp.sin(th) * sp.cos(th) ** 3, (th, 0, pi / 2))
                                       - sp.Rational(3, 64) * pi) == 0,
    }
    return {"I1_constant": str(I1_const), "I2_constant": str(sp.simplify(I2_const)),
            "K_exact": str(sp.collect(sp.expand(sp.expand_log(K, force=True)), pi)), "equals_target": bool(sp.simplify(K - target) == 0),
            "sub_integrals": {k: bool(v) for k, v in checks.items()}}


def step4():
    def f(u):
        u = mp.mpf(u)
        with mp.workdps(60 + int(max(0, -12 * mp.log10(u)))):
            t = u * u
            return +((g_closed(t) - gbase(t)) * 2 / u ** 4)
    a = mp.mpf("1e-6")
    k = mp.quad(f, [a, mp.mpf("1e-3"), mp.mpf("0.5"), 1, 2, 3, 10, 100, 1000, mp.inf])
    # g - gbase = (13/30) t^2 - (167/420) t^3 + O(t^4): closes [0, a]
    k += 2 * (mp.mpf(13) / 30 * a - mp.mpf(167) / 420 * a ** 3 / 3)
    target = mp.pi * (95 + 192 * mp.log(2)) / 768
    return k, target, abs(k - target) / target


def main():
    rows, worst1 = step1()
    s2 = step2()
    s3 = step3()
    k, target, gap = step4()
    checks = {
        "closed_form_matches_literature_cut": bool(worst1 < mp.mpf("1e-15")),
        **s2,
        "exact_K_equals_target": s3["equals_target"],
        **{f"sub_{k_}": v for k_, v in s3["sub_integrals"].items()},
        "quadrature_matches_1e-25": bool(gap < mp.mpf("1e-25")),
    }
    out = {
        "probe": "lamb_selfenergy_a50_realstate/stage5_exact_moment",
        "bean": "qou-l5re",
        "conjecture": "conj:lamb-self-energy-real-state",
        "claim": "Int_0^inf (g_lit - (2/3)t/(1+t)) t^(-5/2) dt = pi (95 + 192 ln 2)/768 exactly",
        "scope": "moment of the LITERATURE cut; the pointwise identity g_real = g_lit stays numerical (stage 3)",
        "step1_rows": rows,
        "step1_worst_rel_gap": mp.nstr(worst1, 3),
        "step3": s3,
        "step4_K_quadrature": mp.nstr(k, 40),
        "step4_target": mp.nstr(target, 40),
        "step4_rel_gap": mp.nstr(gap, 3),
        "checks": checks,
        "allPassed": all(checks.values()),
    }
    print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
    out = _WB.stamp_staleness_metadata(q0_stamped(
        out,
        "independent",
        "pure QED check (exact moment K = pi*(95 + 192*ln(2))/768 of the literature 1-loop dispersion cut g_lit); no q-deformation and no read of the q0 pin",
    ), script_path=__file__, engine="mpmath", q0_anchor=False)
    with open(__file__.replace(".py", ".witness.json"), "w") as fh:
        json.dump(out, fh, indent=1, default=_mpf_strict_json_default)
    return 0 if out["allPassed"] else 1


if __name__ == "__main__":
    sys.exit(main())
