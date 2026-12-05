"""mpmath (arbitrary-precision) substrate constants and the ``*_at(dps)``
functions, and the exact q_int. Each function has a stub that raises when mpmath is missing.

Private: import these names from :mod:`qou_substrate.constants`, which
re-exports them. Split out of ``constants.py`` with no code change (#11252).
"""

from __future__ import annotations

from typing import TYPE_CHECKING, Optional

if TYPE_CHECKING:  # annotations only; no import-time coupling
    from .precision import Mpf

from ._constants_f64 import (
    MASS_RATIO_MU_E_STR,
    MASS_RATIO_P_E_STR,
    Q,
    _SHADOW_DERIVED_WE,
)
# ── q_int: EXACT, not float64 (2026-09-19, bean `qou-oiz3`) ──────
# This function used to be `(Q**n - Q_INV**n) / HA` over the binary64
# globals above. It is the ROOT of the corpus-wide float64 leak that
# PR #7245 mis-attributed to `pyhecke/wedderburn.py`: that module only
# CALLS this, accumulating into an `mp.mpf`, so its results are
# mpf-TYPED and float64-VALUED — they print 40 digits and carry ~16.
#
# The error is NOT bounded by float64 eps: `q_factorial(n)` multiplies
# n such factors, so it grows with the strand count. Measured worst
# relative move of `wedderburn_weight` over all partitions:
#   n=3 3.05e-16 · n=6 8.75e-16 · n=9 1.62e-15 · n=12 2.41e-15
# n = 3A, so at A >= 3 the L1 target (1 ppQ = 1e-15) was MISSED in the
# Wedderburn-weight layer, invisibly.
#
# Two caches. `_Q_AT_CACHE` exists because `q_at` is an uncached Newton
# solve and `q_int` is called inside O(n^2) hook loops. Both are keyed
# on the working precision and both are built INSIDE an explicit
# precision context, so neither can inherit the ambient `mp.dps` of
# whoever touched it first (the cached-mpf trap).
#
# `_Q_INT_DPS_FLOOR` is deliberate: mpmath's ambient default is 15 dps,
# so returning at the ambient precision would hand a bare-import caller
# FEWER digits than the float64 route it replaces. The floor makes the
# change non-regressive at every call site.
_Q_AT_CACHE: dict = {}
_Q_INT_CACHE: dict = {}
_Q_INT_DPS_FLOOR = 50


def _q_at_cached(dps: int) -> Mpf:
    """`q_at(dps)`, memoised on dps. `q_at` sets its own working
    precision, so the cached value carries `dps` digits whatever the
    ambient `mp.dps` was at first touch."""
    v = _Q_AT_CACHE.get(dps)
    if v is None:
        v = q_at(dps)
        _Q_AT_CACHE[dps] = v
    return v


def q_int(n: int) -> Mpf:
    """Quantum integer [n]_q = (q^n - q^{-n}) / (q - q^{-1}).

    Exact mpmath at ``max(mp.dps, 50)``, pinned on the proton anchor
    (`q_at`). Returns an ``mpf``; the previous binary64 return is gone.

    Parameters
    ----------
    n : int
        The index of the quantum integer.

    Returns
    -------
    Mpf
        ``[n]_q`` at ``max(mp.dps, 50)`` digits, cached per ``(n, dps)``.

    Raises
    ------
    RuntimeError
        If mpmath is not installed; there is no float64 fallback.
    """
    if not HAS_MPMATH:
        # No silent float64 fallback — same disposition as the four
        # other fallbacks in this module (owner directive 2026-09-07,
        # AGENTS.md's own worked example of exemption 1).
        raise RuntimeError(
            "q_int requires mpmath: the float64 route was excised "
            "2026-09-19 (bean qou-oiz3) and there is no exact "
            "alternative without it. `pip install mpmath`"
        )
    d = max(_mp.mp.dps, _Q_INT_DPS_FLOOR)
    key = (n, d)
    val = _Q_INT_CACHE.get(key)
    if val is None:
        val = q_int_at(n, q=_q_at_cached(d + 10), dps=d)
        _Q_INT_CACHE[key] = val
    return val

# ── _DPS_DEFAULT: 50 -> 70 (2026-09-19, bean `qou-5eg1`) ─────────
# This was a SURVIVOR of the old serialization floor, not a considered
# ceiling.  `qou_substrate/precision.py:80-82` records the move that
# left it behind, in its own words:
#
#     # Bumped 2026-05-31 (PR #1595): 50->60 output, 65->70 compute.
#
# `_DPS_DEFAULT` was not bumped with it, so for nearly four months the
# whole `_MP` constant family carried 50 digits while `COMPUTE_DPS` was
# 70 and `OUTPUT_DPS` 60.  Measured at `mp.dps = 120` before this
# change: `Q_MP` and `q_at(90)` agree to 50 significant digits and
# diverge at the 51st, |diff| = 1.1000161e-51.  A producer that raised
# compute precision and then `fmt`-serialised an `_MP`-derived value at
# `OUTPUT_DPS = 60` published ten digits that carried no information —
# and they are ARBITRARY digits, not trailing zeros, so the
# float64-padding ratchet cannot see them (it looks for the zero
# signature), `scriptHash` never drifts (the producer's own bytes are
# stable), and the raw-float64 ratchet sees a genuine `mpf`.  Exact
# arithmetic on a truncated input is invisible to all three.
#
# 70 = COMPUTE_DPS, so the constants now carry what the compute layer
# is entitled to assume they carry.
#
# NOT AN ANCHOR CHANGE.  `computations/q_pinning_50_digit.py` calls
# `q_at(mp.dps)` with the dps EXPLICIT (its line 108, after
# `set_compute_dps()`), so the anchor-defining witness is a function of
# `COMPUTE_DPS`, never of this constant.  Verified byte-identical
# across the bump.
_DPS_DEFAULT = 70

# Note: previously this module reused a hardcoded 38-dps string for
# Vol(4_1) from `alpha_em_pslq_uniqueness.py:57`.  That string is
# inaccurate past digit ~30 — its trailing digits do not match the
# Clausen-converged value.  The function `vol_4_1_at` below recomputes
# from scratch at every requested precision, so q is correct at any
# dps the caller asks for.

