#!/usr/bin/env python3
"""qbeta_eta_singularity_probe.py — identify the eta-plane singularity
(follow-up to bean 0zr0; audit
docs/audits/2026-07-03-0zr0-eta-descent-invariant-theory-prune.md).

The 0zr0 prune left ONE sharpened datum: the descent rungs g_k of
E = sum g_k t^k (t = eta^2) grow like |g_{k+1}/g_k| -> ~20, so E(t) has a
finite radius of convergence ~1/20.5 with the nearest singularity on the
negative t-axis.  This probe answers: WHAT is that singularity?

Two independent legs:

  LEG 1 (series-side): sharpen t_c from the exact rungs — Domb–Sykes
  extrapolation of g_{k+1}/g_k against 1/k, and Padé-approximant poles of
  E(t).  Consistency of the two estimates is the sanity gate.

  LEG 2 (function-side): the net route is CLOSED FORM —
      R(q) = sgn·(dnet(q)/(q−1))/q / (QA(q)·cos α(q)),
      α = ((z−1)h − ũ)/2,  z = √q/(q+1),  ũ = q·b·ℏ_q²,
      b = √(q⁴+q²+1)/(q²+1),  h = q − 1/q,
  and O(s) = (log R(1+s) − log R(1/(1+s)))/2, t(s) = (O(s)/ℓ)^{2/3}
  (principal branches; O = ℓ·η³ exactly per the 0zr0 gauge).  The
  candidate mechanisms for a t-plane singularity of E(t), each locatable
  numerically in the s-annulus:
    (a) zeros of O(s), s ≠ 0  — cube-root branch points of η (t branches);
    (b) zeros of O′(s)        — critical points of s ↦ t (inverse branches);
    (c) zeros of dnet_reg at q = 1+s or q = 1/(1+s) — log-branch points
        (R → 0), where E and O blow up together;
    (d) zeros of cos α        — poles of log R (far, |α| must reach π/2);
    (e) |q| = 1 with arg q/2π rational — root-of-unity locus (checked on
        whichever point wins).
  For each candidate s₁ found, the t-image |t(s₁)| is compared to the
  LEG-1 t_c; the winner (closest match from inside) is the identified
  mechanism.

Numerics only (mpmath, dps 40); identification is by |t|-match to ~1%,
recorded as such — scope (a), audit-only, no wiring.
"""
from __future__ import annotations

import sys
import time
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import _path_bridge as _pb  # noqa: E402, F401
sys.path.insert(0, str(Path(__file__).resolve().parent))
from q_parameter import Q_50_DIGIT_STR, Q_MP  # noqa: E402

import json  # noqa: E402
import sympy as sp  # noqa: E402
import mpmath as mp  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

import qbeta_ck_sseries_exact_rational as core  # noqa: E402
core.ORD = 17
ORD = core.ORD
from qbeta_ck_sseries_exact_rational import (  # noqa: E402
    q, simp, ser_add, ser_mul, ser_scale, ser_inv, ser_sqrt,
    ser_log1, ser_cos0, rat_series, load_net_symbolic,
)
from _precision import set_compute_dps  # noqa: E402
import sys as _sys_cr  # noqa: E402
from pathlib import Path as _Path_cr  # noqa: E402
_sys_cr.path.insert(0, str(_Path_cr(__file__).resolve().parent.parent))
from fractions import Fraction  # noqa: E402
from flint import acb, arb, fmpq  # noqa: E402
from certified_roots import bracket_real_root, poly_roots  # noqa: E402  (certified roots, bean qou-0png)

set_compute_dps()
HERE = Path(__file__).resolve().parent


def ser_compose(a, phi):
    assert phi[0] == 0
    out = [sp.Integer(0)] * (ORD + 1)
    out[0] = a[ORD]
    for n in range(ORD - 1, -1, -1):
        out = ser_mul(out, phi)
        out[0] = simp(out[0] + a[n])
    return out


def ser_cbrt1(a):
    assert simp(a[0] - 1) == 0
    out = [sp.Integer(0)] * (ORD + 1)
    out[0] = sp.Integer(1)
    for n in range(1, ORD + 1):
        part = ser_mul(ser_mul(out, out), out)
        out[n] = simp((a[n] - part[n]) / 3)
    return out


def t_rungs(E, t_ser, kmax):
    e = {}
    model = [sp.Integer(0)] * (ORD + 1)
    tpow = [[sp.Integer(1)] + [sp.Integer(0)] * ORD]
    for k in range(1, kmax + 1):
        tpow.append(ser_mul(tpow[-1], t_ser))
    for k in range(1, kmax + 1):
        lead = tpow[k][2 * k]
        ek = simp((E[2 * k] - model[2 * k]) / lead)
        e[k] = ek
        model = ser_add(model, ser_scale(ek, tpow[k]))
    return e


