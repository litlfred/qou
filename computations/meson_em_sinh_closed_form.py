"""Meson EM correction — the FULL series `1 + log(1+ℏ_q)`, de-fitted.

  m_K²/m_π² = [3]_q·[4]_q + (α_em/π)·(1 + log(1+ℏ_q))

🛑 **DE-FITTED 2026-08-22.** This script previously shipped the two-term
truncation `1 + ℏ_q − ℏ_q²/2`, rewritten in closed form as
`(3q²−1)/(2q²)`, and argued that the closed form was therefore "not a
series truncation". That argument is wrong. The ring identity

  1 + ℏ_q − ℏ_q²/2  =  1 + (1 − q⁻²)/2  =  (3 − q⁻²)/2  =  (3q² − 1)/(2q²)

is **exact and stays proved** (`QOU.BraidKnot.meson_EM_closed_form`) —
what was wrong is the *identification* of that quantity as the physical
EM factor. Re-spelling a truncation in closed form does not derive it
(AGENTS.md §"Defined residual ≠ derived decomposition"). The owner ruled
the full series canonical on **2026-08-09**
(`docs/precision-goals.md` §L2); no producer was updated, so the
truncation stayed live for 13 days and the dashboard kept scoring it.

**The measurement that settles it.** Error on m_K/m_π vs PDG as a
function of where the log series is stopped (70 dps, proton pin):

    stop at ℏ¹ →   479.11 ppb
    stop at ℏ² →    23.45 ppb   ← the shipped truncation
    stop at ℏ³ →    53.55 ppb
    stop at ℏ⁴ →    51.31 ppb
    stop at ℏ⁵ →    51.49 ppb
    stop at ℏ⁶ →    51.474 ppb
    stop at ℏ⁷ →    51.4755 ppb
    untruncated →   51.4754 ppb

The series converges to 51.475 ppb. **Order 2 is the only order below
the limit** — a non-monotonic dip, with every further term walking away
from the data. A stopping point that beats the series it approximates
was chosen against the data, which is a discrete fitted knob.

Removing it costs 23.45 → 51.48 ppb. The L2 target is 263.6 ppb, so the
prediction **survives at 5.1× margin** — the fit was never load-bearing.

**Still not parameter-free.** Two objections from the red-team
(`docs/audits/2026-08-22-mK-mpi-l2-red-team.md`) are untouched by this
change: the `(3,4)` pair in `[3]_q[4]_q` is scan-selected, and `α_em` is
conditional on an open Witten-κ `sorry`. This commit removes one of the
three knobs, not all three.
"""
from __future__ import annotations
import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
from codata_constants import M_K_PM_MEV_VALIDATION, M_PI_PM_MEV_VALIDATION  # noqa: E402 (codata sweep)
import sys
import time
from pathlib import Path
import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from _precision import set_compute_dps, fmt  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402
from q_parameter import Q_50_DIGIT_STR, Q_MP  # noqa: E402


def q_int(k, q):
    return (q**k - q**(-k)) / (q - 1/q)


