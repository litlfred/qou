"""qbeta_e0 — the ONE place E_0, the Q_beta energy scale, is defined.

# Ref: AGENTS.md §"OWNER RULING (2026-09-03)" — the full-tower directive
# Ref: docs/audits/2026-09-12-zd-gap-anatomy-and-three-undone-migrations.md

WHY THIS MODULE EXISTS.  E_0 had TWO live forms in `computations/qbeta/`,
differing by 1/(1 - hbar_q^2) = +0.9915 %:

    order-zero    E_0 = m_e / (q(q-1))                    <- most call sites
    tower-summed  E_0 = m_e / (q(q-1)) / (1 - hbar_q^2)   <- qbeta_bar_branch_refuted_probe:88,
                                                             marked "tower-summed, as ruled"

Nothing reconciled them, so two producers computing "the same" Q_beta differed
by 1 % with no signal at either call site.  Unified here on owner instruction,
2026-09-12.

WHICH FORM IS CANONICAL, and why: the TOWER-SUMMED one.  The owner ruled
2026-09-03 that "the QOU should be on the full tower in the derivations to the
standard model -- should make use of the full tower even though what is
observable is only order zero", and the one producer that already carried the
tower sum annotated it "as ruled".  `order_zero()` is kept, named for what it
is, so a historical figure stays reproducible.

🛑 WHAT IS *NOT* ESTABLISHED HERE.  That the tower sum IS the geometric series
Sum_{k>=0} hbar_q^{2k} = 1/(1 - hbar_q^2) is taken from the one live precedent,
NOT derived.  I did not find a derivation of that series in the corpus and did
not construct one -- inventing it would be exactly the laundering AGENTS.md
forbids.  So `tower_summed()` is canonical BY RULING and its series is an
OPEN derivation, tracked as bean qou-y3bm.  A later agent deriving a different
tower sum changes this function, not its call sites -- which is the point of
routing everything through one module.

OWNER RULING 2026-12-04 (U-1 on the braid class; card "Adopt m_e/f as U-1", 15:44Z):
the canonical scale is now `class_unit` = m_e / f, f = q^2 (q^2-1)/(q^4+1) the rewrite share of
the electron's class mass (def:mass-identity), with the same tower factor.  E_0 = m_e/(q(q-1)) is
its truncation u = q(q+1)/(q^4+1) -> 1 and is KEPT as the documented backup (`order_zero`,
`tower_summed`).  Derivation: docs/audits/2026-12-04-e0-pole-in-decay.md §T12; Lean
QOU.Observations.E0BraidClassUnit.  canonical = tower_summed / u (x 1.0751 at q0).

SCALE, so nobody mistakes this for the Q_beta problem: E_0 moves Q_beta by
0.9915 %.  The convention-D functional moves it by 257x (base to base).  These
are not comparable and fixing E_0 does not address the gap.
"""
from __future__ import annotations
from fractions import Fraction

import pathlib
import sys

_ROOT = pathlib.Path(__file__).resolve().parents[2]
for _p in ("computations", "computations/substrate", "tools/qou-substrate/python"):
    _s = str(_ROOT / _p)
    if _s not in sys.path:
        sys.path.insert(0, _s)

from mpmath import mpf  # noqa: E402

__all__ = ["order_zero", "order_zero_scaled", "tower_summed", "tower_summed_scaled",
           "canonical", "canonical_scaled", "class_unit", "class_unit_scaled", "u1_class_factor", "TOWER_FACTOR_DOC", "tau_electron", "electron_log_unit",
           "electron_log_unit_scaled"]

TOWER_FACTOR_DOC = (
    "1/(1 - hbar_q^2), taken from qbeta_bar_branch_refuted_probe.py:88 "
    "('tower-summed, as ruled'); the series itself is an OPEN derivation "
    "(bean qou-y3bm), canonical by the 2026-09-03 full-tower ruling. "
    "Closed form q^2/(2q-1). The corpus Frobenius dual forces the weight hbar^2 per "
    "level with the all-plus sign, given the hbar_q jet coordinate (a bar pairing "
    "would give q/(q^2-q+1)): "
    "docs/audits/2026-12-04-e0-tower-sum-filament-length.md, "
    "Lean QOU.Nuclear.TowerFactorStructure."
)


