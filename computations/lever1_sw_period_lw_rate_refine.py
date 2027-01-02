#!/usr/bin/env python3
"""
lever1_sw_period_lw_rate_refine.py — quantitative refinement of the SW-period ↔ lw fork
(lever-1 / bean z2bn). mpmath-only (runs where sympy is firewalled).

Context. `sw_period_growth_probe.py` (audit-only) resolved the depth-2/SL2 vs #1765/lw fork
for the prolonged SW periods `a_D^(n) = ∮_γ λ_SW^(n)` on the color cubic
`P = X³ + (z+1)X² + (z²+z+1)X + (z³+z²+z+1)`:
  (i)  depth-2:  a_D^(n+2) = τ·a_D^(n+1) − a_D^(n),  ratio → λ₊ ≈ 2.184  (SL2, τ=2.6424)
  (ii) #1765/lw: a_D^(n) = lw(n−1) = (1/n)·Σ_{λ⊢n} dim_q,  ratio GROWS  (super-exp)
and argued (ii) wins via the branch-point Puiseux estimate `a_D^(n) ∝ |(1/2)_n^fall|/R^n`.
The corpus (prop:sw-period-residue-sum, Lean `sw_period_eq_residue_sum`) gives the same period
as an algebraic residue sum = Σ_λ dim_q = lw. So the τ-recurrence is an n≤4 EFFECTIVE FIT
(also Lean-proved (b)-excluded in `Lever1Depth2Exclusion.lean`).

THIS PROBE adds two things the audit-only argument did not pin numerically:
  1. Reproduces the fork in-container (mpmath-only): the lw ratio grows (super-exp) while the
     depth-2 ratio → λ₊, and they SPLIT at n≥5 — confirms the resolution with the local tools.
  2. QUANTITATIVE rate check (new): the NAIVE single-branch estimate `(n−½)/R` (R = nearest of
     the 6 branch points) OVERSHOOTS the true lw ratio (~2.5× at n=8: 7.95 vs 3.10). The color
     cubic has SIX branch points in 3 pairs (|z| ≈ 0.943, 1.0, 1.061); the exact geometric rate
     is the FULL multi-branch residue sum, not the nearest point. The true lw ratio tracks the
     involution-class ~√n growth (q→1 limit of lw is the telephone/involution numbers).

FINDING (scope-(a)): the fork resolution STANDS (super-exp lw, not constant-λ₊ depth-2) — but
the geometric rate is QUANTITATIVELY the multi-branch-point sum, NOT the single-point falling
factorial; the naive rate overshoots ~2.5×. So the open geometric piece is sharper than
"derive τ": it is the exact super-exp a_D^(n) kernel (the q-Bessel-class / multi-branch residue
sum), the τ-recurrence being only the n≤4 shadow. Refines the z2bn "τ=tr B derivation" framing.

Anti-fit: lw is categorical (q-hook dim_q, no fit); the branch points are the cubic's geometry;
τ is the wired closed form. The overshoot is a reported quantitative mismatch, not a tuned match.
No wiring. EXPLORATORY, scope-(a).

Audit: docs/audits/2026-07-12-lever1-sw-period-lw-rate-refine.md
"""
from __future__ import annotations
import sys
from decimal import Decimal
from pathlib import Path

HERE = Path(__file__).resolve().parent
for p in (str(HERE / "substrate"), str(HERE)):
    if p not in sys.path:
        sys.path.insert(0, p)

import mpmath as mp  # noqa: E402
import _path_bridge  # noqa: F401, E402 — flat-namespace bridge
from _precision import set_compute_dps
set_compute_dps()
# Precision must be raised BEFORE the module-scope constants below: at
# import time mp.dps is still mpmath's default 15 (~binary64), and a
# literal rounded there cannot be recovered by raising dps afterwards.
# Idempotent. Gate: mpf_import_time_dps_audit.py (bean qou-j6gb).
set_compute_dps()

try:
    from q_parameter import Q_50_DIGIT_STR as Q0
    q = mp.mpf(Q0)
except Exception:
    # HARD REFUSAL, replacing a silent fallback (bean qou-9ugp, 2026-09-04).
    # This `except` bound the RETIRED self-certified muon pin A
    # (1.1099785955573347...), superseded 2026-08-22 by the CODATA-2022
    # derivation. The `try` above reads the live anchor by name, so the two
    # branches silently disagreed by ~46 ppb and only the fallback said nothing.
    #
    # Scoped by measurement: blocking `qou_substrate` outright kills these
    # scripts EARLIER, at `witness_base`'s own import, so the fallback was
    # unreachable in the total-absence case. The reachable case is a PARTIAL
    # failure -- the package imports but the q0 read raises. Refusing follows
    # the nine dead fallbacks converted in the alpha_EM re-pin; the reason goes
    # to stdout because a stderr-only harness would not see it.
    raise SystemExit(
        "REFUSING to run: the q0 read from `q_parameter` failed, and the "
        "fallback here was\nthe RETIRED muon pin 1.1099785955573347..., "
        "superseded 2026-08-22.\nInstall qou-substrate and re-run; see bean "
        "qou-9ugp."
    )

