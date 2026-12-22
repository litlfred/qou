#!/usr/bin/env python3
"""
Structure of the colour-tube cubic's discriminant locus — the Bring-side
"divergent points", and whether they meet the Borel-side singularity.

Owner question (2026-09-06): *"Where are the divergent points? Are they related
to saddle points on Brings?"* Bean `qou-3qla`; audit
`docs/audits/2026-09-06-resurgence-arc-convention-d-reanalysis.md`.

`docs/picard-lefschetz-plan.md` gives the colour-tube cubic

    c³ + (4z+1)c² + (6z²+3z+1)c + (4z³+3z²+2z+1) = 0

with discriminant `Δ(z) = -(16z⁶ + 24z⁵ + 35z⁴ + 50z³ + 35z² + 24z + 16)`, and
records one fact about its roots: that they are all complex and the pair nearest
`z₀ = 0.104` is `z_c ≈ 0.106 ± 0.937i`. This probe measures four further
structural facts that document does not state, and tests the one identification
the resurgence arc would need.

WHAT IS NEW HERE (measured, exact where claimed exact)

1. **The sextic is PALINDROMIC** — `(16, 24, 35, 50, 35, 24, 16)` reads the same
   backwards. Its roots therefore come in reciprocal pairs `z, 1/z`, verified:
   `|z_small| · |z_large| = 1` to the printed precision.

2. **One conjugate pair lies EXACTLY on the unit circle**, `|z| − 1 = 0`. Those
   roots are a pure phase `e^{±iθ}`, `θ = 2.9166887082513073529`,
   `θ/π = 0.92841085075702107917`.

3. **That phase is NOT a root of unity** at any of the orders a Bring /
   cyclotomic reading would want — for `n ∈ {5, 7, 10, 12, 20, 24}` the index
   `θn/2π` is `2.32, 3.25, 4.64, 5.57, 9.28, 11.14`, none integral. So the
   unit-circle point is a phase but sits at no cyclotomic evaluation point;
   a Habiro-ring reading does not pick it up for free.

4. **The palindromic reduction `w = z + 1/z` gives an honest cubic**,
   `16w³ + 24w² − 13w + 2`, whose **integer discriminant is exactly −80000 =
   −2⁷·5⁴**, with no rational root (checked over `p|2, q|16`). The `5⁴` is
   arithmetically suggestive next to Bring's quintic / icosahedral setting —
   **recorded as an observation, NOT derived, and not used for anything.**

THE NEGATIVE, which is the point of the exercise

Resurgence would have the Borel-plane singularity be a saddle's action. The
corpus's Borel-side datum is the level-1/2 singularity at `ξ = 1/√2` at `q = 1`
(binding kernel Gevrey-1/2, `QOU.Mass.BindingGevreyHalf`). Tested directly
against the simple invariants of `z_c`:

    |z_c|      / (1/√2) = 1.3337
    |z_c|²     / (1/√2) = 1.2578
    Im z_c     / (1/√2) = 1.3253
    Re z_c     / (1/√2) = 0.1497
    |w_cplx|   / (1/√2) = 0.3581

**None is a clean ratio.** Scope-(a): the simple identifications tested do not
hold. This does NOT exclude a connection — the honest test is whether
`ξ = 1/√2` is the *action* `∫λ_SW` along a Picard–Lefschetz thimble from `z_c`,
which needs a definite `λ_SW` and is not computed here. What it does exclude is
the cheap version of the identification, which is what an unasked question
usually dies of.

No float64: every number is `mpmath.mpf` / `mpc`, and the discriminant is exact
integer arithmetic.
"""

from __future__ import annotations

import sys
from pathlib import Path

import mpmath as mp

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))

import _path_bridge  # noqa: F401, E402
from _precision import set_compute_dps  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

set_compute_dps()

#: Δ(z) = −(16z⁶ + 24z⁵ + 35z⁴ + 50z³ + 35z² + 24z + 16), docs/picard-lefschetz-plan.md
SEXTIC = [16, 24, 35, 50, 35, 24, 16]

#: Borel-side datum: level-1/2 singularity at q = 1 (Gevrey-1/2 binding kernel).
XI = "1/sqrt(2)"