def _alpha_em_inv_derived(q, order=None):
    """Framework-derived α_em⁻¹ — the bare force-carrier coupling dressed by
    the Chern–Simons tower, computed at full working precision.

    Mirrors `pyhecke.constants.ALPHA_EM_INV_DERIVED` (which evaluates in
    float64) but keeps everything in mpmath so the meson closure is not
    silently capped at double precision.

    `order` is the truncation order of the CS tower:
      order 0 → bare
      order 1 → bare·(1 + c₁)
      order 2 → bare·(1 + c₁ + c₁²·κ_gram)          [canonical / shipped]
      order n → adds c₁ⁿ·κ_gram^{n−1}                (geometric continuation)
      order None → EXACT resummation 1 + c₁/(1 − c₁κ)  [default]

    The tower is geometric with ratio c₁·κ, so it sums in closed form and
    needs no truncation at all. `order` is retained only so the sweep below
    can show that the truncated values converge onto the exact one.
    """
    if order is None:
        return _alpha_em_inv_exact(q)
    pi = mp.pi
    qi = 1 / q
    bare = q * q_int(9, q) * q_int(10, q)

    # CS invariants of the two genus-4 force-carrier torus knots.
    # CS(T_{m,n}) = π²(m²−1)(n²−1)/(12mn)
    cs_29 = pi**2 * mp.mpf(10) / 9
    cs_35 = pi**2 * mp.mpf(16) / 15
    n2 = q_int(2, q)
    c1 = (cs_29 + cs_35) * (n2 / 2) * (1 - qi)**2 / bare

    # Gram matrix of the CS pairing — classical vs q-deformed.
    sl, linking = 8, 17          # self-linking (m−1)(n−1); |2·5 − 3·9|
    g_cl_11 = cs_29 + pi**2 * sl**2 / mp.mpf(2 * 9)**2
    g_cl_22 = cs_35 + pi**2 * sl**2 / mp.mpf(3 * 5)**2
    g_cl_12 = pi**2 * linking**2 / (mp.mpf(2 * 9) * (3 * 5))
    det_cl = g_cl_11 * g_cl_22 - g_cl_12**2

    lk_q = abs(n2 * q_int(5, q) - q_int(3, q) * q_int(9, q))
    cs_q_29 = pi**2 * (n2**2 - 1) * (q_int(9, q)**2 - 1) / (12 * n2 * q_int(9, q))
    cs_q_35 = (pi**2 * (q_int(3, q)**2 - 1) * (q_int(5, q)**2 - 1)
               / (12 * q_int(3, q) * q_int(5, q)))
    sl_q_29 = (n2 - 1) * (q_int(9, q) - 1)
    sl_q_35 = (q_int(3, q) - 1) * (q_int(5, q) - 1)
    g_q_11 = cs_q_29 + pi**2 * sl_q_29**2 / (n2 * q_int(9, q))**2
    g_q_22 = cs_q_35 + pi**2 * sl_q_35**2 / (q_int(3, q) * q_int(5, q))**2
    g_q_12 = pi**2 * lk_q**2 / (n2 * q_int(9, q) * q_int(3, q) * q_int(5, q))
    det_q = g_q_11 * g_q_22 - g_q_12**2

    kappa_gram = det_cl / det_q

    if order is None:  # unreachable: the exact path above returns first
        tower = 1 + c1 / (1 - c1 * kappa_gram)
    else:
        tower = mp.mpf(1)
        for k in range(1, order + 1):
            tower += c1**k * kappa_gram**(k - 1)
    return bare * tower



# ── EXACT α_em⁻¹ (2026-12-04, milestone qou-sdx0, all-compute strangler) ──
# Every Gram entry is π² times an element of Q(q), so
#   bare   = q[9][10]                 ∈ Q(q)
#   c₁     = π²·c(q),  c ∈ Q(q)
#   κ_gram = det G_cl / det G_q       ∈ Q(q)   (the π⁴ cancels)
#   α⁻¹    = bare·(1 + π²c/(1 − π²cκ))
# an element of Q(q)(π²).  The Q(q) parts are built once, exactly
# (qou_substrate.exact.RationalFunction); at a given q (an mpf is a binary
# rational) they are exact rationals, and the only real number left is π²,
# taken as an Arb ball with a proved radius.  The returned mpf is the
# certified ball rounded to the working precision.  The |lk_q| in the
# Gram pairing enters squared, so no sign choice is made.
_ALPHA_PARTS = None


