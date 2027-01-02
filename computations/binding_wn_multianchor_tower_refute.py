#!/usr/bin/env python3
"""
binding_wn_multianchor_tower_refute.py — the na-Stokes jet tower summed to n=A
OVERSHOOTS catastrophically for A≥5 (scope-a refutation of the full-tower form).

Owner steer (2026-07-11): record the pivot, test the parameter-free q-Casimir,
get more anchors (⁶Li, ⁷Li, ⁹Be, ¹²C).

Setup (no per-isotope fit; single global scale s fit to ⁴He):
  B_strong(K) = s · m_e · Σ_{n=2}^{A} a_D^(n) · w_n,
  a_D^(n) = (1/n) Σ_{λ⊢n} dim_q(λ)  (na-Stokes SW period, SUPER-EXPONENTIAL),
  B_strong = B_AME + Coulomb  (E_C = (3/5)Z(Z−1)e²/(4πε₀R), R = 1.2·A^{1/3} fm).
Parameter-free body-order weights tested: n², [n]_q². (The q-Casimir content-mean
Σ_λ c_λ dim_q / Σ dim_q is identically 0 by content antisymmetry — degenerate, excluded.)

RESULT — REFUTED (scope-a): every amplifying/quadratic weight overshoots
  ⁶Li ~ +920 %, ⁷Li ~ +3000 %, ⁹Be ~ +3e4 %, ¹²C ~ +2e6 %.
Structural reason (precision-independent): a_D^(n) grows super-exponentially
(involution-number growth) while nuclear B/A → const (extensive). A bounded or
amplifying body-order weight summed to A therefore CANNOT be linear in A. The
light-nucleus amplification (w_n ~ n²) and heavy-nucleus saturation are
INCOMPATIBLE for a single body-order weight × the super-exp period summed to A.

⇒ REDIRECT: the binding is NOT the full na-Stokes jet tower summed to the nucleon
count. It must be a FEW-BODY TRUNCATION (fixed small n_max, ~2–3 body clusters ×
an A-multiplicity) — matching real nuclear 2-/3-body force dominance — or a weight
that decays faster than 1/a_D^(n) (i.e. cancels the period, not "informed by" it).
The na-Stokes period remains the correct LIGHT-nucleus (A≤4) kernel (2026-07-03).

EXPLORATORY — no production wiring, no fitted constant beyond one global scale,
no tier change.
Audit: docs/audits/2026-07-11-eigenfunction-weight-kernel-link-and-wn-derive-or-refute.md §Part 5
"""
from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402
import sys
from decimal import Decimal
from pathlib import Path
import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE / "substrate"))
import _path_bridge  # noqa: F401, E402 — flat-namespace bridge
from _precision import set_compute_dps
set_compute_dps()  # canonical COMPUTE_DPS (=70) — matches WitnessBuilder precisionMetadata
# Precision must be raised BEFORE the module-scope constants below: at
# import time mp.dps is still mpmath's default 15 (~binary64), and a
# literal rounded there cannot be recovered by raising dps afterwards.
# Idempotent. Gate: mpf_import_time_dps_audit.py (bean qou-j6gb).
set_compute_dps()

try:
    from q_parameter import Q_MP as Q0
    q = mp.mpf(str(Q0))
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

from experimental_constants import M_E_MEV as _M_E_MEV  # noqa: E402 — CAL-1 registry (single source)
from codata_constants import (
    AME_B_DEUTERON_MEV_VALIDATION,
    AME_B_HE4_MEV_VALIDATION,
)
from codata_constants import AME_B_HE3_MEV_VALIDATION, AME_B_TRITIUM_MEV_VALIDATION  # noqa: E402  (AME registry)
M_E = mp.mpf(str(_M_E_MEV))  # CODATA-2022 m_e (full precision; prior literal was 8 sig figs)
# AME2020 total binding (MeV), Z, A
ISO = {"D": (AME_B_DEUTERON_MEV_VALIDATION, 1, 2), "T": (AME_B_TRITIUM_MEV_VALIDATION, 1, 3), "3He": (AME_B_HE3_MEV_VALIDATION, 2, 3),
       "4He": (AME_B_HE4_MEV_VALIDATION, 2, 4), "6Li": (_NI.AME2020_B_Li6_MEV, 3, 6), "7Li": (_NI.AME2020_B_Li7_MEV, 3, 7),
       "9Be": (_NI.AME2020_B_Be9_MEV, 4, 9), "12C": (_NI.AME2020_B_C12_MEV, 6, 12)}


def qint(k):
    return (q ** k - q ** (-k)) / (q - q ** (-1))


def qfac(n):
    p = mp.mpf(1)
    for k in range(1, n + 1):
        p *= qint(k)
    return p


def parts(n, m=None):
    m = n if m is None else m
    if n == 0:
        yield ()
        return
    for k in range(min(n, m), 0, -1):
        for r in parts(n - k, k):
            yield (k,) + r


def hooks(lam):
    conj = [sum(1 for r in lam if r > j) for j in range(lam[0])]
    return [(lam[i] - j - 1) + (conj[j] - i - 1) + 1
            for i in range(len(lam)) for j in range(lam[i])]


def dimq(lam):
    d = qfac(sum(lam))
    for h in hooks(lam):
        d /= qint(h)
    return d