def _inputs(q=None, m_e=None):
    """mpf-only, no float64 path — AGENTS.md NO-FLOAT64."""
    import qou_substrate.constants as C
    # 2026-12-04 (red-team E item 1): the default m_e is read from the
    # CODATA table string `M_E_MEV_STR`, not via the float64 `C.M_E_MEV`.
    # An mpf argument is taken as-is (no str round-trip at ambient dps);
    # anything else (str / int / legacy float) still goes through str().
    # An exact Fraction or an Arb ball also passes through as-is (bean qou-sdx10).
    def _keep(x):
        return isinstance(x, Fraction) or type(x).__name__ == "arb"
    q = mpf(C.Q_50_DIGIT_STR) if q is None else (
        +q if isinstance(q, mpf) else q if _keep(q) else mpf(str(q)))
    m_e = mpf(C.M_E_MEV_STR) if m_e is None else (
        +m_e if isinstance(m_e, mpf) else m_e if _keep(m_e) else mpf(str(m_e)))
    return q, m_e


def order_zero(q=None, m_e=None):
    """E_0 = m_e / (q(q-1)).  The N=0 / observable-order form.

    Kept so historical figures (the published 0.168 % cell among them) stay
    reproducible.  NOT canonical — see `canonical`.
    """
    q, m_e = _inputs(q, m_e)
    return m_e / (q * (q - 1))


def order_zero_scaled(x, q):
    """x / (q(q-1)): the order-zero E_0 with numerator x, type-preserving.

    For call sites that must keep their arithmetic exactly as it was (sympy
    symbols, floats, an mpf at the caller's dps, or E_0 in units of m_e with
    x = 1). Same operation order as the inline form it replaces, so the
    result is bit-identical. Owner ruling 2026-11-20 (#8590): historical
    reproductions and probes route their order-zero E_0 through this module,
    labelled, rather than open-coding it. NOT canonical — see `canonical`.
    """
    return x / (q * (q - 1))


def tower_summed(q=None, m_e=None):
    """E_0 = m_e / (q(q-1)) / (1 - hbar_q^2), hbar_q = 1 - 1/q.  BACKUP since 2026-12-04 (was canonical).

    Canonical by the 2026-09-03 full-tower ruling; the series is open
    (`TOWER_FACTOR_DOC`, bean qou-y3bm).
    """
    q, m_e = _inputs(q, m_e)
    hbar = 1 - 1 / q
    return m_e / (q * (q - 1)) / (1 - hbar ** 2)


def tower_summed_scaled(x, q):
    """x / (q(q-1)) / (1 - hbar_q^2), hbar_q = 1 - 1/q: the CANONICAL tower-summed
    E_0 with numerator x, type-preserving (sympy symbols or an mpf at the caller's
    dps; x = 1 gives E_0 in units of m_e). The scaled twin of `tower_summed`, for
    call sites that need the ruled form without the module's own mpf inputs.
    Owner ruling 2026-11-25 (bean qou-of4i): the log binding law uses this form.
    """
    hbar = 1 - 1 / q
    return x / (q * (q - 1)) / (1 - hbar ** 2)


def u1_class_factor(q):
    """u = q(q+1)/(q^4+1): the electron's rewrite share is f = q(q-1) u, u(1) = 1. Type-preserving."""
    return q * (q + 1) / (q ** 4 + 1)


def class_unit_scaled(x, q):
    """x / f with f = q^2 (q^2-1)/(q^4+1): U-1 on the braid class, order zero. Type-preserving.

    Owner ruling 2026-12-04 (Lean QOU.Observations.E0BraidClassUnit). Equals order_zero_scaled(x, q)/u.
    """
    return x * (q ** 4 + 1) / (q ** 2 * (q ** 2 - 1))


def class_unit(q=None, m_e=None):
    """m_e / f in MeV (module mpf inputs), order zero."""
    q, m_e = _inputs(q, m_e)
    return class_unit_scaled(m_e, q)


def canonical_scaled(x, q):
    """CANONICAL, type-preserving: class_unit_scaled(x, q) / (1 - hbar_q^2), hbar_q = 1 - 1/q.

    = tower_summed_scaled(x, q) / u1_class_factor(q).  Owner ruling 2026-12-04.
    """
    hbar = 1 - 1 / q
    return class_unit_scaled(x, q) / (1 - hbar ** 2)