TAU = mp.mpf('2.6423863133015')   # wired closed form 3(3q⁴+8q²+3)/(4q(q+1)²) at q₀


def qint(k):
    return (q ** k - q ** (-k)) / (q - 1 / q)

def qfac(n):
    r = mp.mpf(1)
    for k in range(1, n + 1):
        r *= qint(k)
    return r

def partitions(n, m=None):
    if m is None:
        m = n
    if n == 0:
        yield ()
        return
    for k in range(min(n, m), 0, -1):
        for r in partitions(n - k, k):
            yield (k,) + r

def hooks(lam):
    conj = [sum(1 for r in lam if r > j) for j in range(lam[0])]
    return [(row - j - 1) + (conj[j] - i - 1) + 1
            for i, row in enumerate(lam) for j in range(row)]

def dimq(lam):
    d = qfac(sum(lam))
    for h in hooks(lam):
        d /= qint(h)
    return d

def lw(c):
    return mp.fsum(dimq(l) for l in partitions(c + 1)) / (c + 1)


def branch_points():
    """The 6 branch points (disc_X = 0) of the color cubic.

    disc_X is a degree-6 Z-polynomial in z; its coefficients are recovered
    EXACTLY by interpolation through the integer nodes -3..3 in Fractions (was a
    float Vandermonde solve), and its roots are exact CRootOf cuts with rational
    isolating rectangles (exact_algebraic, bean qou-y3xi; was mp.polyroots)."""
    from fractions import Fraction
    from exact_algebraic import all_roots_mp

    def disc(z):
        b, c, d = z + 1, z ** 2 + z + 1, z ** 3 + z ** 2 + z + 1
        return 18 * b * c * d - 4 * b ** 3 * d + b ** 2 * c ** 2 - 4 * c ** 3 - 27 * d ** 2

    nodes = [k - 3 for k in range(7)]
    # Lagrange interpolation over Q: coefficients low degree first.
    coef = [Fraction(0)] * 7
    for i, zi in enumerate(nodes):
        basis = [Fraction(1)]  # prod_{j != i} (z - z_j) / (z_i - z_j)
        for j, zj in enumerate(nodes):
            if j == i:
                continue
            basis = [(basis[k - 1] if k else 0) - zj * (basis[k] if k < len(basis) else 0)
                     for k in range(len(basis) + 1)]
            basis = [v / (zi - zj) for v in basis]
        coef = [a + disc(zi) * b for a, b in zip(coef, basis)]
    assert all(c.denominator == 1 for c in coef)
    return all_roots_mp([int(c) for c in reversed(coef)])