def a_D(n):
    return mp.fsum(dimq(l) for l in parts(n)) / n


def b_strong(B, Z, A):
    R = mp.mpf("1.2") * mp.mpf(A) ** (mp.mpf(1) / 3)
    Ec = mp.mpf("0.6") * Z * (Z - 1) * mp.mpf("1.44") / R
    return mp.mpf(str(B)) + Ec


def w_n2(n):
    return mp.mpf(n * n)


def w_nq2(n):
    return qint(n) ** 2


# Note: the "mean q-Casimir content" Σ_λ c_λ dim_q / Σ dim_q is IDENTICALLY 0 by
# content antisymmetry (conjugation λ↔λ' sends c_λ↦−c_λ but fixes dim_q(λ')=dim_q(λ)),
# so it is a degenerate (not amplifying) weight and is excluded from the candidate set.
# The overshoot is demonstrated by the two genuine amplifying quadratics n² and [n]_q².


def main() -> int:
    print("=== na-Stokes full jet tower summed to n=A: multi-anchor REFUTE (scope-a) ===\n")
    worst = {}
    heavy_err = {}          # (weight, isotope) → signed relative error, A ≥ 5 only
    for wname, wf in [("n^2", w_n2), ("[n]_q^2", w_nq2)]:
        def raw(A):
            return M_E * mp.fsum(a_D(n) * wf(n) for n in range(2, A + 1))
        s = b_strong(*ISO["4He"]) / raw(4)
        print(f"weight w_n = {wname}  (single scale s={Decimal(mp.nstr(s, 20)):.4g} fit to 4He):")
        print(f"  {'iso':<5}{'A':>3}{'B_strong':>10}{'B_pred':>15}{'err%':>13}")
        mx = mp.mpf(0)
        for K, (B, Z, A) in ISO.items():
            bs = b_strong(B, Z, A)
            bp = s * raw(A)
            err = (bp - bs) / bs
            mx = max(mx, abs(err))
            if A >= 5:
                heavy_err[(wname, K)] = err
            print(f"  {K:<5}{A:>3}{Decimal(mp.nstr(bs, 20)):>10.2f}{Decimal(mp.nstr(bp, 20)):>15.2f}{Decimal(mp.nstr(err * 100, 20)):>12.1f}%")
        worst[wname] = mx * 100
        print()

    print("VERDICT: REFUTED (scope-a). Full-tower sum-to-A overshoots for A≥5 "
          f"(worst |err|: {', '.join(f'{k}={Decimal(mp.nstr(v, 20)):.0f}%' for k, v in worst.items())}).")
    print("  Structural: a_D^(n) super-exp vs B/A→const ⇒ bounded/amplifying body-order")
    print("  weight cannot be summed to A. ⇒ few-body truncation, not the full jet tower.")

    try:
        from witness_base import WitnessBuilder
        wb = WitnessBuilder("binding-wn-multianchor-tower-refute", engine="mpmath")
        wb.set_description(
            "EXPLORATORY: refutes (scope-a) the full-tower jet-filtration binding "
            "B=Σ_{n=2}^A m_e a_D^(n) w_n summed to the nucleon count A. Multi-anchor "
            "(D..12C, Coulomb-corrected B_strong), single global scale. Every "
            "amplifying/quadratic w_n (n², [n]_q²) overshoots for A≥5 "
            "(⁶Li~+920%..¹²C~+2e6%). Structural: a_D super-exp vs B/A→const. Redirects "
            "to few-body truncation. No fit beyond one scale.")
        wb.add_data("worst_abs_err_pct", {k: mp.nstr(v, 30) for k, v in worst.items()})
        # Was `computed="1", expected="1"` (bean `qou-26f2`). The refutation is a
        # whole table of signed errors, none of which the constant read: it would
        # have said REFUTED just as loudly had every A≥5 prediction come in under
        # B_strong, which is the outcome that would have SAVED the full tower.
        # Count the (weight, isotope) pairs that clear the source's own ⁶Li floor
        # instead — 900 % is the number already in the source string, not one
        # chosen to make this pass, and the check fails if any single pair
        # undershoots or merely overshoots mildly.
        FLOOR = mp.mpf(9)                    # +900 %, the ⁶Li figure the source quotes
        cleared = [k for k, e in heavy_err.items() if e > FLOOR]
        margins = ", ".join(f"{w}/{K} {Decimal(mp.nstr(e * 100, 20)):+.0f}%"
                            for (w, K), e in heavy_err.items())
        wb.add_assertion(
            name="full_tower_overshoots_A_ge_5",
            computed=str(len(cleared)), expected=str(len(heavy_err)), tolerance=0,
            unit="(weight, isotope) pairs with A≥5 overshooting by >900%",
            source=("na-Stokes super-exp period summed to n=A overshoots B_strong by "
                    ">900% at ⁶Li for every bounded/amplifying body-order weight; "
                    f"measured: {margins}. Structural (super-exp vs extensive). "
                    "Few-body truncation required."))
        out = wb.save(extra={
            "q0Anchor": "proton",
            "q0AnchorReason": "evaluates full na-Stokes jet tower periods a_D^(n) at proton-anchored Q_MP from q_parameter",
        })
        print(f"\nWitness: {out}")
    except Exception as e:
        print(f"\n(witness emit skipped: {e})")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