def canonical(q=None, m_e=None):
    """The form every producer should call: U-1 class unit, tower-summed (owner ruling 2026-12-04).

    Before 2026-12-04 this was `tower_summed` (E_0, now the backup).
    """
    q, m_e = _inputs(q, m_e)
    return canonical_scaled(m_e, q)


def covariant_np_unit_scaled(x, q):
    """COVARIANT n–p unit, type-preserving: x · [2]² / m_rw · 1/(1 − ħ_q²).

    Owner rulings 2026-12-07: premise H (20:15Z, a mass ratio is a ratio of class masses, degree 0)
    and "Wire K2, quantum [2]²" (21:02Z). The unit is the electron's rewrite channel
    m_rw = [2]·q⁻²·(q − q⁻¹) read per state on the Hopf link's minimal representative (braid
    index 2, quantum state count [2]² = [1] + [3] on the aether fusion graph). Value 2 at q = 1 for
    the per-state n–p functional; handedness +2. Used ONLY for the n–p cell (Q_β, m_n − m_p, m_n);
    every other E₀ consumer keeps ``canonical``. Audits ``docs/audits/2026-12-07-np-u1-unit-covariance.md``,
    ``docs/audits/2026-12-07-np-count-four.md``; Lean ``QOU.Nuclear.NPU1UnitCovariance``.
    """
    hbar = 1 - 1 / q
    two = q + 1 / q
    m_rw = two * (q - 1 / q) / q ** 2
    return x * two ** 2 / m_rw / (1 - hbar ** 2)


def covariant_np_unit(q=None, m_e=None):
    """m_e · [2]²/m_rw · tower in MeV (module mpf inputs): the n–p unit (owner 2026-12-07 21:02Z)."""
    q, m_e = _inputs(q, m_e)
    return covariant_np_unit_scaled(m_e, q)


def tau_electron(q):
    """tau_e = q^3 (q^4+1)/(q^2+1)^2: convention-D trace of the electron word s0 s1 s0.

    Lean: QOU.Observations.ElectronWeightAdditivity.tauE (= tauD3 of the word).
    Type-preserving (mpf, sympy).
    """
    return q ** 3 * (q ** 4 + 1) / (q ** 2 + 1) ** 2


def electron_log_unit_scaled(x, q):
    """x / (-ln tau_e): the DERIVED per-nat energy unit, numerator x (x = 1: units of m_e).

    For every energy read as a LOG of trace weights (the beta = ln q dictionary,
    log binding laws, log cells): E(y) = m_e * ln y / ln tau_e, i.e. per nat
    |c| = m_e / (-ln tau_e). Forced by additivity over non-interacting parts +
    continuity + CAL-1, with no free constant
    (QOU.Transcendental.MassTheory.ElectronCategoricalEnergy.cal1_unique, PR #9718;
    audit docs/audits/2026-11-27-electron-categorical-weight.md).
    As a multiple of E_0 = m_e/(q(q-1)) it is q(q-1)/(-ln tau_e) (0.3305 at q0).
    Owner card 2026-11-27 ("Wire it, report the misses"): log-of-trace energies use
    this unit. It is NOT a unit for energies LINEAR in a trace (those are not
    additive; ElectronWeightAdditivity.linear_trace_chart_not_additive).
    Needs mpmath's log; for sympy input pass sympy's log via the caller.
    """
    from mpmath import log as _log
    return x / (-_log(tau_electron(q)))


def electron_log_unit(q=None, m_e=None):
    """The derived per-nat unit m_e / (-ln tau_e) in MeV (module mpf inputs)."""
    q, m_e = _inputs(q, m_e)
    return electron_log_unit_scaled(m_e, q)


if __name__ == "__main__":  # pragma: no cover
    from mpmath import mp, nstr
    with mp.workdps(max(50, mp.dps)):
        print(f"order_zero   = {nstr(order_zero(), 14)} MeV")
        print(f"tower_summed = {nstr(tower_summed(), 14)} MeV   (E_0 backup)")
        print(f"canonical    = {nstr(canonical(), 14)} MeV   <- U-1 class unit (2026-12-04)")
        print(f"ratio        = {nstr(tower_summed() / order_zero(), 12)}")
    print(f"electron_log_unit = {nstr(electron_log_unit(), 14)} MeV per nat  <- log-of-trace energies")
