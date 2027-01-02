#!/usr/bin/env python3
"""
lever1_borel_half_singularity_probe.py — level-1/2 Borel–Padé singularity hunt for the
binding period a_D^(n) (lever-1 / z2bn).

Context. lever1_gevrey_order_pin.py pinned the growth class: at q=1 the binding period
a_D^(n)=I(n)/n is Gevrey-1/2 (Lean sandwich n! ≤ 4^n·I(n)² ≤ 8^n·n!), so the CANONICAL
Borel plane is level-1/2: B_{1/2}[a_D](ξ) = Σ a_D^(n)·ξⁿ/Γ(n/2+1). This is where the
external dialog's alien-derivative picture must live if it lives anywhere — the level-1
plane is entire (no singularities). This probe LOCATES the level-1/2 singularities.

Analytic expectation at q=1 (from I(n) ~ (n/e)^{n/2}e^{√n−1/4}/√2):
  b_n = a_D^(n)/Γ(n/2+1) ⇒ |b_n|^{1/n} → √2 ⇒ RADIUS ρ = 1/√2 ≈ 0.7071.
  All b_n > 0 ⇒ (Pringsheim) the dominant singularity is ON THE POSITIVE REAL AXIS at
  ξ = 1/√2. The residual e^{√n} factor is sub-geometric ⇒ the singularity is NOT a pole
  (essential / exponential-branch type — the signature of a mixed-level transseries);
  Padé poles should ACCUMULATE along the real axis beyond ρ rather than isolate.

Measurements:
  1. Root test |b_n|^{1/n} with Richardson-in-1/√n → √2 (q=1, n ≤ 60).
  2. Padé [L/L] pole map: nearest pole vs 1/√2; clustering of real poles > ρ.
  3. q₀ (n ≤ 28): the gevrey-pin probe showed the class deforms toward q-GevREY —
     here the level-1/2 root test at q₀ keeps RISING with n (no finite-radius plateau),
     the finite-n shadow of the radius → 0 collapse: at q₀ no single classical Borel
     level carries the period; the object needs the Jackson q-Borel / acceleration chain.
  4. Geometric comparison (REPORTED ONLY, numerology guard): the color-cubic branch
     moduli (|z| ≈ 0.943, 1.0, 1.061) live in the z-plane, NOT the Borel-ξ plane; no
     identification is claimed. The measured level-1/2 datum (ρ, axis, type) is the
     structural target any derived multi-branch kernel must reproduce.

FINDING (scope-(a)): the q=1 level-1/2 Borel plane has its dominant singularity at
ξ = 1/√2 on the positive real axis, non-polar (accumulating Padé poles); at q₀ the
level-1/2 radius does not stabilize (class change confirmed from the Borel side).
Anti-fit: I(n) exact; dim_q categorical; expectations derived from proved asymptotics
before measurement. No wiring. EXPLORATORY.

Audit: docs/audits/2026-07-12-alien-calculus-review-binding-gevrey-half.md
"""
from __future__ import annotations

from decimal import Decimal as _Dec  # noqa: E402
import mpmath as _mp_fmt  # noqa: E402
def _df(x):
    return _Dec(_mp_fmt.nstr(_mp_fmt.mpf(str(x)), 18))

import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
for p in (str(HERE / "substrate"), str(HERE)):
    if p not in sys.path:
        sys.path.insert(0, p)

import mpmath as mp  # noqa: E402
# Precision must be raised BEFORE the module-scope constants below: at
# import time mp.dps is still mpmath's default 15 (~binary64), and a
# literal rounded there cannot be recovered by raising dps afterwards.
# Idempotent. Gate: mpf_import_time_dps_audit.py (bean qou-j6gb).
from _precision import set_compute_dps  # noqa: E402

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

NMAX = 60
NMAX_Q = 28
SQRT2 = mp.sqrt(2)


def involution_numbers(nmax):
    I = [1, 1]
    for n in range(2, nmax + 1):
        I.append(I[n - 1] + (n - 1) * I[n - 2])
    return I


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


def borel_half_coeffs(aD):
    """b_n = a_D^(n) / Γ(n/2+1), starting at n=1."""
    return [aD[n] / mp.gamma(mp.mpf(n) / 2 + 1) for n in range(1, len(aD))]


