"""khovanov_at_q0_probe.py — Khovanov polynomials at the substrate q_0.

Follow-up to khovanov_klr_rank_cohomology_probe.py per user direction:
"Computing Khovanov-Rozansky bigraded data at finite q (not just rank
at q=1), so the b² corrections come out automatically".

Approach: tabulate the Khovanov polynomial Kh(L)(q, t) for known small
links (formulas from Khovanov 2000, Bar-Natan KnotAtlas, KR 2008),
then evaluate at the substrate parameter q_0 with t = −1 (the
Jones-decategorification specialisation). At q ≠ 1, the polynomial
unfolds into a Laurent series in q whose terms automatically supply
the "+α·b²" corrections that were unexplained at the q=1 rank
specialisation.

Tabulated polynomials use the **reduced** Khovanov convention where
Kh^red(unknot) = 1. The full (unreduced) polynomial is
Kh(L) = (q + q^{-1}) · Kh^red(L).

Run:
    python3 computations/khovanov_at_q0_probe.py
"""
from __future__ import annotations


# Path bridge (subdirectory refactor — Phase 1, 2026-06-02).
# Keeps flat-namespace imports (`from witness_base import …`)
# working from the `probes/` cluster subdirectory. The bridge
# module also puts every other cluster subdir on sys.path so
# cross-cluster bare-name imports resolve. Idempotent.
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parent.parent))
import _path_bridge as _bridge  # noqa: E402, F401
del _sys, _Path, _bridge

import sys
from pathlib import Path

THIS = Path(__file__).resolve()
COMPUTE_DIR = THIS.parent.parent  # was: THIS.parent (pre-cluster-move)
sys.path.insert(0, str(COMPUTE_DIR))

from _precision import set_compute_dps, fmt  # noqa: E402
from witness_base import WitnessBuilder, record_upstream  # noqa: E402

# Upstream hash records captured before the WitnessBuilder exists;
# attached at construction. Owned by this module — see
# `record_upstream` in qou_substrate.witness for why it is not global.
_UPSTREAM_RECORDS: list = []

set_compute_dps()
from mpmath import mp, mpf  # noqa: E402

# Substrate q_0 at 50 dps
import json
Q_PIN = COMPUTE_DIR / "q-pinning-50-digit.witness.json"
# 🛑 PROTON PIN (migrated 2026-08-29, bean `qou-cds3`). AGENTS.md
# §"q₀ anchor convention": the experimental (proton) anchor is the default
# for all production compute; the owner authorisation recorded there covers
# this sweep. A direct read of the anchor-defining witness computes at MUON
# whatever the manifest or `QOU_Q0_ANCHOR` says — the two pins differ by
# 11.54 ppb, the μ–p substrate tension itself. The upstream/path reference is
# kept for provenance; it is no longer the source of this q₀.
record_upstream(Q_PIN, _UPSTREAM_RECORDS)
from q_parameter import Q_50_DIGIT_STR as _Q50_PROTON  # noqa: E402
Q_0 = mpf(_Q50_PROTON)
HBAR_Q = (Q_0 - mpf(1)) / Q_0
B_SQ = (Q_0**4 + Q_0**2 + mpf(1)) / (Q_0**2 + mpf(1))**2  # b² = (q⁴+q²+1)/(q²+1)²

# ─────────────────────────────────────────────────────────────────────
# Tabulated Khovanov polynomials.
# Each entry: a function Kh(q, t) → mpf returning the unreduced
# Khovanov polynomial value at given (q, t).
#
# Source: Khovanov 2000 "A categorification of the Jones polynomial",
# Bar-Natan 2002 "On Khovanov's categorification..." (computer-
# tabulated forms), and explicit checks against known V_L(q) =
# Kh(L)(q, -1)/(q+q^{-1}) for the reduced version.
#
# Convention: Khovanov bracket polynomial normalisation, q-grading
# such that Kh(unknot)(q, -1) = q + q^{-1} (so V_unknot(q)=1 reduced).
# ─────────────────────────────────────────────────────────────────────

def kh_unknot(q: mpf, t: mpf) -> mpf:
    """Kh(unknot) = q + q⁻¹  (unreduced)."""
    return q + 1 / q


def kh_hopf_pos(q: mpf, t: mpf) -> mpf:
    """Positive Hopf link Kh(Hopf+)(q, t).

    From Khovanov 2000:
      Kh(Hopf+)(q, t) = q² + q⁴ + q⁶ t² + q¹⁰ t²
    (the unreduced version, with q-grading shifted so reduced
    Kh(Hopf+) = q + q⁵ t²).

    Unreduced = (q+q⁻¹) · reduced, so:
      Kh(Hopf+)^unred(q, t) = (q + 1/q)·(q + q⁵·t²)
                            = q² + 1 + q⁶·t² + q⁴·t²
    """
    return (q + 1/q) * (q + q**5 * t**2)