def _alpha_parts():
    global _ALPHA_PARTS
    if _ALPHA_PARTS is None:
        from qou_substrate.exact import RationalFunction as _RFn, q_poly
        Q = q_poly()

        def qi(k):
            return (Q ** k - Q ** (-k)) / (Q - Q ** (-1))

        n2, n3, n5, n9, n10 = qi(2), qi(3), qi(5), qi(9), qi(10)
        bare = Q * n9 * n10
        c = (_RFn(10) / 9 + _RFn(16) / 15) * (n2 / 2) * (1 - Q ** (-1)) ** 2 / bare
        sl, linking = 8, 17
        g11 = _RFn(10) / 9 + _RFn(sl * sl) / (2 * 9) ** 2
        g22 = _RFn(16) / 15 + _RFn(sl * sl) / (3 * 5) ** 2
        g12 = _RFn(linking * linking) / ((2 * 9) * (3 * 5))
        det_cl = g11 * g22 - g12 * g12
        lk = n2 * n5 - n3 * n9
        gq11 = (n2 ** 2 - 1) * (n9 ** 2 - 1) / (12 * n2 * n9) + ((n2 - 1) * (n9 - 1)) ** 2 / (n2 * n9) ** 2
        gq22 = (n3 ** 2 - 1) * (n5 ** 2 - 1) / (12 * n3 * n5) + ((n3 - 1) * (n5 - 1)) ** 2 / (n3 * n5) ** 2
        gq12 = lk ** 2 / (n2 * n9 * n3 * n5)
        det_q = gq11 * gq22 - gq12 * gq12
        _ALPHA_PARTS = (bare, c, det_cl / det_q)
    return _ALPHA_PARTS


_ALPHA_CACHE: dict = {}


def _alpha_em_inv_exact(q):
    """α_em⁻¹ at q ∈ Q (an mpf is read exactly), certified to the working
    precision; cached per (q, dps) — production calls it once per nucleus."""
    from flint import arb, ctx, fmpq
    from qou_substrate.exact import _certified, ball_to_mpf, to_fraction
    fq = to_fraction(q)
    key = (fq, mp.mp.dps)
    v = _ALPHA_CACHE.get(key)
    if v is None:
        bare, c, kappa = (f.at_fraction(fq) for f in _alpha_parts())

        def build():
            pi2 = arb.pi() ** 2
            cb = arb(fmpq(c.numerator, c.denominator)) * pi2
            kb = arb(fmpq(kappa.numerator, kappa.denominator))
            return arb(fmpq(bare.numerator, bare.denominator)) * (1 + cb / (1 - cb * kb))

        v = ball_to_mpf(_certified(build, mp.mp.dps), mp.mp.dps)
        _ALPHA_CACHE[key] = v
    return v


def alpha_em_inv_derived(q, order=None):
    """Public entry point for the framework-derived alpha_em^-1.

    Same computation as `_alpha_em_inv_derived`, exported so other producers
    import the derivation instead of copying its VALUE. Two of them were
    carrying the literal `mp.mpf("137.035944")` -- the MUON-anchor evaluation
    from before the 2026-05-28 proton re-pin, 65.0 ppb from what this returns
    at the current pin. A value copied across module boundaries cannot follow
    a re-pin; a call can.
    """
    return _alpha_em_inv_derived(q, order=order)