def pade_poles(b, L, M):
    """Poles of the [L/M] Padé approximant of Σ b_n ξ^{n} (b indexed from n=1)."""
    coeffs = [mp.mpf(0)] + list(b[:L + M])          # include the a_0 = 0 term
    p, qd = mp.pade(coeffs, L, M)
    roots = mp.polyroots([qd[len(qd) - 1 - k] for k in range(len(qd))],
                         maxsteps=200, extraprec=80)
    return sorted(roots, key=lambda z: abs(z))


def main() -> int:
    print("=== lever-1: level-1/2 Borel–Padé singularity probe for a_D^(n) ===\n")
    I = involution_numbers(NMAX)
    aD1 = [mp.mpf(0)] + [mp.mpf(I[n]) / n for n in range(1, NMAX + 1)]
    b1 = borel_half_coeffs(aD1)

    # --- 1. root test → √2 (radius 1/√2), Richardson in 1/√n ---
    rt_mp = {n: b1[n - 1] ** (mp.mpf(1) / n) for n in (20, 30, 40, 50, 60)}
    # model ln r_n = ln ρ⁻¹ + a/√n + c·(ln n)/n : 3-point solve at n = 30, 40, 60
    ns = [30, 40, 60]
    A = mp.matrix(3, 3)
    rhs = mp.matrix(3, 1)
    for i, n in enumerate(ns):
        A[i, 0], A[i, 1], A[i, 2] = 1, 1 / mp.sqrt(n), mp.log(n) / n
        rhs[i, 0] = mp.log(rt_mp[n])
    sol = mp.lu_solve(A, rhs)
    r_extrap_mp = mp.e ** sol[0, 0]
    r_extrap = _df(r_extrap_mp)
    print(f"root test |b_n|^(1/n) (q=1): " +
          ", ".join(f"n={n}: {_df(v):.4f}" for n, v in rt_mp.items()))
    print(f"  extrapolated (a/√n + c·ln n/n fit): {r_extrap:.4f}  vs  √2 = "
          f"{_df(SQRT2):.4f}  (rel err {_df(abs(r_extrap_mp / SQRT2 - 1)):.3f})")
    radius_ok = abs(r_extrap_mp / SQRT2 - 1) < mp.mpf("0.10")

    # --- 2. Padé pole map ---
    poles = pade_poles(b1, 28, 28)
    real_pos = [z for z in poles if abs(mp.im(z)) < 1e-6 and mp.re(z) > 0]
    nearest = poles[0]
    rho = 1 / SQRT2
    print(f"\nPadé [28/28] poles (nearest 6 by |ξ|):")
    for z in poles[:6]:
        print(f"  ξ = {mp.nstr(z, 6):>22}   |ξ| = {_df(abs(z)):.4f}")
    n_real_band = sum(1 for z in real_pos if rho * mp.mpf("0.9") < abs(z) < 3)
    print(f"nearest pole |ξ| = {_df(abs(nearest)):.4f} vs ρ = 1/√2 = {_df(rho):.4f}; "
          f"positive-real poles in [0.9ρ, 3): {n_real_band} (accumulation ⇒ non-polar, "
          f"branch/essential type)")
    pringsheim_ok = abs(mp.im(nearest)) < mp.mpf("1e-6") and mp.re(nearest) > 0
    nearest_ok = abs(abs(nearest) - rho) / rho < mp.mpf("0.10")
    accumulation = n_real_band >= 4

    # --- 3. q₀: level-1/2 root test does not stabilize (class change, Borel side) ---
    aDq = [mp.mpf(0)] + [mp.fsum(dimq(l) for l in partitions(n)) / n
                         for n in range(1, NMAX_Q + 1)]
    bq = borel_half_coeffs(aDq)
    rtq_mp = {n: bq[n - 1] ** (mp.mpf(1) / n) for n in (7, 14, 21, NMAX_Q)}
    print(f"\nroot test |b_n|^(1/n) (q₀): " +
          ", ".join(f"n={n}: {_df(v):.4f}" for n, v in rtq_mp.items()))
    # q=1 root test is FALLING toward √2 from above? (check direction) — at q₀ it must RISE
    q1_dir = rt_mp[60] - rt_mp[30]
    q0_dir_mp = rtq_mp[NMAX_Q] - rtq_mp[14]
    q0_dir = _df(q0_dir_mp)
    print(f"  trend q=1: {_df(q1_dir):+.4f} (settling); trend q₀: {q0_dir:+.4f} (RISING ⇒ no "
          f"finite-radius plateau — the level-1/2 plane collapses at q₀; q-Gevrey class)")
    q0_rises = q0_dir_mp > mp.mpf("0.05")

    # --- 4. geometric comparison (reported only) ---
    print(f"\ncolor-cubic branch moduli (z-plane, for reference only — NO identification "
          f"claimed): |z| ≈ 0.943, 1.000, 1.061")
    print(f"measured level-1/2 datum (ξ-plane): ρ = 1/√2 ≈ {_df(rho):.4f}, positive real "
          f"axis, non-polar.")

    ok = radius_ok and pringsheim_ok and nearest_ok and accumulation and q0_rises
    print(f"\n### Verdict ({'ALL CHECKS PASS' if ok else 'CHECK FAILED'}):")
    print("    • q=1: dominant level-1/2 Borel singularity at ξ = 1/√2 (positive real axis,")
    print("      Pringsheim), non-polar (Padé poles accumulate) — the derived structural")
    print("      target for any multi-branch residue kernel.")
    print("    • q₀: level-1/2 root test rises without plateau ⇒ class change confirmed")
    print("      from the Borel side (q-Gevrey; acceleration chain needed).")

    try:
        from witness_base import WitnessBuilder
        wb = WitnessBuilder("lever1-borel-half-singularity-probe", engine="mpmath")
        wb.set_description(
            "Lever-1 (z2bn): level-1/2 Borel–Padé singularity hunt for the binding period "
            "a_D^(n). q=1 (exact I(n)/n, n≤60): root test extrapolates to sqrt2 (radius "
            "rho=1/sqrt2 ~ 0.7071); Padé [28/28] nearest pole on the positive real axis at "
            "|xi| ~ rho (Pringsheim) with real poles accumulating beyond rho ⇒ non-polar "
            "(branch/essential) singularity — the e^(sqrt n) subexponential signature of a "
            "mixed-level transseries. At q0 (n≤28) the level-1/2 root test rises without "
            "plateau ⇒ no classical Borel level carries the q0 period (q-Gevrey class; "
            "Jackson q-Borel / acceleration chain). The measured (rho, axis, type) datum is "
            "the structural target for the open multi-branch super-exp kernel. Anti-fit: "
            "expectations derived from proved asymptotics before measurement; exact/categorical "
            "inputs; no wiring. Scope-(a).")
        wb.add_data("q1_root_test", {n: mp.nstr(v, 30) for n, v in rt_mp.items()})
        wb.add_data("q1_root_test_extrapolated", mp.nstr(r_extrap_mp, 30))
        wb.add_data("q1_expected_sqrt2", mp.nstr(SQRT2, 30))
        wb.add_data("q1_nearest_pole_abs", mp.nstr(abs(nearest), 30))
        wb.add_data("q1_nearest_pole_re_im", [mp.nstr(mp.re(nearest), 30), mp.nstr(mp.im(nearest), 30)])
        wb.add_data("q1_real_pole_accumulation_count", n_real_band)
        wb.add_data("q0_root_test", {n: mp.nstr(v, 30) for n, v in rtq_mp.items()})
        wb.add_data("q0_root_test_trend", mp.nstr(q0_dir_mp, 30))
        wb.add_assertion(
            name="borel_half_singularity_at_inv_sqrt2_q1_and_q0_class_change",
            computed=str(int(ok)), expected="1", tolerance=0,
            source=("q=1 level-1/2 root test → %.4f (√2 to %.1f%%); nearest Padé pole "
                    "|ξ|=%.4f ≈ 1/√2 on the positive real axis with %d real poles "
                    "accumulating (non-polar); q₀ root test rises %+0.4f (no plateau ⇒ "
                    "q-Gevrey class change from the Borel side)."
                    % (r_extrap, _df(100 * abs(r_extrap_mp / SQRT2 - 1)),
                       _df(abs(nearest)), n_real_band, q0_dir)))
        out = wb.save({"q0Anchor": "proton"})
        print(f"\nWitness: {out}")
    except Exception as e:
        print(f"\n(witness skipped: {e})")
    return 0 if ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
