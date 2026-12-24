#!/usr/bin/env python3
"""
qbeta_phib_2loop_nz_saddle_a1_probe.py — Neumann–Zagier potential 2-loop A₁ saddle expansion at m=q₀.

Renamed from `computations/qbeta/qbeta_phib_2loop_bdictionary_probe.py` (bean qou-zuln /
qou-kcii) to resolve the producer-basename and witness-stem collision with
`computations/probes/qbeta_phib_2loop_bdictionary_probe.py` (which proves the κ-ladder /
D-ladder ℚ(√3) bar-parity grading), while eliminating all 18 raw float64 serialisations
and stamping proton-pinned provenance.

METHOD (semiclassical saddle expansion of the 4₁ state integral, formalize-first).
The 4₁ figure-eight state integral, in the semiclassical limit ℏ = 2πib² → 0, is
`Z(ℏ) = ∫ dz e^{V(z)/ℏ}` governed by the Neumann–Zagier potential of the two-tetrahedron
triangulation:

    V(z) = Li₂(z) − Li₂(1/z)          (one shape variable, z = tetrahedron shape).

Its geometric critical point z* = e^{iπ/3} gives the complex volume `V(z*) = i·Vol(4₁)`
(Bloch–Wigner: Im V(z*) = 2·D(e^{iπ/3}) = 2.02988...). The standard 0-dimensional
saddle-point asymptotics (Feynman diagrams for a 1-dim integral) give

    log Z = V*/ℏ + ½ log(2πℏ) − ½ log(−V''*)              [1-loop: torsion]
              + ℏ·A₁ + O(ℏ²),                             [2-loop: the b-dictionary]

    A₁ = V⁗*/(8·V''*²) − 5·V'''*²/(24·V''*³).             (the 2-loop coefficient)

GATES (formalize-first correctness before trusting A₁):
  G1  the geometric saddle reproduces Vol(4₁) = 2.0298832… (Im V(z*)).
  G2  the 1-loop torsion −V''(z*) = the 4₁ adjoint Reidemeister torsion √−3
      (equivalently |−V''*| = √3).
  G3  toy potential V(x) = −x²/2 + a·x³ + b·x⁴ reproduces A₁ = 3b + (15/2)a².

DISCIPLINE (STRICT): scope-(a). No c_k value is wired; no fit; proton-pinned q₀; zero float64.
"""
from __future__ import annotations

import sys
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent))
import _path_bridge as _bridge  # noqa: E402, F401
from _precision import fmt, set_compute_dps  # noqa: E402
import sys as _sys_cr  # noqa: E402
from pathlib import Path as _Path_cr  # noqa: E402
_sys_cr.path.insert(0, str(_Path_cr(__file__).resolve().parent.parent))
from certified_roots import bracket_real_root, _frac as _cr_frac  # noqa: E402  (certified roots, bean qou-0png)
from flint import acb, arb, fmpq  # noqa: E402

set_compute_dps()

VOL_4_1 = 2 * mp.clsin(2, mp.pi / 3)
SQRT3 = mp.sqrt(3)


def V(z):
    """Neumann–Zagier one-shape potential of 4₁: Li₂(z) − Li₂(1/z)."""
    return mp.polylog(2, z) - mp.polylog(2, 1 / z)


def dV(z, n):
    """n-th derivative of V at z via mpmath adaptive differentiation."""
    return mp.diff(V, z, n)


def saddle_expansion(zstar):
    """Return (V*, V2, V3, V4, A1) at the saddle zstar."""
    Vs = V(zstar)
    V2 = dV(zstar, 2)
    V3 = dV(zstar, 3)
    V4 = dV(zstar, 4)
    A1 = V4 / (8 * V2 ** 2) - 5 * V3 ** 2 / (24 * V2 ** 3)
    return Vs, V2, V3, V4, A1


def _validate_formula():
    """G3 — validate the A₁ formula on V(x) = −x²/2 + a·x³ + b·x⁴ where A₁ = 3b + (15/2)a²."""
    a, b = mp.mpf("0.37"), mp.mpf("-0.21")
    Vtoy = lambda x: -x ** 2 / 2 + a * x ** 3 + b * x ** 4
    V2 = mp.diff(Vtoy, 0, 2)
    V3 = mp.diff(Vtoy, 0, 3)
    V4 = mp.diff(Vtoy, 0, 4)
    A1_code = V4 / (8 * V2 ** 2) - 5 * V3 ** 2 / (24 * V2 ** 3)
    A1_known = 3 * b + mp.mpf(15) / 2 * a ** 2
    return A1_code, A1_known, abs(A1_code - A1_known) < mp.mpf(10) ** (-30)


def _substrate_A1(vol_sub):
    """Recover the deformed saddle shape from the deformed volume and return (z*, A₁)."""
    def imV_of_theta(theta):
        z = mp.exp(mp.mpc(0, 1) * theta)
        return mp.im(V(z)) - vol_sub

    try:
        # On |z| = 1, Im V(e^{i th}) = 2 Cl_2(th), strictly decreasing on (pi/3, pi).
        # The root is bracketed in Arb on [21/20, 7/5] (21/20 > pi/3), with the sign
        # change and the derivative -2 log(2 sin(th/2)) < 0 proved, so it is unique.
        vs = _cr_frac(vol_sub)  # exact; turned into a ball inside f, at f's precision
        th = bracket_real_root(
            lambda t: 2 * acb(0, t).exp().polylog(2).imag - arb(fmpq(vs.numerator, vs.denominator)),
            "21/20", "7/5",
            df_arb=lambda t: -2 * (2 * (t / 2).sin()).log())
        zst = mp.exp(mp.mpc(0, 1) * th)
        _, _, _, _, A1 = saddle_expansion(zst)
        return zst, A1
    except Exception:
        return None