try:
    import mpmath as _mp

    def vol_4_1_at(dps: int = _DPS_DEFAULT) -> Mpf:
        """Hyperbolic volume of the figure-eight knot, computed at
        requested precision.  Identity: Vol(4_1) = 2 Cl_2(π/3) where
        Cl_2 is the Clausen function (mpmath.clsin).

        Parameters
        ----------
        dps : int, optional
            Decimal digits wanted. The sum runs at ``dps + 10``.

        Returns
        -------
        Mpf
            ``Vol(4_1)`` rounded to the caller's working precision.
        """
        prev = _mp.mp.dps
        try:
            _mp.mp.dps = max(prev, dps + 10)  # +10 guard digits
            vol = 2 * _mp.clsin(2, _mp.pi / 3)
            return +vol  # round to current dps
        finally:
            _mp.mp.dps = prev

    def q_muon_at(dps: int = _DPS_DEFAULT) -> Mpf:
        """CROSS-CHECK: q from the muon-anchor closed form
        q = 1/(1 − √(Vol(4_1)/(m_μ/m_e))). This was the pin until
        2026-05-28; now superseded by q_at() (m_p anchor). Differs from
        q_at() by ~11.5 ppb — that gap is the μ-p tension (9.5σ)."""
        prev = _mp.mp.dps
        try:
            _mp.mp.dps = max(prev, dps + 10)
            vol = vol_4_1_at(dps + 10)
            r = _mp.mpf(MASS_RATIO_MU_E_STR)
            hbar = _mp.sqrt(vol / r)
            q = _mp.mpf(1) / (_mp.mpf(1) - hbar)
            _mp.mp.dps = max(prev, dps)
            return +q
        finally:
            _mp.mp.dps = prev

    def q_at(dps: int = _DPS_DEFAULT) -> Mpf:
        """Return q at requested mpmath precision, pinned from m_p/m_e
        (the most precise anchor) via the proton substrate identity:
            m_p/m_e = 2·(Vol(4_1)/ℏ_q²)·|tr_M(β_Bor)|·[3]_q!/q³ − 12,
            |tr_M(β_Bor)| = (4+h²−3h⁴−h⁶)/(h²+4)   (closed form).
        FITTED INPUT: the offset 12 is fitted, not derived (owner ruling
        2026-12-04; bean qou-694w).
        FACTOR 2: theorem plus named reading (owner tap 2026-12-04,
        "Yes, as a named reading"): 2·Vol(4_1) = Vol(M_V), the mapping
        torus of the letter V = σ₁σ₂⁻¹ (m203); Lean PR #11608. No number
        changes.
        The closed-form tr_M needs no Hecke machinery, so this Newton
        solve is self-contained and exact at any dps. Caller should set
        ``mpmath.mp.dps`` ≥ ``dps`` before further mpmath arithmetic.

        RAW identity (owner ruling 2026-07-03): the fitted habiro_ratio
        tower that briefly dressed this solve (592eade9) is stripped —
        this pin sits ~11.5 ppb from q_muon_at() (the μ–p tension) and
        m_μ is a genuine ~210 ppb prediction at this q₀.

        Parameters
        ----------
        dps : int, optional
            Decimal digits wanted. The Newton solve runs at ``dps + 15``.

        Returns
        -------
        Mpf
            The substrate parameter ``q₀`` on the proton anchor.

        See Also
        --------
        q_str : the same value as a fixed-width decimal string.
        q_muon_at : the muon-anchored solve.
        """
        prev = _mp.mp.dps
        try:
            _mp.mp.dps = max(prev, dps + 15)
            vol = vol_4_1_at(dps + 15)
            mp_me = _mp.mpf(MASS_RATIO_P_E_STR)

            def _resid(q):
                h = q - 1 / q
                hbar_sq = (1 - 1 / q) ** 2
                trM = _mp.fabs((4 + h**2 - 3 * h**4 - h**6) / (h**2 + 4))
                qf3 = (q**2 + 1 + q**(-2)) * (q + q**(-1))
                w = 2 * vol / hbar_sq * (trM * qf3 / q**3) - 12  # FITTED INPUT: the offset 12 (owner ruling 2026-12-04, bean qou-694w)
                if _SHADOW_DERIVED_WE:
                    w = w / (3 + 4 * q**2 * (q**2 - 1) / ((q**4 + 1) * (q**2 + 1)))
                return w - mp_me

            # reference-literal-intentional: Newton starting guess for findroot, not a q0 value;
            # the root is the proton-pinned q0 whatever seed lands in its basin.
            q = _mp.findroot(_resid, _mp.mpf("1.0633633" if _SHADOW_DERIVED_WE else "1.10997858"))
            _mp.mp.dps = max(prev, dps)
            return +q
        finally:
            _mp.mp.dps = prev

    # ── TWO-TERM proton pin: a NAMED COMPARISON, never the default ──
    #
    # Owner ruling 2026-11-20 (Carl): "Revert to 1-term default". The
    # two-term re-pin of q_at() was tried on PR #8554 and reverted: at the
    # two-term pin α_em⁻¹ (form B) moves +0.365 → +75.97 ppb (495σ), while
    # covariant QED insertions give ZERO proton self-energy (PRs #8562,
    # #8565); the μ–p residual points at the muon relation instead (bean
    # qou-6gf9). q_at() above is the one-term proton pin, unchanged. The
    # functions below exist ONLY for explicit one-term-vs-two-term
    # comparison producers. Do not read q₀ from them anywhere else.

    def _proton_identity_residual(q, vol, mp_me, two_term: bool):
        """m_p/m_e(q) − (m_p/m_e)_CODATA for the proton substrate identity.

        one-term : 2·(Vol(4₁)/ℏ_q²)·|tr_M(β_Bor)|·[3]_q!/q³ − 12   (q_at)
        two-term : one-term + |tr_conn(p, V³)|(q),
                   |tr_conn(p, V³)| = 2(q²−1)⁴(q⁴+q²+1)/(27 q⁶)
        All mpmath; caller sets the working precision."""
        h = q - 1 / q
        hbar_sq = (1 - 1 / q) ** 2
        trM = _mp.fabs((4 + h**2 - 3 * h**4 - h**6) / (h**2 + 4))
        qf3 = (q**2 + 1 + q**(-2)) * (q + q**(-1))
        val = 2 * vol / hbar_sq * (trM * qf3 / q**3) - 12  # FITTED INPUT: the offset 12 (owner ruling 2026-12-04, bean qou-694w)
        if two_term:
            q2 = q * q
            val += 2 * (q2 - 1) ** 4 * (q2 * q2 + q2 + 1) / (27 * q2 ** 3)
        return val - mp_me

    def q_proton_two_term_at(dps: int = _DPS_DEFAULT) -> Mpf:
        """COMPARISON pin (NOT the default): q solving the TWO-TERM proton
        identity
            m_p/m_e = 2·(Vol(4₁)/ℏ_q²)·|tr_M(β_Bor)|·[3]_q!/q³ − 12
                      + |tr_conn(p, V³)|(q),
            tr_conn(p, V³) = −2(q²−1)⁴(q⁴+q²+1)/(27 q⁶)
        (Lean `QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm.trace_QAdjp_borromeanV3`,
        plain weighting). Exact mpmath findroot at dps+15 guard digits.
        Sits +11.1709 ppb above q_at() (1.10997859515088…).

        Scope: plain weighting at the m_e scale; adjacent insertion is
        non-covariant and the covariant all-pairs projection gives b = 0.
        The owner reverted the default to q_at() on 2026-11-20 (α_em⁻¹ form B
        at 495σ at this pin; PRs #8562/#8565). Use only in labelled
        one-term-vs-two-term comparisons."""
        prev = _mp.mp.dps
        try:
            _mp.mp.dps = max(prev, dps + 15)
            vol = vol_4_1_at(dps + 15)
            mp_me = _mp.mpf(MASS_RATIO_P_E_STR)
            q = _mp.findroot(
                lambda x: _proton_identity_residual(x, vol, mp_me, True),
                # reference-literal-intentional: Newton starting guess, not a q0 value;
                # the root is the proton-pinned q0 whatever seed lands in its basin.
                _mp.mpf("1.10997859"),
            )
            _mp.mp.dps = max(prev, dps)
            return +q
        finally:
            _mp.mp.dps = prev

    def check_proton_pin_self_consistency(dps: int = _DPS_DEFAULT) -> dict:
        """Self-consistency of both derived proton pins: the one-term identity
        residual at q_at(dps) and the two-term identity residual at the
        comparison pin q_proton_two_term_at(dps) must vanish to the working
        precision, and the independent Newton solver q_two_term_borromean_at
        must agree with the comparison pin. Raises AssertionError on failure;
        returns the measured figures."""
        with _mp.workdps(dps + 20):
            vol = vol_4_1_at(dps + 20)
            mp_me = _mp.mpf(MASS_RATIO_P_E_STR)
            tol = _mp.mpf(10) ** (-(dps))
            q1 = q_at(dps + 10)
            r1 = _proton_identity_residual(q1, vol, mp_me, False)
            q2 = q_proton_two_term_at(dps + 10)
            r2 = _proton_identity_residual(q2, vol, mp_me, True)
            # plain adjacent weighting: the comparison pin's own definition. Since
            # #8591 the solver's DEFAULT is the derived covariant all-pairs pin,
            # which coincides with the one-term pin, so it must be named here.
            q_newton = q_two_term_borromean_at(dps + 10, weighting="plain")
            assert abs(r1) < tol, f"one-term pin residual {r1} ≥ {tol}"
            assert abs(r2) < tol, f"two-term comparison pin residual {r2} ≥ {tol}"
            assert abs(q2 - q_newton) < tol, f"two-term solvers disagree: {q2 - q_newton}"
            return {"one_term_residual": r1, "two_term_residual": r2,
                    "two_term_minus_newton": q2 - q_newton}

    def q_str(dps: int = _DPS_DEFAULT) -> str:
        """Return q as a decimal string at requested precision —
        the canonical witness-JSON / Clarabel-HP serialisation.

        Parameters
        ----------
        dps : int, optional
            Significant digits in the string; trailing zeros are kept.

        Returns
        -------
        str
            ``mpmath.nstr(q_at(dps), dps, strip_zeros=False)``.
        """
        return _mp.nstr(q_at(dps), dps, strip_zeros=False)

    # Compute the cached _MP globals at the default precision via
    # `mp.workdps` so this module does NOT mutate the caller's
    # `mp.mp.dps`.  Many downstream scripts set `mp.mp.dps` BEFORE
    # importing q_parameter; the previous global assignment silently
    # overrode their precision setting.  workdps restores on exit.
    with _mp.workdps(_DPS_DEFAULT):
        Q_MP         = q_at(_DPS_DEFAULT)            # m_p-pinned (proton identity)
        VOL_4_1_MP   = vol_4_1_at(_DPS_DEFAULT)
        Q_INV_MP     = _mp.mpf(1) / Q_MP
        # ℏ_q derived from the (m_p-pinned) q, NOT from Vol/m_μ — the
        # latter would be the muon value and inconsistent with Q_MP.
        HBAR_Q_MP    = _mp.mpf(1) - Q_INV_MP
        HBAR_Q_SQ_MP = HBAR_Q_MP ** 2
        HA_MP        = Q_MP - Q_INV_MP
        E_CROSS_MP   = HA_MP / 2
        S_SKEIN_MP   = _mp.sqrt(Q_MP) - _mp.mpf(1) / _mp.sqrt(Q_MP)
        TWO_Q_MP     = Q_MP + Q_INV_MP
        TANH_LN_Q_MP = HA_MP / TWO_Q_MP
        LN_Q_MP      = _mp.log(Q_MP)

    # Canonical 50-digit string — DERIVED from the already-cached Q_MP
    # (no hardcoded literal, no sync drift, no second findroot at import).
    # This is what witness scripts import.
    # PINNED AT 50 DELIBERATELY.  This used to read `_DPS_DEFAULT`, so the
    # bump above would have silently turned a constant whose NAME says 50
    # into a 70-digit string for its ~1500 consumers -- several of which
    # compare it by prefix or by length.  The name is the specification:
    # 50 digits is what this constant means.  Callers that want the full
    # working precision should use `q_str(dps)` / `q_at(dps)`.
    #
    # It is therefore a SECOND 50-dps channel and it is NOT closed by this
    # change: `mpf(Q_50_DIGIT_STR)` caps at 50 wherever it is used (e.g.
    # `pyhecke.constants.alpha_em_inv_mp`).  Measured: 525 committed
    # witnesses publish > 50 significant digits and have a producer that
    # references `Q_50_DIGIT_STR` or an `_MP` constant, against 116 for the
    # `_MP` constants alone.  Bean `qou-5eg1`, still open on that half.
    Q_50_DIGIT_STR = _mp.nstr(Q_MP, 50, strip_zeros=False)
    # The TWO-TERM proton pin, DERIVED (never typed), for explicit
    # one-term-vs-two-term COMPARISON producers only. NOT a default: the
    # owner reverted the default to the one-term pin on 2026-11-20.
    with _mp.workdps(_DPS_DEFAULT):
        Q_PROTON_TWO_TERM_50_DIGIT_STR = _mp.nstr(
            q_proton_two_term_at(_DPS_DEFAULT), 50, strip_zeros=False)

    # ── THE MUON PIN'S ONE NAMED HOME (bean qou-5op4) ──────────────
    #
    # Until now the muon pin had NO canonical source. The proton pin has
    # exactly one — Q_50_DIGIT_STR above. The muon pin had a live derivation
    # (q_muon_at) plus hand-typed copies with two different truncations, and a
    # fixed-string grep for the 17-digit ancestor `1.1099785955541805` finds
    # **336 files** (222 .json, 73 .py, 41 .md). A literal cannot drift from a
    # source it does not have; these had none. That is the defect.
    #
    # THIS IS A FROZEN STRING, NOT A DERIVATION, AND THAT IS THE POINT.
    # `q_muon_at()` re-derives from MASS_RATIO_MU_E_STR and vol_4_1_at(), so it
    # RE-VALUES whenever CODATA moves — and it has. Three values are live today:
    #
    #   frozen (this constant, and AGENTS.md)  1.10997859555733471989976322048…
    #   17-digit ancestor (336 files)          1.1099785955541805…
    #   q_muon_at() as of 2026-08-24           1.10997859564273904668179512938…
    #
    #   rel(derived, frozen)   = 7.694e-11   (0.0769 ppb)
    #   rel(ancestor, frozen)  = 2.842e-12   (0.00284 ppb)
    #
    # Scale, so nobody mis-files this: both are far BELOW the 11.5 ppb μ–p
    # substrate tension (no layer is confused) and far ABOVE the 1 ppQ (1e-15)
    # L1 compute target. A precision defect, not a physics one.
    #
    # WHICH TO USE. A witness that must stay reproducible against its own
    # history imports this constant — it cannot re-value under it. A caller that
    # genuinely wants "the muon pin implied by today's CODATA" calls
    # q_muon_at(). Do not hand-type either; that is what produced the 336.
    #
    # REFRESH PROCEDURE (it goes stale BY DESIGN — that is the trade):
    # this string is only updated by a deliberate, owner-authorised re-pin that
    # also migrates the witnesses recording the old value. Never edit it to
    # silence a drift check. Sequenced behind PR #5500 (muon anchor -> CODATA
    # 2022, audit red, 53 witnesses outstanding) and behind the qou-1c4y
    # migration, whose four constraints — in particular "never re-pin an
    # anchor-DEFINING witness" and "do not split the change" — govern it.
    Q_MUON_50_DIGIT_STR = (
        "1.1099785955573347198997632204832250266562084087801536866079811461449"
    )

    def q_muon_frozen_at(dps: int = _DPS_DEFAULT) -> Mpf:
        """The FROZEN muon pin as an mpf — reproducible, does not re-value.

        The counterpart to `q_muon_at()`, which derives and therefore moves
        with CODATA. Use this when a recorded value must still mean the same
        thing when read back later; use `q_muon_at()` when you want the pin
        implied by today's inputs. Bean qou-5op4.
        """
        prev = _mp.mp.dps
        try:
            _mp.mp.dps = max(prev, dps + 10)
            q = _mp.mpf(Q_MUON_50_DIGIT_STR)
            _mp.mp.dps = max(prev, dps)
            return +q
        finally:
            _mp.mp.dps = prev

    HAS_MPMATH = True

    # ── q-PARAMETRIC quantum integers (bean qou-c041) ────────────────
    # The f64 `q_int(n)` above is PINNED to the module's Q: it takes n
    # only, with Q/Q_INV/HA as globals, so it cannot be evaluated at any
    # other q. A symbolic audit
    # (computations/audits/q_integer_duplication_audit.py) found 366
    # local reimplementations across computations/ and tools/, in 363
    # files, and that pinning is why: callers that vary q had nothing to
    # import. These two are what they can import instead.
    #
    # There are TWO conventions in the corpus and they are NOT
    # interchangeable — 126 definitions use the symmetric form, 30 the
    # classical one. They never take the same value anywhere both are
    # defined (Lean: QOU.Substrate.QIntegerConventions, sorry-free), so
    # pick deliberately:
    #
    #   symmetric  — quantum dimensions, Markov trace, Wedderburn
    #                weights, normalised Hecke bases
    #   classical  — the T_w (Iwahori, unnormalised) basis, Coxeter-length
    #                and coinvariant Poincare gradings, Gaussian binomials
    #
    # Bridge, proved in that Lean file at n = 2,3 and checked symbolically
    # to n = 7:   q^(n-1) * [n]_symmetric(q) = [n]_classical(q^2).

    def q_int_at(n: int, q: Optional[Mpf] = None, dps: int = _DPS_DEFAULT) -> Mpf:
        """SYMMETRIC (balanced) quantum integer, q-parametric.

            [n]_q = (q^n - q^-n) / (q - q^-1)

        `q` defaults to the module's substrate value at `dps`. The
        removable singularity at q = 1 is handled: [n]_q -> n there,
        which the naive quotient reaches as 0/0 (a ZeroDivisionError in
        several corpus copies).

        Parameters
        ----------
        n : int
            The index of the quantum integer.
        q : Mpf, optional
            The deformation parameter; ``q_at(dps)`` when omitted.
        dps : int, optional
            Decimal digits of working precision.

        Returns
        -------
        Mpf
            The balanced quantum integer ``[n]_q``.

        See Also
        --------
        q_int_classical_at : the unbalanced ``(q^n - 1)/(q - 1)``.
        """
        prev = _mp.mp.dps
        try:
            _mp.mp.dps = max(prev, dps + 10)
            qq = q_at(dps + 10) if q is None else _mp.mpf(q)
            if qq == 1:
                _mp.mp.dps = max(prev, dps)
                return +_mp.mpf(n)
            val = (qq ** n - qq ** (-n)) / (qq - 1 / qq)
            _mp.mp.dps = max(prev, dps)
            return +val
        finally:
            _mp.mp.dps = prev

    def q_int_classical_at(n: int, q: Optional[Mpf] = None, dps: int = _DPS_DEFAULT) -> Mpf:
        """CLASSICAL (Gaussian) quantum integer, q-parametric.

            [n]_q = (q^n - 1) / (q - 1) = 1 + q + ... + q^(n-1)

        Computed as the geometric sum, so it is total: defined at every
        q including q = 1, where it is n. This is NOT the symmetric
        bracket — see the block comment above before choosing.
        """
        prev = _mp.mp.dps
        try:
            _mp.mp.dps = max(prev, dps + 10)
            qq = q_at(dps + 10) if q is None else _mp.mpf(q)
            val = _mp.fsum(qq ** i for i in range(n))
            _mp.mp.dps = max(prev, dps)
            return +val
        finally:
            _mp.mp.dps = prev

    # ── Borromean V³ = (σ₁σ₂⁻¹)³ 3-strand weight-space traces & two-term pin ──
    # Backed by sorry-free Lean 4 theorems in
    # `QOU/BraidsAndKnots/NucleonWeightSpaceTwoTerm.lean` (bean qou-7ph7).
    # Tier A additive helpers: these do NOT modify `q_at()` or `Q_50_DIGIT_STR`.

    def tr_borromean_v3_at(q: Optional[Mpf] = None, dps: int = _DPS_DEFAULT) -> Mpf:
        """3D weight-space trace of the Borromean braid V³ = (σ₁σ₂⁻¹)³ on W_p or W_n.

        Lean 4: `QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm.trace_borromeanV3A`
        (and `trace_borromeanV3B`):
            tr(V³) = (-q¹² + 3q¹⁰ - 3q⁸ + 5q⁶ - 3q⁴ + 3q² - 1) / q⁶.
        """
        prev = _mp.mp.dps
        try:
            _mp.mp.dps = max(prev, dps + 15)
            qq = q_at(dps + 15) if q is None else _mp.mpf(q)
            q2 = qq ** 2
            num = -(q2 ** 6) + 3 * (q2 ** 5) - 3 * (q2 ** 4) + 5 * (q2 ** 3) - 3 * (q2 ** 2) + 3 * q2 - 1
            val = num / (q2 ** 3)
            _mp.mp.dps = max(prev, dps)
            return +val
        finally:
            _mp.mp.dps = prev

    def tr_e21_borromean_v3_at(q: Optional[Mpf] = None, dps: int = _DPS_DEFAULT) -> Mpf:
        """2D mixed-symmetry (2,1)-projected trace tr(e_{(2,1)} V³) = tr(V³) - 1.

        Lean 4: `QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm.trace_e21p_borromeanV3`
        (and `trace_e21n_borromeanV3`):
            tr(e_{(2,1)} V³) = -(q⁴ - q² + 1)(q⁸ - 2q⁶ - 2q² + 1) / q⁶.
        """
        prev = _mp.mp.dps
        try:
            _mp.mp.dps = max(prev, dps + 15)
            qq = q_at(dps + 15) if q is None else _mp.mpf(q)
            q2 = qq ** 2
            val = -(q2 ** 2 - q2 + 1) * (q2 ** 4 - 2 * (q2 ** 3) - 2 * q2 + 1) / (q2 ** 3)
            _mp.mp.dps = max(prev, dps)
            return +val
        finally:
            _mp.mp.dps = prev

    def tr_conn_borromean_p_at(q: Optional[Mpf] = None, dps: int = _DPS_DEFAULT) -> Mpf:
        """DEPRECATED unweighted (1/3) connected Borromean charge trace on W_p.

        WARNING (TN-10 / bean qou-v4iw): omits the canonical U_q(sl₂) pivotal /
        Nakayama quantum-trace factor K^{⊗3}/[2]_q³ (which acts as q/[2]_q³ on
        W_p, shifting the connected n−p difference by 2.607x at q₀). Prefer
        ``qtrace_conn_borromean_p_at`` for physical Convention-D traces; retain
        this helper only for ``weighting='plain'`` historical comparisons:
            tr_bar_conn(p, V³) = (1/3) tr((Q₁₂^(p) + Q₂₃^(p)) V_p³)
                               = -2(q² - 1)⁴(q⁴ + q² + 1) / (27 q⁶).

        Lean 4: (1/3) * `QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm.trace_QAdjp_borromeanV3`.
        """
        import warnings as _warnings
        _warnings.warn(
            "tr_conn_borromean_p_at computes the unweighted (1/3) matrix trace "
            "without the pivotal K^{⊗3}/[2]_q³ factor (2.607x off Convention D); "
            "use qtrace_conn_borromean_p_at instead.",
            DeprecationWarning,
            stacklevel=2,
        )
        prev = _mp.mp.dps
        try:
            _mp.mp.dps = max(prev, dps + 15)
            qq = q_at(dps + 15) if q is None else _mp.mpf(q)
            q2 = qq ** 2
            val = -2 * ((q2 - 1) ** 4) * (q2 ** 2 + q2 + 1) / (27 * (q2 ** 3))
            _mp.mp.dps = max(prev, dps)
            return +val
        finally:
            _mp.mp.dps = prev

    def tr_conn_borromean_n_at(q: Optional[Mpf] = None, dps: int = _DPS_DEFAULT) -> Mpf:
        """DEPRECATED unweighted (1/3) connected Borromean charge trace on W_n.

        WARNING (TN-10 / bean qou-v4iw): omits the canonical U_q(sl₂) pivotal /
        Nakayama quantum-trace factor K^{⊗3}/[2]_q³ (which acts as q⁻¹/[2]_q³
        on W_n, shifting the connected n−p difference by 2.607x at q₀). Prefer
        ``qtrace_conn_borromean_n_at`` for physical Convention-D traces; retain
        this helper only for ``weighting='plain'`` historical comparisons:
            tr_bar_conn(n, V³) = (1/3) (tr((Q₁₂^(n) + Q₂₃^(n)) V_n³) + (2/9) tr(V_n³))
                               = +(q² - 1)⁴(2q⁴ - q² + 2) / (27 q⁶).

        Lean 4: (1/3) * `QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm.trace_QAdjn_borromeanV3_connected`.
        """
        import warnings as _warnings
        _warnings.warn(
            "tr_conn_borromean_n_at computes the unweighted (1/3) matrix trace "
            "without the pivotal K^{⊗3}/[2]_q³ factor (2.607x off Convention D); "
            "use qtrace_conn_borromean_n_at instead.",
            DeprecationWarning,
            stacklevel=2,
        )
        prev = _mp.mp.dps
        try:
            _mp.mp.dps = max(prev, dps + 15)
            qq = q_at(dps + 15) if q is None else _mp.mpf(q)
            q2 = qq ** 2
            val = ((q2 - 1) ** 4) * (2 * (q2 ** 2) - q2 + 2) / (27 * (q2 ** 3))
            _mp.mp.dps = max(prev, dps)
            return +val
        finally:
            _mp.mp.dps = prev

    def tr_conn_borromean_diff_at(q: Optional[Mpf] = None, dps: int = _DPS_DEFAULT) -> Mpf:
        """DEPRECATED unweighted (1/3) connected Borromean charge trace difference (n − p).

        WARNING (TN-10 / bean qou-v4iw): omits K^{⊗3}/[2]_q³, yielding
        +6.491089e-4 instead of canonical +2.489702e-4 at q₀ (a 2.607175x error).
        Prefer ``qtrace_conn_borromean_diff_at`` for physical Convention-D traces:
            Δtr_bar_conn(V³) = tr_bar_conn(n, V³) - tr_bar_conn(p, V³)
                             = +(q² - 1)⁴(4q⁴ + q² + 4) / (27 q⁶).

        Lean 4: (1/3) * `QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm.trace_QAdj_connected_diff_borromeanV3`.
        """
        import warnings as _warnings
        _warnings.warn(
            "tr_conn_borromean_diff_at computes the unweighted (1/3) matrix trace "
            "difference (+6.491e-4 vs canonical +2.490e-4, 2.607x off Convention D); "
            "use qtrace_conn_borromean_diff_at instead.",
            DeprecationWarning,
            stacklevel=2,
        )
        prev = _mp.mp.dps
        try:
            _mp.mp.dps = max(prev, dps + 15)
            qq = q_at(dps + 15) if q is None else _mp.mpf(q)
            q2 = qq ** 2
            val = ((q2 - 1) ** 4) * (4 * (q2 ** 2) + q2 + 4) / (27 * (q2 ** 3))
            _mp.mp.dps = max(prev, dps)
            return +val
        finally:
            _mp.mp.dps = prev

    def qtrace_borromean_v3_diff_at(q: Optional[Mpf] = None, dps: int = _DPS_DEFAULT) -> Mpf:
        """Canonical U_q(sl₂) pivotal quantum-trace difference (W_n minus W_p) on pure V³:
            (q⁻¹ - q) · tr(V³) / [2]_q³
            = -(q² - 1) (-q¹² + 3q¹⁰ - 3q⁸ + 5q⁶ - 3q⁴ + 3q² - 1) / (q⁴ (q² + 1)³).

        Unlike the unweighted (1/3) trace (which gives 0 because tr_{W_n}(V³) =
        tr_{W_p}(V³)), the pivotal K^{⊗3}/[2]_q³ weight distinguishes W_n (q⁻¹)
        from W_p (q), giving -0.07698053... at q₀.
        """
        prev = _mp.mp.dps
        try:
            _mp.mp.dps = max(prev, dps + 15)
            qq = q_at(dps + 15) if q is None else _mp.mpf(q)
            q2 = qq ** 2
            num_v3 = (
                -(q2 ** 6) + 3 * (q2 ** 5) - 3 * (q2 ** 4)
                + 5 * (q2 ** 3) - 3 * (q2 ** 2) + 3 * q2 - 1
            )
            val = -(q2 - 1) * num_v3 / ((q2 ** 2) * ((q2 + 1) ** 3))
            _mp.mp.dps = max(prev, dps)
            return +val
        finally:
            _mp.mp.dps = prev

    def qtrace_conn_borromean_p_at(q: Optional[Mpf] = None, dps: int = _DPS_DEFAULT) -> Mpf:
        """Canonical Convention-D quantum-trace connected Borromean charge trace on W_p:
            t_conn(W_p) = q · tr((Q₁₂^(p) + Q₂₃^(p)) V_p³) / [2]_q³
                        = -2(q² - 1)⁴(q⁴ + q² + 1) / (9 q² (q² + 1)³).

        Lean 4: `QOU.BraidsAndKnots.NucleonWeightSpaceQTrace` (`Kp = q`, `[2]_q³ = (q + q⁻¹)³`).
        """
        prev = _mp.mp.dps
        try:
            _mp.mp.dps = max(prev, dps + 15)
            qq = q_at(dps + 15) if q is None else _mp.mpf(q)
            q2 = qq ** 2
            val = -2 * ((q2 - 1) ** 4) * (q2 ** 2 + q2 + 1) / (9 * q2 * ((q2 + 1) ** 3))
            _mp.mp.dps = max(prev, dps)
            return +val
        finally:
            _mp.mp.dps = prev

    def qtrace_conn_borromean_n_at(q: Optional[Mpf] = None, dps: int = _DPS_DEFAULT) -> Mpf:
        """Canonical Convention-D quantum-trace connected Borromean charge trace on W_n:
            t_conn(W_n) = q⁻¹ · (tr((Q₁₂^(n) + Q₂₃^(n)) V_n³) + (2/9) tr(V_n³)) / [2]_q³
                        = +(q² - 1)⁴(2q⁴ - q² + 2) / (9 q⁴ (q² + 1)³).

        Lean 4: `QOU.BraidsAndKnots.NucleonWeightSpaceQTrace` (`Kn = q⁻¹`, `[2]_q³ = (q + q⁻¹)³`).
        """
        prev = _mp.mp.dps
        try:
            _mp.mp.dps = max(prev, dps + 15)
            qq = q_at(dps + 15) if q is None else _mp.mpf(q)
            q2 = qq ** 2
            val = ((q2 - 1) ** 4) * (2 * (q2 ** 2) - q2 + 2) / (9 * (q2 ** 2) * ((q2 + 1) ** 3))
            _mp.mp.dps = max(prev, dps)
            return +val
        finally:
            _mp.mp.dps = prev

    def qtrace_conn_borromean_diff_at(q: Optional[Mpf] = None, dps: int = _DPS_DEFAULT) -> Mpf:
        """Canonical Convention-D quantum-trace connected Borromean difference (W_n minus W_p):
            Δt_conn(V³) = t_conn(W_n) - t_conn(W_p)
                        = +(q - 1)⁴(q + 1)⁴(q² + 2)(2q⁴ + 1) / (9 q⁴ (q² + 1)³).

        Lean 4: `QOU.BraidsAndKnots.NucleonWeightSpaceQTrace.deltaT_adjacent_connected_eq`.
        Evaluates to +2.489702e-4 at q₀ (versus +6.491089e-4 unweighted, a 2.607175x factor).
        """
        prev = _mp.mp.dps
        try:
            _mp.mp.dps = max(prev, dps + 15)
            qq = q_at(dps + 15) if q is None else _mp.mpf(q)
            q2 = qq ** 2
            val = (
                ((q2 - 1) ** 4) * (q2 + 2) * (2 * (q2 ** 2) + 1)
                / (9 * (q2 ** 2) * ((q2 + 1) ** 3))
            )
            _mp.mp.dps = max(prev, dps)
            return +val
        finally:
            _mp.mp.dps = prev

    def q_two_term_borromean_at(dps: int = _DPS_DEFAULT, weighting: str = "derived",
                                insertion: Optional[str] = None) -> Mpf:
        """Parallel two-term connected Borromean proton pin (COMPARISON only; one-term is default).

        Solves:
            2·(Vol(4₁)/ℏ_q²)·F_Bor(q) − 12 + |t_conn(W_p)| = m_p/m_e
        with the DERIVED quantum-trace weighting (bean qou-99qc, Lean
        `NucleonWeightSpaceQTrace.qtrace_crossing_eq_zD`):
            |t_conn(W_p)| = q·|tr((Q₁₂+Q₂₃)_p V_p³)|/[2]_q³ = 3q⁴/(q²+1)³ · |tr_bar_conn(p, V³)|.
        `weighting='plain'` (|tr_bar_conn|, 1/3 normalisation) and `'Kp'` (q·|tr_bar_conn|) are
        historical comparisons only. 14 Newton iterations at `dps + 25` guard digits from
        `q_at(dps + 25)`.

        INSERTION (owner ruling 2026-11-20 16:44): `insertion=None` with the derived weighting is
        the covariant all-pairs insertion, for which M_p^QED,conn = 0 (Q₁₂+Q₂₃+Q₁₃ = 0 on W_p), so
        the pin coincides with the one-term proton pin. `insertion='adjacent'` gives the weighted
        adjacent comparison above; 'plain' and 'Kp' are adjacent-only.

        Does NOT modify `q_at()` or `Q_50_DIGIT_STR`.
        """
        if insertion is None:
            insertion = "all_pairs" if weighting == "derived" else "adjacent"
        if insertion not in ("all_pairs", "adjacent"):
            raise ValueError(f"unknown insertion {insertion!r}")
        if insertion == "all_pairs" and weighting != "derived":
            raise ValueError("the all-pairs insertion is defined with the derived weighting only")
        if weighting not in ("derived", "plain", "Kp"):
            raise ValueError(f"unknown weighting {weighting!r} (use 'derived', 'plain', 'Kp')")
        prev = _mp.mp.dps
        try:
            work_dps = max(prev, dps + 25)
            _mp.mp.dps = work_dps
            vol = vol_4_1_at(work_dps)
            mp_me = _mp.mpf(MASS_RATIO_P_E_STR)

            def _f(qq):
                h = qq - 1 / qq
                hbar_sq = (1 - 1 / qq) ** 2
                trM = _mp.fabs((4 + h ** 2 - 3 * h ** 4 - h ** 6) / (h ** 2 + 4))
                qf3 = (qq ** 2 + 1 + qq ** (-2)) * (qq + qq ** (-1))
                qcd_term = 2 * vol / hbar_sq * (trM * qf3 / (qq ** 3)) - 12  # FITTED INPUT: the offset 12 (owner ruling 2026-12-04, bean qou-694w)
                q2 = qq ** 2
                tr_conn_p_abs = 2 * ((q2 - 1) ** 4) * (q2 ** 2 + q2 + 1) / (27 * (q2 ** 3))
                if insertion == "all_pairs":
                    w = _mp.mpf(0)
                elif weighting == "derived":
                    w = 3 * q2 ** 2 / (q2 + 1) ** 3
                elif weighting == "Kp":
                    w = qq
                else:
                    w = _mp.mpf(1)
                tot = qcd_term + w * tr_conn_p_abs
                if _SHADOW_DERIVED_WE:
                    tot = tot / (3 + 4 * q2 * (q2 - 1) / ((q2 ** 2 + 1) * (q2 + 1)))
                return tot - mp_me

            q = q_at(work_dps)
            eps = _mp.mpf(10) ** (-(work_dps // 2))
            for _ in range(14):
                fq = _f(q)
                dfq = (_f(q + eps) - _f(q - eps)) / (2 * eps)
                if dfq == 0:
                    break
                q = q - fq / dfq
            _mp.mp.dps = max(prev, dps)
            return +q
        finally:
            _mp.mp.dps = prev


except ImportError:
    HAS_MPMATH = False

    def vol_4_1_at(dps: int = _DPS_DEFAULT) -> Mpf:
        raise RuntimeError("vol_4_1_at requires mpmath; install it with `pip install mpmath`")

    def q_at(dps: int = _DPS_DEFAULT) -> Mpf:
        raise RuntimeError("q_at requires mpmath; install it with `pip install mpmath`")

    def q_proton_two_term_at(dps: int = _DPS_DEFAULT) -> Mpf:
        raise RuntimeError("q_proton_two_term_at requires mpmath; install it with `pip install mpmath`")

    def check_proton_pin_self_consistency(dps: int = _DPS_DEFAULT) -> dict:
        raise RuntimeError("check_proton_pin_self_consistency requires mpmath")

    def q_str(dps: int = _DPS_DEFAULT) -> str:
        raise RuntimeError("q_str requires mpmath; install it with `pip install mpmath`")

    # No-mpmath fallback: only the f64-precision q is available. 50-dps
    # work requires mpmath; this string carries f64 precision only.
    Q_50_DIGIT_STR = repr(Q)

    # The frozen muon pin is a STRING, so it survives the no-mpmath path intact
    # — unlike Q_50_DIGIT_STR above, which degrades to f64 here. Bean qou-5op4.
    Q_MUON_50_DIGIT_STR = (
        "1.1099785955573347198997632204832250266562084087801536866079811461449"
    )

    def q_muon_frozen_at(dps: int = _DPS_DEFAULT) -> Mpf:
        raise RuntimeError(
            "q_muon_frozen_at requires mpmath; the frozen string is still "
            "available as Q_MUON_50_DIGIT_STR"
        )

    # These RAISE rather than falling back to f64, matching the four above.
    # A q-integer is an input to quantum dimensions, Markov traces and
    # Wedderburn weights; computing one in binary64 and returning it silently
    # is the failure the NO-FLOAT64 discipline exists to prevent, and a caller
    # cannot tell a degraded result from a good one. Failing loudly is the
    # corpus convention here (cf. q_parameter.py, "Refusing to fall back to
    # proton silently"). Owner directive, 2026-09-07.

    def q_int_at(n: int, q: Optional[Mpf] = None, dps: int = _DPS_DEFAULT) -> Mpf:
        raise RuntimeError("q_int_at requires mpmath; install it with `pip install mpmath`")

    def q_int_classical_at(n: int, q: Optional[Mpf] = None, dps: int = _DPS_DEFAULT) -> Mpf:
        raise RuntimeError(
            "q_int_classical_at requires mpmath; install it with `pip install mpmath`"
        )

    def tr_borromean_v3_at(q: Optional[Mpf] = None, dps: int = _DPS_DEFAULT) -> Mpf:
        raise RuntimeError("tr_borromean_v3_at requires mpmath; install it with `pip install mpmath`")

    def tr_e21_borromean_v3_at(q: Optional[Mpf] = None, dps: int = _DPS_DEFAULT) -> Mpf:
        raise RuntimeError("tr_e21_borromean_v3_at requires mpmath; install it with `pip install mpmath`")

    def tr_conn_borromean_p_at(q: Optional[Mpf] = None, dps: int = _DPS_DEFAULT) -> Mpf:
        raise RuntimeError("tr_conn_borromean_p_at requires mpmath; install it with `pip install mpmath`")

    def tr_conn_borromean_n_at(q: Optional[Mpf] = None, dps: int = _DPS_DEFAULT) -> Mpf:
        raise RuntimeError("tr_conn_borromean_n_at requires mpmath; install it with `pip install mpmath`")

    def tr_conn_borromean_diff_at(q: Optional[Mpf] = None, dps: int = _DPS_DEFAULT) -> Mpf:
        raise RuntimeError("tr_conn_borromean_diff_at requires mpmath; install it with `pip install mpmath`")

    def qtrace_borromean_v3_diff_at(q: Optional[Mpf] = None, dps: int = _DPS_DEFAULT) -> Mpf:
        raise RuntimeError("qtrace_borromean_v3_diff_at requires mpmath; install it with `pip install mpmath`")

    def qtrace_conn_borromean_p_at(q: Optional[Mpf] = None, dps: int = _DPS_DEFAULT) -> Mpf:
        raise RuntimeError("qtrace_conn_borromean_p_at requires mpmath; install it with `pip install mpmath`")

    def qtrace_conn_borromean_n_at(q: Optional[Mpf] = None, dps: int = _DPS_DEFAULT) -> Mpf:
        raise RuntimeError("qtrace_conn_borromean_n_at requires mpmath; install it with `pip install mpmath`")

    def qtrace_conn_borromean_diff_at(q: Optional[Mpf] = None, dps: int = _DPS_DEFAULT) -> Mpf:
        raise RuntimeError("qtrace_conn_borromean_diff_at requires mpmath; install it with `pip install mpmath`")

    def q_two_term_borromean_at(dps: int = _DPS_DEFAULT, weighting: str = "derived",
                                insertion: Optional[str] = None) -> Mpf:
        raise RuntimeError("q_two_term_borromean_at requires mpmath; install it with `pip install mpmath`")