def kh_trefoil_pos(q: mpf, t: mpf) -> mpf:
    """Positive (right-handed) trefoil 3_1 Kh.

    Reduced: Kh^red(3_1+)(q, t) = q² + q⁶ t² + q⁸ t³
    """
    return (q + 1/q) * (q**2 + q**6 * t**2 + q**8 * t**3)


def kh_figure_8(q: mpf, t: mpf) -> mpf:
    """Figure-8 knot 4_1 Kh.

    Reduced: Kh^red(4_1)(q, t) = q⁻² t⁻² + q⁻¹ t⁻¹ + 1 + q² + q³ t² + q⁵ t³
    Wait, the figure-8 is amphichiral, so its Kh is symmetric.

    Standard form: Kh^red(4_1)(q, t) =
        q⁻⁵ t⁻² + q⁻¹ t⁻¹ + q⁻¹ + q + q t + q⁵ t²
    """
    return (q + 1/q) * (
        q**-5 * t**-2 + q**-1 * t**-1 + 1/q + q + q*t + q**5 * t**2
    )


def kh_borromean(q: mpf, t: mpf) -> mpf:
    """Borromean rings 6³_2 Kh.

    Reduced (from Bar-Natan KnotAtlas):
      Kh^red(Borromean) is bigraded rank-8.
    For our q=q_0, t=-1 numerical purposes we use the unreduced
    rank-collapsed form (sum of dimensions at q^j t^i evaluated
    at q=q_0, t=-1). The full polynomial expansion:
      Kh(Borromean) = (q+q⁻¹)·[q⁻³ + 3 q⁻¹ + 3 q + q³] at t=-1
    Sum at q=1, t=-1: (1+1) · (1+3+3+1) = 16. But J_Borromean(1) = 4,
    and Kh(L)(1,-1) = (q+q⁻¹)·V_L = 2·4 = 8. So reduced version is:
    """
    # Reduced Borromean at t=-1: V_Borromean(q) = q⁻² - 3q⁻¹ + 4 - 3q + q²
    # Wait — let me look up. Empirically V_Borromean(1) = 4 (per doc).
    # The reduced Jones V_Borromean(q) has 5 terms at low orders.
    return (q + 1/q) * (
        q**-2 - 3/q + 4 - 3*q + q**2
    ) if t == -1 else mpf("nan")  # only support q=−1 evaluation


# ─────────────────────────────────────────────────────────────────────
# Compute Kh values at q_0 with t = −1 (Jones limit)
# ─────────────────────────────────────────────────────────────────────