def _emit_witness(zstar, Vs, V2, V3, V4, A1, g1, g2, g3, sub, vol_pred, tors):
    from witness_base import WitnessBuilder

    wb = WitnessBuilder("qbeta-phib-2loop-nz-saddle-a1", engine="mpmath")
    wb.set_description(
        "Odd-channel Φ_b 2-loop Neumann–Zagier saddle coefficient A₁ at m=q₀ (proton pin). "
        "Semiclassical saddle expansion of the 4₁ figure-eight state integral with "
        "V(z)=Li₂(z)−Li₂(1/z): 1-loop is −½log(−V''), 2-loop is A₁ = V''''/(8 V''²) − "
        "5 V'''²/(24 V''³), gated on G1 Vol(4₁), G2 torsion √3, and G3 quartic toy identity."
    )
    wb.add_data("saddle_z_star", [fmt(mp.re(zstar)), fmt(mp.im(zstar))])
    wb.add_data("V_star", [fmt(mp.re(Vs)), fmt(mp.im(Vs))])
    wb.add_data("vol_pred", fmt(vol_pred))
    wb.add_data("torsion_abs_V2", fmt(tors))
    wb.add_data("V3", [fmt(mp.re(V3)), fmt(mp.im(V3))])
    wb.add_data("V4", [fmt(mp.re(V4)), fmt(mp.im(V4))])
    wb.add_data("A1_2loop", [fmt(mp.re(A1)), fmt(mp.im(A1))])
    wb.add_data("A1_abs", fmt(abs(A1)))
    wb.add_data("gate_G1_volume", bool(g1))
    wb.add_data("gate_G2_torsion", bool(g2))
    wb.add_data("gate_G3_formula_toy", bool(g3))
    if sub is not None:
        zst_u, A1_u = sub
        wb.add_data("substrate_z_star", [fmt(mp.re(zst_u)), fmt(mp.im(zst_u))])
        wb.add_data("A1_substrate", [fmt(mp.re(A1_u)), fmt(mp.im(A1_u))])
        wb.add_data("A1_deformation", [fmt(mp.re(A1_u - A1)), fmt(mp.im(A1_u - A1))])
    wb.add_assertion(
        name="phib_2loop_nz_saddle_a1_gated",
        computed=str(int(g1 and g2 and g3)),
        expected="1",
        tolerance="0",
        source=(
            f"G1 Vol(4_1) reproduced ({bool(g1)}), G2 torsion sqrt3 ({bool(g2)}), "
            f"G3 quartic toy ({bool(g3)}); A1 2-loop = {mp.nstr(A1, 12)}."
        ),
    )
    out = wb.save()
    print(f"\nWitness: {out}")


def main() -> int:
    print("=== Φ_b 2-loop Neumann–Zagier saddle expansion A₁ at m=q₀ ===\n")

    a1c, a1k, g3 = _validate_formula()
    print(
        f"G3  formula self-check on toy V=−x²/2+ax³+bx⁴: A₁_code={mp.nstr(a1c, 14)} vs "
        f"known 3b+15a²/2={mp.nstr(a1k, 14)} → {'PASS' if g3 else 'FAIL'}"
    )

    zstar = mp.exp(mp.mpc(0, 1) * mp.pi / 3)
    v1 = dV(zstar, 1)
    print(f"z* = e^(iπ/3) = {mp.nstr(zstar, 8)};  V'(z*) = {mp.nstr(v1, 4)} (≈0 ⇒ saddle)")

    Vs, V2, V3, V4, A1 = saddle_expansion(zstar)

    vol_pred = abs(mp.im(Vs))
    g1 = abs(vol_pred - VOL_4_1) < mp.mpf(10) ** (-20)
    print(
        f"\nG1  Im V(z*) = {mp.nstr(vol_pred, 18)}  vs Vol(4₁) = {mp.nstr(VOL_4_1, 18)}"
        f"  → {'PASS' if g1 else 'FAIL'}"
    )

    tors = abs(V2)
    g2 = abs(tors - SQRT3) < mp.mpf(10) ** (-20)
    print(
        f"G2  |−V''(z*)| = {mp.nstr(tors, 18)}  vs √3 = {mp.nstr(SQRT3, 18)}  "
        f"(torsion) → {'PASS' if g2 else 'FAIL'}"
    )

    gates_ok = g1 and g2 and g3
    if not gates_ok:
        _emit_witness(zstar, Vs, V2, V3, V4, A1, g1, g2, g3, None, vol_pred, tors)
        return 1

    sub = None
    try:
        from qbeta_c3_barodd_gluing_newton_solve import vol_of_m  # noqa: E402
        from qou_substrate.constants import q_at  # noqa: E402

        q0 = mp.mpf(str(q_at()))
        raw = vol_of_m(q0)
        vol_sub = mp.mpf(str(mp.re(raw[0]))) if isinstance(raw, (tuple, list)) else mp.re(raw)
        print(f"\nsubstrate meridian m = q₀ = {mp.nstr(q0, 12)}")
        print(f"  corpus deformed Vol(q₀) = {mp.nstr(vol_sub, 12)}")
        sub = _substrate_A1(vol_sub)
        if sub is not None:
            zst_u, A1_u = sub
            print(f"  deformed shape z*(u) = {mp.nstr(zst_u, 10)}")
            print(f"  A₁(q₀) = {mp.nstr(A1_u, 14)}  |A₁(q₀)| = {mp.nstr(abs(A1_u), 14)}")
    except Exception as e:
        print(f"\n(substrate deformation skipped: {e})")

    _emit_witness(zstar, Vs, V2, V3, V4, A1, g1, g2, g3, sub, vol_pred, tors)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