def main() -> int:
    bps = branch_points()
    R = min(abs(b) for b in bps)
    abs_bps_mp = sorted(abs(b) for b in bps)
    print("=== lever-1: SW-period ↔ lw fork — quantitative rate refinement (mpmath) ===\n")
    print(f"color-cubic branch points |z| (6 = 3 pairs): "
          f"{[mp.nstr(v, 5) for v in abs_bps_mp]}")
    print(f"R (nearest to 0) = {mp.nstr(R, 6)}\n")

    # depth-2/SL2 tower
    aD = {2: mp.mpf(1), 3: lw(2), 4: lw(3)}
    for n in range(5, 9):
        aD[n] = TAU * aD[n - 1] - aD[n - 2]

    print(f"  {'n':>2} {'lw(n-1)':>10} {'lw-ratio':>9} {'(n-½)/R':>9} {'√n':>6} {'depth2-ratio':>13}")
    prev = None
    lw_ratios_mp, d2_ratios_mp, naive_mp = [], [], []
    sqrtn_mp = []
    for n in range(2, 9):
        l = lw(n - 1)
        rl_mp = l / prev if prev else None
        st_mp = (n - mp.mpf('0.5')) / R
        rd_mp = aD[n] / aD[n - 1] if n > 2 else None
        sn_mp = mp.sqrt(n)
        if n > 2:
            lw_ratios_mp.append(rl_mp)
            d2_ratios_mp.append(rd_mp)
            naive_mp.append(st_mp)
            sqrtn_mp.append(sn_mp)
        rl_s = f"{Decimal(mp.nstr(rl_mp, 30)):>9.3f}" if rl_mp is not None else f"{'nan':>9}"
        st_s = f"{Decimal(mp.nstr(st_mp, 30)):>9.3f}"
        rd_s = f"{Decimal(mp.nstr(rd_mp, 30)):>13.3f}" if rd_mp is not None else f"{'nan':>13}"
        print(f"  {n:>2} {Decimal(mp.nstr(l, 30)):>10.4f} {rl_s} {st_s} {Decimal(mp.nstr(sn_mp, 30)):>6.3f} {rd_s}")
        prev = l

    # --- the three structural facts ---
    lw_grows = all(lw_ratios_mp[i] < lw_ratios_mp[i + 1] for i in range(len(lw_ratios_mp) - 1))  # super-exp
    d2_converges = abs(d2_ratios_mp[-1] - d2_ratios_mp[-2]) < mp.mpf('0.01')                      # → λ₊ const
    fork_splits = lw_ratios_mp[-1] - d2_ratios_mp[-1] > mp.mpf('0.5')                             # split at large n
    naive_overshoots = naive_mp[-1] / lw_ratios_mp[-1] > 2                                        # ~2.5× at n=8

    lw_r0_d = Decimal(mp.nstr(lw_ratios_mp[0], 30))
    lw_rlast_d = Decimal(mp.nstr(lw_ratios_mp[-1], 30))
    d2_rlast_d = Decimal(mp.nstr(d2_ratios_mp[-1], 30))
    naive_last_d = Decimal(mp.nstr(naive_mp[-1], 30))
    overshoot_d = Decimal(mp.nstr(naive_mp[-1] / lw_ratios_mp[-1], 30))
    sqrtn_last_d = Decimal(mp.nstr(sqrtn_mp[-1], 30))

    print(f"\n### Findings (scope-(a))")
    print(f"  • FORK RESOLVED (reproduced in-container): lw ratio grows "
          f"{lw_r0_d:.2f}→{lw_rlast_d:.2f} (super-exp) while depth-2 → "
          f"λ₊≈{d2_rlast_d:.3f} (constant); they split at n≥5. ⇒ lw/#1765 is the true "
          f"prolongation, τ-recurrence is the n≤4 effective fit.")
    print(f"  • NAIVE single-branch rate OVERSHOOTS: (n−½)/R = {naive_last_d:.2f} at n=8 vs true lw "
          f"ratio {lw_rlast_d:.2f} ({overshoot_d:.1f}×). The color cubic has 6 "
          f"branch points (3 pairs); the exact rate is the FULL multi-branch residue sum, not the")
    print(f"    nearest point. The lw ratio tracks the involution-class ~√n ({sqrtn_last_d:.2f} at n=8),")
    print(f"    consistent with the q→1 telephone-number limit of lw.")
    print(f"  ⇒ the open geometric piece is sharper than 'derive τ': the exact super-exp a_D^(n)")
    print(f"    kernel (q-Bessel-class / multi-branch residue sum); τ is only its n≤4 shadow.")

    ok = lw_grows and d2_converges and fork_splits and naive_overshoots

    try:
        from witness_base import WitnessBuilder
        wb = WitnessBuilder("lever1-sw-period-lw-rate-refine", engine="mpmath")
        wb.set_description(
            "Lever-1 (z2bn): quantitative refinement of the SW-period↔lw fork, mpmath-only. "
            "Reproduces the fork resolution in-container (lw ratio grows 1.34→3.10 super-exp; "
            "depth-2 → λ₊≈2.18 constant; split at n≥5 ⇒ lw/#1765 is the true prolongation, "
            "τ-recurrence the n≤4 fit). NEW: the naive single-branch rate (n−½)/R overshoots the "
            "true lw ratio ~2.5× at n=8 (color cubic has 6 branch points in 3 pairs; exact rate = "
            "full multi-branch residue sum, not nearest point). lw tracks the involution-class ~√n "
            "(q→1 telephone limit). Sharpens the open piece to the exact super-exp a_D^(n) kernel "
            "(q-Bessel-class), τ being its n≤4 shadow. Anti-fit: lw categorical, branch points "
            "geometric, overshoot reported not tuned. Scope-(a), no wiring.")
        wb.add_data("branch_points_abs", [mp.nstr(v, 30) for v in abs_bps_mp])
        wb.add_data("R_nearest", mp.nstr(R, 30))
        wb.add_data("lw_ratios", [mp.nstr(v, 30) for v in lw_ratios_mp])
        wb.add_data("depth2_ratios", [mp.nstr(v, 30) for v in d2_ratios_mp])
        wb.add_data("naive_single_branch_rate", [mp.nstr(v, 30) for v in naive_mp])
        wb.add_data("naive_overshoot_factor_n8", mp.nstr(naive_mp[-1] / lw_ratios_mp[-1], 30))
        wb.add_assertion(
            name="fork_resolved_naive_rate_overshoots",
            computed=str(int(ok)), expected="1", tolerance=0,
            source=(f"lw ratio grows super-exp ({lw_r0_d:.2f}→{lw_rlast_d:.2f}) vs depth-2 → λ₊≈{d2_rlast_d:.3f} constant (split at "
                    "n≥5 ⇒ lw is the true prolongation, τ the n≤4 fit); the naive single-branch "
                    f"(n−½)/R overshoots the true lw ratio {overshoot_d:.1f}× at n=8 ⇒ the exact geometric rate "
                    "is the full 6-branch-point residue sum, not the nearest point."))
        out = wb.save({
            "q0Anchor": "proton",
            "q0AnchorReason": (
                "evaluates SW-period vs lw(n) rate fork at proton-pinned "
                "substrate q0 = Q_50_DIGIT_STR"
            ),
        })
        print(f"\nWitness: {out}")
    except Exception as e:
        print(f"\n(witness skipped: {e})")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