def main() -> int:
    checks: list[dict] = []

    def check(name: str, ok: bool, detail: str) -> None:
        checks.append({"check": name, "pass": bool(ok), "detail": detail})

    # 1. palindromic
    check("palindromic", SEXTIC == SEXTIC[::-1],
          f"coefficients {SEXTIC} read the same backwards")

    # Exact Cardano + reciprocal-quadratic roots of SEXTIC via u³ - u + 2/5 = 0,
    # w = (5/4)u - 1/2 (16w³ + 24w² - 13w + 2 = 0), and z² - w z + 1 = 0.
    _wdps = max(int(mp.mp.dps), 85)
    with mp.workdps(_wdps + 20):
        _third = mp.mpf(1) / 3
        _s6 = mp.sqrt(mp.mpf(6)) / 45
        _up = -((mp.mpf(1) / 5 - _s6) ** _third)
        _um = -((mp.mpf(1) / 5 + _s6) ** _third)
        _om = mp.mpc(-1, mp.sqrt(mp.mpf(3))) / 2
        _u_roots = [_up + _um, _om * _up + mp.conj(_om) * _um, mp.conj(_om) * _up + _om * _um]
        _w_raw = [mp.mpf(5) / 4 * _u - mp.mpf(1) / 2 for _u in _u_roots]
        for _w in _w_raw:
            assert abs(16 * _w ** 3 + 24 * _w ** 2 - 13 * _w + 2) < mp.mpf("1e-70")
        _z_raw = []
        for _w in _w_raw:
            _dz = mp.sqrt(mp.mpc(_w) * mp.mpc(_w) - 4)
            _z_raw.append((_w + _dz) / 2)
            _z_raw.append((_w - _dz) / 2)
        for _z in _z_raw:
            assert abs(sum(mp.mpf(SEXTIC[_i]) * _z ** (6 - _i) for _i in range(7))) < mp.mpf("1e-70")
    w_exact = [+mp.mpf(mp.re(_w_raw[0]))] + [+mp.mpc(mp.re(_w), mp.im(_w)) for _w in _w_raw[1:]]
    roots = [+mp.mpc(mp.re(_z), mp.im(_z)) for _z in _z_raw]
    check("root_count", len(roots) == 6, f"{len(roots)} roots")

    # 2. reciprocal pairing
    by_mod = sorted(roots, key=lambda z: abs(z))
    prod = abs(by_mod[0]) * abs(by_mod[-1])
    check("reciprocal_pairing", abs(prod - 1) < mp.mpf("1e-40"),
          f"|z_min|*|z_max| = {mp.nstr(prod, 25)}")

    # 3. exactly one conjugate pair on the unit circle
    on_circle = [r for r in roots if abs(abs(r) - 1) < mp.mpf("1e-40")]
    check("unit_circle_pair", len(on_circle) == 2,
          f"{len(on_circle)} roots with |z| = 1 (max deviation "
          f"{mp.nstr(max(abs(abs(r))-1 for r in on_circle), 6) if on_circle else 'n/a'})")

    uc = [r for r in on_circle if mp.im(r) > 0][0]
    theta = mp.atan2(mp.im(uc), mp.re(uc))

    # 4. the phase is NOT a root of unity at the orders a Bring reading wants
    orders = (5, 7, 10, 12, 20, 24)
    idx = {n: theta * n / (2 * mp.pi) for n in orders}
    non_integral = all(
        abs(v - mp.nint(v)) > mp.mpf("1e-6") for v in idx.values()
    )
    check("phase_not_root_of_unity", non_integral,
          "theta*n/2pi = " + ", ".join(f"{n}:{mp.nstr(v, 6)}" for n, v in idx.items()))

    # 5. palindromic reduction and its EXACT integer discriminant
    a, b, c, d = 16, 24, -13, 2
    disc = (18 * a * b * c * d - 4 * b ** 3 * d + b ** 2 * c ** 2
            - 4 * a * c ** 3 - 27 * a ** 2 * d ** 2)
    check("reduced_cubic_discriminant", disc == -80000,
          f"disc(16w^3+24w^2-13w+2) = {disc} = -2^7 * 5^4 (exact integer arithmetic)")

    w_real = 2 * mp.cos(theta)
    resid = 16 * w_real ** 3 + 24 * w_real ** 2 - 13 * w_real + 2
    check("reduction_consistent", abs(resid) < mp.mpf("1e-40"),
          f"w = 2cos(theta) = {mp.nstr(w_real, 20)} solves the reduced cubic, "
          f"residual {mp.nstr(abs(resid), 6)}")

    rational = [(p, q) for p in (1, -1, 2, -2) for q in (1, 2, 4, 8, 16)
                if abs(16 * mp.mpf(p) ** 3 / q ** 3 + 24 * mp.mpf(p) ** 2 / q ** 2
                       - 13 * mp.mpf(p) / q + 2) < mp.mpf("1e-40")]
    check("reduced_cubic_irrational", not rational,
          f"no rational root over p|2, q|16 (found {rational})")

    # 5b. THE SYMBOLIC CHAIN, and an OFF-ROOT test of its constant.
    #
    # sextic --(w=z+1/z)--> 16w^3+24w^2-13w+2 --(w=t-1/2)--> 32t^3-50t+25
    #        --(t=(5/4)u)--> u^3 - u + 2/5     [trinomial, Bring-Jerrard shape]
    #
    # so  colourSextic(z) = z^3 * (125/4) * (u^3 - u + 2/5).
    #
    # TESTED OFF-ROOT ON PURPOSE. At a root the trinomial is 0, so BOTH sides
    # vanish for ANY constant and the check is vacuous -- 125/2 (wrong) and
    # 125/4 (right) both "pass" there at 1e-40. The error was caught by the Lean
    # identity `QOU.Brings.colourSextic_eq_trinomial_chain`, which quantifies
    # over all u, and only then reproduced numerically off-root. Formalize-first
    # earning its place: the natural numeric check could not have found it.
    def _sextic(zz):
        return sum(mp.mpf(c) * zz ** (6 - i) for i, c in enumerate(SEXTIC))

    worst = mp.mpf(0)
    for uu in (mp.mpf(2), mp.mpf(3), mp.mpf(1) / 7, -mp.mpf(5) / 3):
        tt = mp.mpf(5) / 4 * uu
        ww = tt - mp.mpf(1) / 2
        zz = (ww + mp.sqrt(ww ** 2 - 4)) / 2
        tri = uu ** 3 - uu + mp.mpf(2) / 5
        worst = max(worst, abs(_sextic(zz) - zz ** 3 * (mp.mpf(125) / 4) * tri))
    check("symbolic_chain_offroot", worst < mp.mpf("1e-35"),
          f"max |sextic(z) - z^3*(125/4)*(u^3-u+2/5)| over 4 OFF-ROOT u = "
          f"{mp.nstr(worst, 6)}  (125/2 gives O(10^2..10^4) here; both pass at a root)")

    # 5c. Cardano: the real root in closed form, and why it forces |z| = 1.
    def _rcbrt(x):
        return mp.sign(x) * abs(x) ** (mp.mpf(1) / 3)

    u_card = _rcbrt(-mp.mpf(1) / 5 + mp.sqrt(6) / 45) + _rcbrt(-mp.mpf(1) / 5 - mp.sqrt(6) / 45)
    tri_res = abs(u_card ** 3 - u_card + mp.mpf(2) / 5)
    check("cardano_real_root", tri_res < mp.mpf("1e-40"),
          f"u = -[(1/5-sqrt6/45)^(1/3) + (1/5+sqrt6/45)^(1/3)] = {mp.nstr(u_card, 30)}, "
          f"trinomial residual {mp.nstr(tri_res, 6)}")

    w_card = mp.mpf(5) / 4 * u_card - mp.mpf(1) / 2
    check("real_root_forces_unit_circle", abs(w_card) < 2,
          f"|w| = {mp.nstr(abs(w_card), 20)} < 2, so sqrt(w^2-4) is imaginary and "
          f"|z|^2 = (w^2 + (4-w^2))/4 = 1 EXACTLY -- the unit-circle pair is forced, "
          f"not coincidental (Lean: QOU.Brings.normSq_eq_one_of_abs_le_two)")

    # 6. THE NEGATIVE: xi = 1/sqrt(2) against the simple invariants of z_c
    zc = [r for r in roots if mp.im(r) > 0 and abs(r) < 1][0]
    xi = 1 / mp.sqrt(2)
    wc = [w for w in w_exact if mp.im(w) > 0][0]
    ratios = {
        "abs_zc": abs(zc) / xi,
        "abs_zc_sq": abs(zc) ** 2 / xi,
        "im_zc": mp.im(zc) / xi,
        "re_zc": mp.re(zc) / xi,
        "abs_w_complex": abs(wc) / xi,
    }
    clean = [k for k, v in ratios.items()
             if abs(v - mp.nint(v)) < mp.mpf("1e-8") or abs(1 / v - mp.nint(1 / v)) < mp.mpf("1e-8")]
    check("xi_not_simply_related", not clean,
          "ratios to 1/sqrt(2): "
          + ", ".join(f"{k}={mp.nstr(v, 8)}" for k, v in ratios.items())
          + f" -- clean hits: {clean}")

    n_pass = sum(1 for c in checks if c["pass"])
    for c in checks:
        print(f"[{'PASS' if c['pass'] else 'FAIL'}] {c['check']}: {c['detail']}")
    print(f"\n{n_pass}/{len(checks)} checks pass")

    wb = WitnessBuilder("colour-cubic-discriminant-structure", _script_path=__file__)
    for c in checks:
        wb.add_assertion(c["check"], c["pass"], True)
    wb.save({"q0Anchor": "independent", "q0AnchorReason": "q0_independence_checker: the fully-resolved import cone reads no q0 and the source carries no q0-shaped literal",
        "description": (
            "Structure of the colour-tube cubic's discriminant locus (the "
            "Bring-side divergent points) and a direct test of the "
            "identification resurgence would need. NEW: the sextic is "
            "palindromic, its roots pair reciprocally, one conjugate pair lies "
            "exactly on the unit circle as a pure phase that is NOT a root of "
            "unity at n in {5,7,10,12,20,24}, and the palindromic reduction "
            "16w^3+24w^2-13w+2 has exact integer discriminant -80000 = -2^7*5^4. "
            "NEGATIVE: xi = 1/sqrt(2), the Borel-side level-1/2 singularity, is "
            "not simply related to any tested invariant of z_c. Scope-(a): the "
            "cheap identification fails; the action integral along a "
            "Picard-Lefschetz thimble was NOT computed and is the honest test."
        ),
        "checks": checks,
        "checks_passed": n_pass,
        "checks_total": len(checks),
        "sextic": SEXTIC,
        "theta": mp.nstr(theta, 30),
        "theta_over_pi": mp.nstr(theta / mp.pi, 30),
        "reduced_cubic": [16, 24, -13, 2],
        "reduced_cubic_discriminant": disc,
        "reduced_cubic_discriminant_factored": "-2^7 * 5^4",
        "symbolic_chain": "colourSextic(z) = z^3 * (125/4) * (u^3 - u + 2/5), "
                          "w = z + 1/z = (5/4)u - 1/2",
        "saddle_trinomial": "u^3 - u + 2/5",
        "saddle_trinomial_discriminant": "-8/25 = -2^3/5^2",
        "cardano_real_root": "-[(1/5 - sqrt(6)/45)^(1/3) + (1/5 + sqrt(6)/45)^(1/3)]",
        "lean": "QOU.Brings.ColourCubicDiscriminant -- 7 theorems, sorry-free, lean-direct exit 0",
        "z_c": {"re": mp.nstr(mp.re(zc), 30), "im": mp.nstr(mp.im(zc), 30)},
        "xi_borel": XI,
        "xi_ratios": {k: mp.nstr(v, 20) for k, v in ratios.items()},
        "not_computed": (
            "the action integral int lambda_SW along a Picard-Lefschetz thimble "
            "from z_c -- the honest test of whether xi = 1/sqrt(2) is that saddle's action"
        ),
    })
    return 0 if n_pass == len(checks) else 1


if __name__ == "__main__":
    raise SystemExit(main())