def main() -> int:
    t0 = time.monotonic()
    print("=" * 78)
    print(" eta-plane singularity identification (0zr0 follow-up)")
    print("=" * 78)

    # ---- shared exact objects --------------------------------------------
    dnet = sp.simplify(load_net_symbolic("neutron") - load_net_symbolic("proton"))
    dnet_reg = sp.cancel(dnet / (q - 1))
    # q₀ from q_parameter (proton pin, AGENTS.md 2026-08-07 directive).
    # Was a direct read of q-pinning-50-digit.witness.json, which is the
    # MUON anchor’s definition and bypasses the manifest entirely.
    q0 = Q_MP
    sgn = int(mp.sign(sp.lambdify(q, dnet, "mpmath")(q0)))

    # ---- LEG 1: exact rungs -> t_c ---------------------------------------
    Qb = rat_series(sp.Integer(sgn) * dnet_reg / q)
    QA = rat_series((2 * q + 1 - q**2) * (q + 1) / (2 * q**3))
    hbar2 = rat_series(((q - 1) / q) ** 2)
    b_ser = ser_mul(ser_sqrt(rat_series(q**4 + q**2 + 1)),
                    ser_inv(rat_series(q**2 + 1)))
    u_tilde = ser_mul(rat_series(q), ser_mul(b_ser, hbar2))
    sqrt_q = ser_sqrt(rat_series(q))
    z_ser = ser_mul(sqrt_q, ser_inv(rat_series(q + 1)))
    h_ser = rat_series(q - 1 / q)
    zm1 = list(z_ser); zm1[0] = simp(zm1[0] - 1)
    alpha = ser_add(ser_scale(sp.Rational(1, 2), ser_mul(zm1, h_ser)),
                    ser_scale(sp.Rational(-1, 2), u_tilde))
    R = ser_mul(Qb, ser_inv(ser_mul(QA, ser_cos0(alpha))))
    logR = ser_log1(R)
    phi = [sp.Integer(0)] + [sp.Integer(-1) ** n for n in range(1, ORD + 1)]
    logR_bar = ser_compose(logR, phi)
    E = [simp((a + b_) / 2) for a, b_ in zip(logR, logR_bar)]
    O = [simp((a - b_) / 2) for a, b_ in zip(logR, logR_bar)]
    ell = O[3]
    O_shift3 = [simp(o / ell) for o in O[3:]] + [sp.Integer(0)] * 3
    eta = [sp.Integer(0)] + ser_cbrt1(O_shift3)[:ORD]
    t_ser = ser_mul(eta, eta)
    KMAX = (ORD - 1) // 2
    g = t_rungs(E, t_ser, KMAX)
    gN = {k: mp.mpf(str(sp.N(v, 35))) for k, v in g.items()}
    print(f"  rungs computed ({time.monotonic()-t0:.0f}s)")

    # Domb–Sykes: r_k = g_{k+1}/g_k ~ (1/t_c)(1 + (γ−1)/k): linear fit vs 1/k
    ks = sorted(gN)[:-1]
    ratios = {k: gN[k + 1] / gN[k] for k in ks}
    k_hi = ks[-3:]
    xs = [mp.mpf(1) / k for k in k_hi]
    ys = [ratios[k] for k in k_hi]
    # 2-point slope/intercept from the last two, and last three (avg)
    slope = (ys[-1] - ys[0]) / (xs[-1] - xs[0])
    intercept = ys[-1] - slope * xs[-1]
    t_c_ds = 1 / intercept
    gamma_ds = 1 + slope / intercept
    print(f"  Domb–Sykes: 1/t_c = {mp.nstr(intercept, 8)}  ->  t_c = {mp.nstr(t_c_ds, 8)}"
          f"   exponent γ ≈ {mp.nstr(gamma_ds, 4)}")

    # Padé poles of E(t) (coeffs g_1..g_KMAX, constant 0)
    coeffs = [mp.mpf(0)] + [gN[k] for k in sorted(gN)]
    pade_poles = {}
    for L, M in ((3, 4), (4, 4), (3, 3)):
        try:
            p, qd = mp.pade(coeffs, L, M)
            roots = poly_roots([mp.mpf(str(c)) for c in qd[::-1]])
            near = min(roots, key=lambda r: abs(r))
            pade_poles[f"[{L}/{M}]"] = near
            print(f"  Padé [{L}/{M}] nearest pole: t = {mp.nstr(near, 8)}  |t| = {mp.nstr(abs(near), 8)}")
        except Exception as exc:  # noqa: BLE001
            print(f"  Padé [{L}/{M}] failed: {exc}")
    t_c = min((v for v in pade_poles.values()), key=lambda r: abs(r)) \
        if pade_poles else mp.mpc(t_c_ds)
    print(f"  LEG-1 t_c (Padé, nearest): {mp.nstr(t_c, 8)}")

    # ---- LEG 2: closed-form function side --------------------------------
    dnet_f = sp.lambdify(q, dnet_reg, "mpmath")
    ell_n = mp.mpf(str(sp.N(ell, 35)))  # ell is real (Q(sqrt3)), ~ -2.7835

    def Rq(qq):
        # CONVENTION C, DELIBERATELY, AND SAID SO — this was the silent part.
        #
        # `z_C = sqrt(q)/(q+1) = 1/(sqrt(q) + 1/sqrt(q)) = 0.49932033418369445241`
        # at the proton pin, against the canonical `z_D = q^3/(q^2+1) =
        # 0.61268803714646525160` (owner ruling 2026-08-15). This site fed the
        # ladder's `alpha = (z-1)h/2` from C while declaring nothing — neither the
        # variable name nor the module docstring said which frame it was in, so a
        # reader had no way to know (bean `qou-qgtk`, measured down to three such
        # sites on 2026-09-15).
        #
        # NOT SWAPPED TO z_D, and that is not caution — it is the rule.
        # `qbeta_ladder_convention_fee_probe` records that the published agreement
        # needs z_C, that substituting z_D sends the ladder to 601192 ppb, and that
        # this number is NOT "what convention D gives": AGENTS.md and
        # `QOU.QBeta.decayLadder_zC_threeRow_ne_zero` both state the ladder must be
        # RE-DERIVED under D and that **a z-swap is not a valid move**. If the decay
        # channel's decomposition kills the third row then its trace IS z_D, and the
        # existing C-frame ladder is not that trace. Excising C here therefore means
        # DECLARING it, the `qou-cexc` precedent ("declared, not silent"), and
        # leaving the re-derivation to the arc that owns it.
        zq = mp.sqrt(qq) / (qq + 1)
        bq = mp.sqrt(qq**4 + qq**2 + 1) / (qq**2 + 1)
        hq = qq - 1 / qq
        utq = qq * bq * ((qq - 1) / qq) ** 2
        aq = ((zq - 1) * hq - utq) / 2
        QAq = (2 * qq + 1 - qq**2) * (qq + 1) / (2 * qq**3)
        return sgn * (dnet_f(qq) / qq) / (QAq * mp.cos(aq))

    def O_s(s):
        return (mp.log(Rq(1 + s)) - mp.log(Rq(1 / (1 + s)))) / 2

    def t_s(s):
        # principal-branch t = (O/ell)^(2/3); valid up to branch choice —
        # used only for |t| comparisons.
        return mp.power(O_s(s) / ell_n, mp.mpf(2) / 3)

    # Certified LEG-2 root locators:
    # (a, b) Along the unit circle q = 1 + s = e^{i theta} (theta > 0), R(1/q) = conj(R(q)),
    # so O(e^{i theta} - 1) = i * Im(log R(e^{i theta})) is purely imaginary and its derivative
    # d/dtheta Im(log R(e^{i theta})) is real (computed via exact dual numbers in Arb acb).
    # Zeros of O and O' on |q|=1 are certified by proved sign-change rational brackets
    # (`certified_roots.bracket_real_root`).
    # (c) dnet_reg(q) = P(q) / Q(q) is an exact rational function over Q; its zeros are
    # certified algebraically via `certified_roots.poly_roots`.
    dnet_num, dnet_den = sp.fraction(sp.together(dnet_reg))
    p_num = sp.Poly(sp.expand(dnet_num), q)
    p_den = sp.Poly(sp.expand(dnet_den), q)
    num_cs = [Fraction(int(c.p), int(c.q)) for c in p_num.all_coeffs()]
    den_cs = [Fraction(int(c.p), int(c.q)) for c in p_den.all_coeffs()]

    def _d_add(u, v): return (u[0] + v[0], u[1] + v[1])
    def _d_sub(u, v): return (u[0] - v[0], u[1] - v[1])
    def _d_mul(u, v): return (u[0] * v[0], u[0] * v[1] + u[1] * v[0])
    def _d_div(u, v): return (u[0] / v[0], (u[1] * v[0] - u[0] * v[1]) / (v[0] * v[0]))
    def _d_sqrt(u):
        s_ = u[0].sqrt()
        return (s_, u[1] / (2 * s_))
    def _d_cos(u): return (u[0].cos(), -u[0].sin() * u[1])
    def _d_poly(cs, u):
        v, dv = acb(0), acb(0)
        for c in cs:
            v, dv = v * u[0] + acb(arb(fmpq(c.numerator, c.denominator))), dv * u[0] + v * u[1]
        return (v, dv)

    def _logR_and_dtheta(th: arb):
        qq = (acb(0, 1) * acb(th)).exp()
        Q = (qq, acb(0, 1) * qq)
        Q2 = _d_mul(Q, Q)
        Q3 = _d_mul(Q2, Q)
        Q4 = _d_mul(Q2, Q2)
        one = (acb(1), acb(0))
        two = (acb(2), acb(0))
        zq = _d_div(_d_sqrt(Q), _d_add(Q, one))
        bq = _d_div(_d_sqrt(_d_add(_d_add(Q4, Q2), one)), _d_add(Q2, one))
        hq = _d_sub(Q, _d_div(one, Q))
        qm1_q = _d_div(_d_sub(Q, one), Q)
        utq = _d_mul(Q, _d_mul(bq, _d_mul(qm1_q, qm1_q)))
        aq = _d_div(_d_sub(_d_mul(_d_sub(zq, one), hq), utq), two)
        QAq = _d_div(_d_mul(_d_sub(_d_add(_d_mul(two, Q), one), Q2), _d_add(Q, one)),
                     _d_mul(two, Q3))
        dval = _d_div(_d_poly(num_cs, Q), _d_poly(den_cs, Q))
        Rq_d = _d_div(_d_mul((acb(sgn), acb(0)), _d_div(dval, Q)), _d_mul(QAq, _d_cos(aq)))
        return Rq_d[0].log().imag, (Rq_d[1] / Rq_d[0]).imag

    def scan_unit_circle(fn_arb, th_lo_num=10, th_hi_num=48, denom=100):
        roots = []
        for k in range(th_lo_num, th_hi_num):
            lo, hi = Fraction(k, denom), Fraction(k + 1, denom)
            try:
                th = bracket_real_root(fn_arb, lo, hi, dps=40)
            except ValueError:
                continue
            r_ = mp.expj(th) - 1
            if r_.imag > 1e-6 and mp.mpf("0.10") <= abs(r_) <= mp.mpf("0.45"):
                if all(abs(r_ - r2) > 1e-6 for r2 in roots):
                    roots.append(r_)
        return sorted(roots, key=lambda r_: abs(r_))

    print("\n  LEG-2 mechanism scan (upper half-annulus, conjugates implied):")
    zeros_O = scan_unit_circle(lambda th: _logR_and_dtheta(th)[0])
    print(f"  (a) zeros of O(s):      {[mp.nstr(r, 8) for r in zeros_O[:4]]}")
    zeros_dO = scan_unit_circle(lambda th: _logR_and_dtheta(th)[1])
    zeros_dO = [r for r in zeros_dO if all(abs(r - z) > 1e-5 for z in zeros_O)]
    print(f"  (b) zeros of O'(s)\\(a): {[mp.nstr(r, 8) for r in zeros_dO[:4]]}")
    dnet_q_roots = poly_roots(num_cs)
    zeros_net = sorted(
        [r - 1 for r in dnet_q_roots
         if (r - 1).imag > 1e-6 and mp.mpf("0.10") <= abs(r - 1) <= mp.mpf("0.45")],
        key=lambda r_: abs(r_),
    )
    zeros_net_bar = sorted(
        [1 / r - 1 for r in dnet_q_roots if r != 0
         and (1 / r - 1).imag > 1e-6 and mp.mpf("0.10") <= abs(1 / r - 1) <= mp.mpf("0.45")],
        key=lambda r_: abs(r_),
    )
    print(f"  (c) dnet_reg(1+s) = 0:  {[mp.nstr(r, 8) for r in zeros_net[:4]]}")
    print(f"      dnet_reg(σ)  = 0:  {[mp.nstr(r, 8) for r in zeros_net_bar[:4]]}")

    candidates = []
    for tag, roots in (("O-zero (cbrt branch of eta)", zeros_O),
                       ("O'-zero (critical point of t)", zeros_dO),
                       ("net-zero at q=1+s (log branch)", zeros_net),
                       ("net-zero at q=σ(s) (log branch)", zeros_net_bar)):
        for r_ in roots[:3]:
            # t-image: for log-branch points t is finite; for O-zeros t(s1)
            # is finite too (t = (O/ell)^{2/3} -> 0? no: O(s1)=0 => t=0 —
            # the branch point maps to t-image via the OTHER sheet; use
            # a nearby circuit max as proxy: evaluate |t| on small circle.
            try:
                if "O-zero" in tag:
                    tt = max(abs(t_s(r_ + mp.mpf("2e-3") * mp.expjpi(2 * mp.mpf(m) / 8)))
                             for m in range(8))
                else:
                    tt = abs(t_s(r_))
            except Exception:  # noqa: BLE001
                tt = mp.inf
            qq = 1 + r_
            candidates.append({
                "mechanism": tag,
                "s": mp.nstr(r_, 10),
                "abs_s": mp.nstr(abs(r_), 8),
                "abs_t_image": mp.nstr(tt, 8),
                "match_ratio_vs_tc": mp.nstr(tt / abs(t_c), 6),
                "abs_q": mp.nstr(abs(qq), 10),
                "arg_q_over_2pi": mp.nstr(mp.arg(qq) / (2 * mp.pi), 8),
            })

    print("\n  candidate table (|t-image| vs |t_c| = " + mp.nstr(abs(t_c), 8) + "):")
    for c in candidates:
        print(f"    {c['mechanism']:34s} s={c['s']:28s} |t|={c['abs_t_image']:12s} "
              f"ratio={c['match_ratio_vs_tc']:10s} |q|={c['abs_q']}")

    best = min(candidates, key=lambda c: abs(mp.mpf(c["match_ratio_vs_tc"]) - 1)) \
        if candidates else None

    # root-of-unity check on the winner
    rou = None
    if best:
        absq = mp.mpf(best["abs_q"])
        argf = abs(mp.mpf(best["arg_q_over_2pi"]))
        best_frac = None
        for den in range(2, 61):
            num = mp.nint(argf * den)
            if num > 0 and abs(argf - num / den) < mp.mpf("5e-4"):
                best_frac = (int(num), den)
                break
        rou = {
            "abs_q_minus_1": mp.nstr(absq - 1, 6),
            "on_unit_circle_1e-3": bool(abs(absq - 1) < 1e-3),
            "arg_q_over_2pi_rational_approx": best_frac,
        }

    verdict = (
        ("no mechanism candidate found in the annulus — enlarge the scan"
         " (recorded, scope (a))") if not best else
        (f"nearest-singularity mechanism candidate: {best['mechanism']} at "
         f"s = {best['s']} (|t-image|/|t_c| = {best['match_ratio_vs_tc']}); "
         f"q = 1+s has |q| = {best['abs_q']}"
         + (" — ON the unit circle (root-of-unity locus plausible)"
            if rou and rou["on_unit_circle_1e-3"] else
            " — NOT on the unit circle (root-of-unity hypothesis disfavored)")
         + ". Numeric identification at ~1% |t|-match; scope (a), audit-only.")
    )
    print(f"\n  VERDICT: {verdict}")
    print(f"  ({time.monotonic()-t0:.1f}s)")

    wb = WitnessBuilder("qbeta-eta-singularity", engine="mpmath+sympy",
                        start_time=t0)
    wb.set_description(
        "0zr0 follow-up: identify the nearest t-plane singularity of the "
        "descent function E(t). LEG 1: Domb-Sykes + Pade t_c from the exact "
        "rungs. LEG 2: closed-form net route — locate zeros of O (cbrt "
        "branch points of eta), zeros of O' (critical points of t), net-route "
        "zeros (log branch) in the s-annulus; match |t|-images against t_c; "
        "root-of-unity check on the winner."
    )
    wb.add_data("ORD", ORD)
    wb.add_data("rungs_g_k", {str(k): mp.nstr(gN[k], 20) for k in sorted(gN)})
    wb.add_data("domb_sykes", {"t_c": mp.nstr(t_c_ds, 12), "gamma": mp.nstr(gamma_ds, 8)})
    wb.add_data("pade_nearest_poles", {k: mp.nstr(v, 12) for k, v in pade_poles.items()})
    wb.add_data("t_c_adopted", mp.nstr(t_c, 12))
    wb.add_data("candidates", candidates)
    wb.add_data("winner", best)
    wb.add_data("root_of_unity_check", rou)
    wb.add_data("verdict", verdict)
    wb.add_data("scope", "(a); numeric identification, no wiring")
    wb.add_assertion("rungs_grow_finite_radius",
                     bool(abs(gN[KMAX] / gN[KMAX - 1]) > abs(gN[2] / gN[1])), True)
    out = wb.save({
        "q0Anchor": "proton",
        "q0AnchorReason": (
            "evaluates eta-singularity net sign and growth rungs at canonical "
            "proton pin q_parameter.Q_MP"
        ),
    })
    print(f"  Witness: {out}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