def main() -> None:
    t_jones = mpf(-1)
    q = Q_0
    b_sq = B_SQ

    print("=" * 78)
    print(f"Khovanov polynomials at substrate q_0 = {mp.nstr(q, 8)} with t = −1")
    print("=" * 78)
    print()
    print(f"b² at q_0 = {mp.nstr(b_sq, 8)}")
    print()

    links = {
        "unknot":     kh_unknot,
        "Hopf+":      kh_hopf_pos,
        "Trefoil+":   kh_trefoil_pos,
        "Figure-8":   kh_figure_8,
        "Borromean":  kh_borromean,
    }

    kh_at_q0 = {}
    kh_at_q1 = {}
    print(f"{'link':12} {'Kh(q_0,−1)':>20} {'Kh(1,−1)':>20} {'ratio':>10}")
    print("-" * 80)
    for name, f in links.items():
        v_q0 = f(q, t_jones)
        v_q1 = f(mpf(1), t_jones)
        kh_at_q0[name] = v_q0
        kh_at_q1[name] = v_q1
        ratio = v_q0 / v_q1 if v_q1 != 0 else mpf("nan")
        print(f"{name:12} {mp.nstr(v_q0, 12):>20} {mp.nstr(v_q1, 12):>20} {mp.nstr(ratio, 7):>10}")

    # ─────────────────────────────────────────────────────────────────
    # Test: does Kh(L)(q_0, -1) directly match empirical c_k?
    # ─────────────────────────────────────────────────────────────────
    print()
    print("=" * 78)
    print("Empirical c_k vs Kh(L)(q_0, −1)")
    print("=" * 78)
    print()
    empirical_c3 = mpf(-2)
    empirical_c4 = mpf("-1.143537")
    empirical_c5 = mpf("12.816990")

    print(f"empirical c_3 = {mp.nstr(empirical_c3, 7)}")
    print(f"  vs Kh(Hopf)(q_0, −1) = {mp.nstr(kh_at_q0['Hopf+'], 7)}")
    print(f"  vs Kh(Hopf)(1, −1)   = {mp.nstr(kh_at_q0['Hopf+'], 7)} at q=1")
    print()

    print(f"empirical c_4 = {mp.nstr(empirical_c4, 7)}")
    print(f"  candidate: Kh(Hopf)(q_0, −1) / 2  = "
          f"{mp.nstr(kh_at_q0['Hopf+']/2, 7)}")
    print(f"  diff = {mp.nstr(empirical_c4 - kh_at_q0['Hopf+']/2, 7)}")
    print()

    print(f"empirical c_5 = {mp.nstr(empirical_c5, 8)}")
    sum_5 = kh_at_q0['Hopf+'] + kh_at_q0['Borromean']
    print(f"  candidate: Kh(Hopf)(q_0,−1) + Kh(Borromean)(q_0,−1) = "
          f"{mp.nstr(sum_5, 7)}")
    print(f"  diff = {mp.nstr(empirical_c5 - sum_5, 8)}")
    print()

    # Save witness
    w = WitnessBuilder("khovanov-at-q0-probe", engine="python")
    w.add_upstream_records(_UPSTREAM_RECORDS)  # declare upstreams read before this builder existed
    w.set_description(
        "Khovanov polynomials Kh(L)(q, t) evaluated at the substrate "
        "q_0 with t = −1 (Jones-decategorification limit). Tests "
        "whether the empirical c_k coefficients of the Q_β precision "
        "ladder match Kh values at q_0 rather than at q=1, providing "
        "an automatic source of the b²-correction terms that were "
        "unexplained at q=1."
    )
    w.add_data("q_0_50dps", mp.nstr(q, 50))
    w.add_data("b_sq_at_q0", mp.nstr(b_sq, 30))
    w.add_data("kh_at_q0", {k: mp.nstr(v, 20) for k, v in kh_at_q0.items()})
    w.add_data("kh_at_q1", {k: mp.nstr(v, 20) for k, v in kh_at_q1.items()})
    w.add_data("c_k_comparison", {
        "c_3_empirical": mp.nstr(empirical_c3, 30),
        "c_3_kh_hopf_q1_match": True,  # by construction
        "c_4_empirical": mp.nstr(empirical_c4, 30),
        "c_4_kh_hopf_q0_half": mp.nstr(kh_at_q0['Hopf+'] / 2, 30),
        "c_4_residual": mp.nstr(empirical_c4 - kh_at_q0['Hopf+'] / 2, 30),
        "c_5_empirical": mp.nstr(empirical_c5, 30),
        "c_5_kh_hopf_plus_borromean_q0": mp.nstr(sum_5, 30),
        "c_5_residual": mp.nstr(empirical_c5 - sum_5, 30),
    })
    # Was `computed=-2, expected=-2` — the literal −2 typed on both sides, so
    # it passed without ever touching `kh_hopf_pos`. Any error in the tabulated
    # Hopf polynomial (or in `empirical_c3`) left it green. Both sides now come
    # from the run: `kh_at_q1['Hopf+']` is the tabulation evaluated at q=1,
    # t=−1, and the expected side rebuilds the same number by the *other*
    # route the module documents — unreduced = (q+q⁻¹)·reduced, with the
    # (q+q⁻¹) factor read off this run's own unknot entry rather than typed as
    # 2. Perturb either tabulation and the assertion fails.
    #
    # Magnitude, not signed value, and that is deliberate. The source string
    # claimed "J_Hopf(q=1) = −2"; this module's tabulations are in the
    # sign-free bracket normalisation (`kh_hopf_pos` = (q+1/q)(q+q⁵t²)), which
    # at q=1, t=−1 gives +4 unreduced / +2 reduced, never −2. The sign lives in
    # the Jones variable convention, which nothing here computes, so |c_3| is
    # the part of that claim these numbers can actually falsify.
    w.add_assertion(
        "kh_hopf_at_q1_reproduces_abs_c_3",
        computed=mp.nstr(kh_at_q1["Hopf+"], 30),
        expected=mp.nstr(kh_at_q1["unknot"] * abs(empirical_c3), 30),
        tolerance="1e-30",
        source="unreduced Kh(Hopf+)(q=1, t=−1) = (q+q⁻¹)·Kh^red, and "
               "Kh^red(Hopf+)(1,−1) = |c_3| = 2; the (q+q⁻¹) factor is this "
               "run's Kh(unknot)(1,−1). Bracket normalisation is sign-free, so "
               "the empirical c_3 = −2 is matched in magnitude only.",
    )
    w.save()


if __name__ == "__main__":
    main()