def main():
    _t0 = time.perf_counter()
    set_compute_dps()
    q = Q_MP
    hbar_q = (q - 1)/q
    qi2 = 1/q**2

    # Closed-form candidates — verify they ALL equal the same value.
    series_form     = 1 + hbar_q - hbar_q**2/2
    closed_form_1   = 1 + (1 - qi2)/2
    closed_form_2   = (3 - qi2)/2
    closed_form_3   = (3*q**2 - 1)/(2*q**2)

    print("=" * 70)
    print("  Closed form of (1 + ℏ_q − ℏ_q²/2)")
    print("=" * 70)
    print()
    print("  Verifying the chain of equalities at q₀:")
    print(f"    1 + ℏ_q − ℏ_q²/2     = {mp.nstr(series_form, 20)}")
    print(f"    1 + (1 − q⁻²)/2      = {mp.nstr(closed_form_1, 20)}")
    print(f"    (3 − q⁻²)/2          = {mp.nstr(closed_form_2, 20)}")
    print(f"    (3q² − 1)/(2q²)      = {mp.nstr(closed_form_3, 20)}")
    print()
    # All differences must be zero (modulo numerical precision):
    diff_1 = abs(series_form - closed_form_1)
    diff_2 = abs(closed_form_1 - closed_form_2)
    diff_3 = abs(closed_form_2 - closed_form_3)
    print(f"  |series_form − closed_form_1|    = {mp.nstr(diff_1, 3)}")
    print(f"  |closed_form_1 − closed_form_2|  = {mp.nstr(diff_2, 3)}")
    print(f"  |closed_form_2 − closed_form_3|  = {mp.nstr(diff_3, 3)}")
    print(f"  (all should be 0 at machine precision — ring identity)")
    print()

    # ---------------------------------------------------------------
    # Use the closed form to close m_K²/m_π² at sub-ppm
    # ---------------------------------------------------------------
    print("-" * 70)
    print("  Full meson closure form (single closed-form derived expression)")
    print("-" * 70)
    print()
    # α_em is DERIVED, never imported. Previously this line hardcoded the
    # literal mp.mpf("137.035944") — the CS-corrected value copied in as a
    # constant. A hardcoded literal sitting a few hundred ppb from CODATA is
    # exactly the pattern the canonical-watcher flags, and it made the meson
    # closure depend on a number the script did not compute.
    #
    # We now build the same quantity from the framework's own objects:
    #   bare      = q·[9]_q·[10]_q                      (force-carrier crossings)
    #   c₁        = (CS(T₂,₉)+CS(T₃,₅))·([2]_q/2)·ℏ_q²/bare
    #   κ_gram    = det G_classical / det G_q-deformed
    #   α_em⁻¹    = bare·(1 + c₁/(1 − c₁·κ_gram))      EXACT, all orders
    #
    # NOTE ON ORDER: the correction tower Σ_{j≥1} c₁ʲκ^{j−1} is geometric with
    # ratio c₁·κ ≈ 2.7e-3, so it sums in closed form — there is no truncation
    # and no order parameter to get wrong. `pyhecke` historically shipped the
    # order-2 Taylor polynomial `1 + c₁ + c₁²κ`; that cost 11.06 ppb and is
    # now fixed there too.
    #
    # The residual that survives exact resummation is ≈ −467.6 ppb against
    # CODATA 137.035999177. That is STRUCTURAL — no further orders exist to
    # add. The order sweep below exhibits the convergence onto the exact value.
    alpha_em_inv = _alpha_em_inv_derived(q)          # exact resummation
    alpha_em = 1 / alpha_em_inv
    m_pi = mp.mpf(M_PI_PM_MEV_VALIDATION)
    m_K  = mp.mpf(M_K_PM_MEV_VALIDATION)
    prod_34 = q_int(3, q) * q_int(4, q)
    # DE-FITTED: the physical EM factor is the FULL series, not the
    # two-term truncation `closed_form_3 = (3q²−1)/(2q²)`. The identity
    # closed_form_3 == series_form is still checked above and still holds;
    # it is simply no longer what gets used. See module docstring.
    em_factor = 1 + mp.log(1 + hbar_q)
    prediction = prod_34 + alpha_em/mp.pi * em_factor
    measured = (m_K / m_pi)**2
    miss_ppm = float((prediction - measured)/measured) * 1e6  # float64-ok: frozen witness JSON float full_meson_miss_ppm (zero-drift)

    print(f"  m_K²/m_π² = [3]_q · [4]_q  +  (α_em / π) · (1 + log(1+ℏ_q))")
    print()
    print(f"    α_em⁻¹ (DERIVED, exact resummation) = {mp.nstr(alpha_em_inv, 15)}")
    print(f"    [3]_q · [4]_q         = {mp.nstr(prod_34, 8)}")
    print(f"    (α_em / π) · em_factor = {mp.nstr(alpha_em / mp.pi * em_factor, 8)}")
    print(f"    prediction             = {mp.nstr(prediction, 8)}")
    print(f"    measured  (PDG)        = {mp.nstr(measured, 8)}")
    print(f"    full miss              = {miss_ppm:+.3f} ppm  ({miss_ppm*1e3:+.1f} ppb)")
    print()

    # ---------------------------------------------------------------
    # Order sensitivity of the CS tower — is the residual a truncation
    # artifact, or structural?
    # ---------------------------------------------------------------
    print("-" * 70)
    print("  CS-tower order sensitivity (is the residual a truncation?)")
    print("-" * 70)
    print()
    order_rows = []
    for k in (0, 1, 2, 3, 6, 12, None):
        a_inv_k = _alpha_em_inv_derived(q, order=k)
        pred_k = prod_34 + (1 / a_inv_k) / mp.pi * em_factor
        ppb_k = float((pred_k - measured) / measured) * 1e9  # float64-ok: frozen witness JSON float meson_miss_ppb (zero-drift)
        order_rows.append((k, float(a_inv_k), ppb_k))  # float64-ok: frozen witness JSON float alpha_em_inv (zero-drift)
        tag = ("  <-- EXACT (canonical)" if k is None
               else "  <-- old truncation" if k == 2 else "")
        label = "exact" if k is None else f"{k:5d}"
        print(f"    order {label:>5s}:  α_em⁻¹ = {mp.nstr(a_inv_k, 12)}   "
              f"m_K²/m_π² miss = {ppb_k:+10.1f} ppb{tag}")
    print()
    print("    The tower is geometric with ratio c₁·κ_gram ≈ 2.7e-3, so it")
    print("    CONVERGES — but not onto the measurement. The residual that")
    print("    survives resummation is structural, not a truncation artifact.")
    print()

    # ---------------------------------------------------------------
    # Structural reading of the RETIRED truncation — kept as a record of
    # what was argued, NOT as a justification. The "3 generations" reading
    # was applied to (3q²−1)/(2q²) after the truncation order had already
    # been picked; it explains the closed form's coefficients but supplies
    # no reason to stop the series at ℏ². Retained so a later reader can
    # see the argument that was made and why it does not survive.
    # ---------------------------------------------------------------
    print("-" * 70)
    print("  Structural reading of the RETIRED (3q²−1)/(2q²) [not a justification]")
    print("-" * 70)
    print()
    print("  Numerator 3q² − 1:")
    print("    • 3 is the number of saturating-genus generation torus knots")
    print("      on Bring's surface (T(2,3), T(2,5), T(2,7) — gen 1/2/3).")
    print("    • q² is the substrate's squared coupling parameter.")
    print("    • −1 is the unit subtraction (= q²·q⁻² when normalising the")
    print("      LO Planck-quantum-squared correction).")
    print("  Denominator 2q²:")
    print("    • 2 is the standard EM-self-energy halving (Casimir factor).")
    print("    • q² puts everything on the substrate-natural scale.")
    print()
    print("  ⟹ structural form: (3 generations · substrate − unit) / (2 ·")
    print("    substrate²). Consistent with the EM channel being the sinh/")
    print("    Coulomb part of #1417's [n]_q = sinh(nλ)/sinh(λ) decomposition")
    print("    (sinh = Coulomb), and with the framework's three-generation")
    print("    saturation on Bring's surface.")
    print()

    # ---------------------------------------------------------------
    # Truncation-order sweep — the evidence that stopping at ℏ² is a fit
    # ---------------------------------------------------------------
    print("-" * 70)
    print("  Log-series truncation order vs m_K/m_π error (the fit test)")
    print("-" * 70)
    print()
    order_sweep = []
    _partial = mp.mpf(0)
    for _N in range(1, 9):
        _partial += (-1) ** (_N + 1) * hbar_q ** _N / _N
        _pred = mp.sqrt(prod_34 + alpha_em / mp.pi * (1 + _partial))
        _err = abs(_pred - m_K / m_pi) / (m_K / m_pi) * mp.mpf(10) ** 9
        order_sweep.append((_N, _err))
        print(f"    stop at ℏ^{_N} → {mp.nstr(_err, 8):>12s} ppb")
    _conv = abs(mp.sqrt(prediction) - m_K / m_pi) / (m_K / m_pi) * mp.mpf(10) ** 9
    order_sweep.append((None, _conv))
    print(f"    untruncated  → {mp.nstr(_conv, 8):>12s} ppb   ← SHIPPED")
    print()
    print("    Order 2 is the ONLY order below the converged limit. Every")
    print("    further term walks away from the data. That non-monotonic dip")
    print("    is the signature of a stopping point chosen against the data.")
    print()

    w = WitnessBuilder("meson-em-sinh-closed-form", engine="mpmath",
                       start_time=_t0)
    w.set_description(
        f"Meson m_K²/m_π² closure: [3]_q[4]_q + (α_em/π)·(1 + log(1+ℏ_q)), "
        f"the FULL series. At q₀: {miss_ppm:+.3f} ppm. DE-FITTED 2026-08-22 "
        f"(owner directive 2026-08-09): the two-term truncation "
        f"(3q²−1)/(2q²) was removed as a data-selected stopping point — it "
        f"is the ONLY order below the series limit (23.45 ppb vs a "
        f"converged 51.475 ppb), the signature of a fit. The ring identity "
        f"(1+ℏ_q−ℏ_q²/2) = (3q²−1)/(2q²) remains exact and is still "
        f"verified here; it is the identification of that truncation as the "
        f"physical factor that was wrong. Cost 23.45 → 51.48 ppb, still "
        f"inside the 263.6 ppb L2 target at 5.1x margin."
    )
    w.set_audit_only("docs/audits/2026-05-28-meson-mass-ratio-derived-vs-fitted.md")
    w.add_data("series_form_at_q0", str(mp.nstr(series_form, 20)))
    w.add_data("closed_form_at_q0", str(mp.nstr(closed_form_3, 20)))
    w.add_data("ring_identity_residual", float(diff_3))  # float64-ok: frozen witness JSON float ring_identity_residual (zero-drift)
    w.add_data("full_meson_miss_ppm", miss_ppm)
    w.add_data("em_factor_form", "1 + log(1 + hbar_q)  [FULL series, de-fitted 2026-08-22]")
    w.add_data("em_factor_at_q0", str(mp.nstr(em_factor, 20)))
    w.add_data("em_truncation_order_sweep_ppb",
               [{"stop_at_hbar_power": k, "m_K_over_m_pi_err_ppb": fmt(v, 12)}
                for k, v in order_sweep])
    w.add_data("em_truncation_order_sweep_note",
               "Order 2 is the ONLY stopping order below the converged "
               "limit (51.4754 ppb) — a non-monotonic dip. That is why the "
               "two-term truncation is a fit and not a derivation.")
    w.add_data("alpha_em_inv_derived_exact", str(mp.nstr(alpha_em_inv, 15)))
    w.add_data("alpha_em_source", "derived (q·[9]_q·[10]_q dressed by the CS "
                                  "tower); NOT the experimental value")
    w.add_data("cs_tower_order_sweep",
               [{"order": ("exact" if k is None else k),
                 "alpha_em_inv": a, "meson_miss_ppb": p}
                for k, a, p in order_rows])
    w.add_data("cs_tower_converges_but_not_to_measurement", True)
    w.add_assertion("closed_form_ring_identity",
                    computed=1 if diff_3 < mp.mpf("1e-30") else 0,
                    expected=1, tolerance=0,
                    source="(1+ℏ_q−ℏ_q²/2) = (3q²−1)/(2q²) at machine precision")
    w.add_assertion("meson_sub_ppm",
                    computed=1 if abs(miss_ppm) < 1 else 0,
                    expected=1, tolerance=0,
                    source="full m_K²/m_π² closure < 1 ppm with closed form")
    import q_parameter as _qp  # anchor of the q this run read (qou-po7i)
    _Q0_STAMP = {"q0Anchor": "muon" if _qp._anchor in ("ideal", "muon") else "proton",
                 "q0Value": _qp.Q_50_DIGIT_STR, "q0AnchorReason": "reads q through q_parameter"}
    print(f"  Witness: {w.save(_Q0_STAMP)}")


if __name__ == "__main__":
    main()
