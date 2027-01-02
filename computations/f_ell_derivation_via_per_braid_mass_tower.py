#!/usr/bin/env python3
"""
T6 — F_ℓ derivation via per-braid mass tower at q_0.

Test whether the canonical per-braid mass tower
(conj:per-braid-mass-tower; post-2026-05-17 −Li_2^q form)
applied DIRECTLY to electron + muon braids gives CODATA m_μ/m_e
WITHOUT the SUPERSEDED `ρ_q = 1/ℏ_q²` dimensional factor.

If YES: F_ℓ IS the per-braid mass tower (no separate ξ_ℓ needed);
the SUPERSEDED ρ_q is an artifact of the Skein-formula
specialisation, and ident:lepton-mass-tower-canonical is settled
constructively.

If NO: per-braid mass tower alone is insufficient for lepton
masses; F_ℓ needs additional structure beyond the canonical
operator-level formula (multi-day analytical work continues).

Canonical formula (mass-endomorphism-tower.md §Proposition,
corrected 2026-05-17 to use −Li_2^q over Φ_q):

  m(W) = |∏ V̂_i^full| − Σ Li_2^q(−|V̂_i|) − z² Σ Li_2^q(−|V̂_i V̂_j|)

  where:
  - V̂_i^full are per-generator Wedderburn-traced volumes
  - z = 1/(q^{1/2} + q^{-1/2}) is Markov parameter
  - Li_2^q(z) = Σ z^n / (n · [n]_q) is symmetric q-dilog
  - [n]_q = (q^n − q^{-n}) / (q − q^{-1})

Inputs from mass-endomorphism-tower.md §Application:
  electron (trefoil σ_1³ in H_2, 1 generator): V̂_e ≈ 0.594
  proton ([u,u,d] in H_3, 2 generators):        V̂_0 ≈ 0.989, V̂_1 ≈ 0.971

For muon, the paper does NOT give V̂_i values directly. We try both:
  (A) muon = 4_1 figure-eight (canonical paper) — V̂_i need to be
      derived; use the Markov-trace closed form as proxy
  (B) muon = T(2,5) cinquefoil (1 generator) — V̂_μ_T25 = ?

Probe outcome predicts whether T6 is closeable in finite time.

Audit-only; no production wiring.
"""

from __future__ import annotations

from decimal import Decimal as _Dec
import mpmath as _mp_fmt
def _df(x):
    return _Dec(_mp_fmt.nstr(_mp_fmt.mpf(x), 18))

import time as _time  # noqa: E402 — wall-clock anchor for witness durationMs
_T0 = _time.monotonic()

import json
import sys
from datetime import datetime, timezone
from pathlib import Path

import mpmath as mp
from _li_2_q_util import li_2_q as _li_2_q_cert  # noqa: E402 — certified Li_2^q (sums to working precision)

sys.path.insert(0, str(Path(__file__).resolve().parent))
import _path_bridge  # noqa: F401, E402
from _precision import fmt, set_compute_dps  # noqa: E402
from codata_2022_source import M_MU_OVER_M_E  # noqa: E402
from q_parameter import q_at  # noqa: E402

set_compute_dps(85)


def main() -> int:
    set_compute_dps(85)

    # Substrate at q_0 (canonical 50-dps pinning, same as q_pinning_50_digit)
    # Vol(4_1) EXACT = 2*Cl_2(pi/3); the literal printed 53 digits, correct to 19 (qou-ckbv)
    Vol_4_1 = 2 * mp.clsin(2, mp.pi / 3)
    cal2_target = M_MU_OVER_M_E
    cal_tau_e   = mp.mpf("3477.23")
    # q0 is the proton pin (owner ruling 2026-11-28), read through q_parameter so
    # QOU_Q0_ANCHOR=muon still selects the muon pin. It was solved inline from
    # m_mu/m_e = Vol(4_1)/hbar_q^2, the CAL-2 muon layer (bean qou-1c4y).
    q0 = q_at(mp.mp.dps)
    hbar_q = 1 - 1 / q0
    hbar_q_sq = hbar_q ** 2

    h = q0 - 1 / q0
    # convention D (owner ruling 2026-08-15, reaffirmed 2026-08-23):
    #   z_D = q^3/(q^2+1).  Was z_C = 1/(sqrt q + 1/sqrt q), excised.
    z = q0 ** 3 / (q0 ** 2 + 1)

    print("=== Substrate at q_0 ===")
    print(f"  q_0 = {_df(q0):.15f}")
    print(f"  h   = {_df(h):.10f}")
    print(f"  z   = {_df(z):.10f}")
    print()

    def q_int(n):
        """[n]_q = (q^n − q^{-n}) / (q − q^{-1})"""
        if n == 0:
            return mp.mpf(0)
        return (q0**n - q0**(-n)) / h

    def li2q(z_arg, max_terms=200):
        """Symmetric q-dilog Li_2^q(z) = Σ z^n / (n · [n]_q).
        Convergent for |z| < |q|. At q_0 ≈ 1.110 with |V̂| near 1
        we need many terms; 200 suffices to 50-dps for |z| < 0.99.
        """
        # Was a local loop stopping at |t| < 1e-55 (200 terms); now the
        # certified series (h = q0 - 1/q0 above).
        return _li_2_q_cert(z_arg, q0)

    print("=== Canonical per-braid mass tower formula ===")
    print("  m(W) = |∏V̂_i| − Σ Li_2^q(−|V̂_i|) − z² Σ Li_2^q(−|V̂_i V̂_j|)")
    print()

    # Electron: trefoil σ_1³, 1 generator, V̂_e from mass-endomorphism-tower.md
    V_e = mp.mpf("0.594")    # per mass-endomorphism-tower.md line 351
    m_electron = mp.fabs(V_e) - li2q(-mp.fabs(V_e))
    print(f"=== Electron (trefoil, 1 generator) ===")
    print(f"  V̂_e = {_df(V_e):.6f}  (from mass-endomorphism-tower.md)")
    print(f"  m_e_dimensionless = |V̂_e| − Li_2^q(−|V̂_e|) = {_df(m_electron):.6f}")
    print(f"    breakdown: descended |V̂_e| = {_df(V_e):.6f}")
    print(f"              tower − Li_2^q(−{_df(V_e):.4f}) = {_df(-li2q(-V_e)):.6f}")
    print()

    # Muon scenario A: muon = 4_1 figure-eight (canonical paper, 2 generators)
    V_0_4_1 = mp.mpf("0.989")    # per mass-endomorphism-tower.md line 362
    V_1_4_1 = mp.mpf("0.971")    # per mass-endomorphism-tower.md line 363
    V_01_4_1 = V_0_4_1 * V_1_4_1
    m_muon_A = (mp.fabs(V_01_4_1)
                - li2q(-mp.fabs(V_0_4_1))
                - li2q(-mp.fabs(V_1_4_1))
                - z**2 * li2q(-mp.fabs(V_01_4_1)))
    print(f"=== Muon scenario A: 4_1 figure-eight (canonical paper) ===")
    print(f"  V̂_0 = {_df(V_0_4_1):.6f}, V̂_1 = {_df(V_1_4_1):.6f}, V̂_0·V̂_1 = {_df(V_01_4_1):.6f}")
    print(f"  m_μ_dimensionless = |V̂_0V̂_1| − Li_2^q(−|V̂_0|) − Li_2^q(−|V̂_1|) − z²Li_2^q(−|V̂_0V̂_1|)")
    print(f"    breakdown:")
    print(f"      descended |V̂_0V̂_1| = {_df(V_01_4_1):.6f}")
    print(f"      − Li_2^q(−|V̂_0|)  = {_df(-li2q(-V_0_4_1)):.6f}")
    print(f"      − Li_2^q(−|V̂_1|)  = {_df(-li2q(-V_1_4_1)):.6f}")
    print(f"      − z²Li_2^q(−|V̂_0V̂_1|) = {_df(-z**2 * li2q(-V_01_4_1)):.6f}")
    print(f"  m_μ_dimensionless = {_df(m_muon_A):.6f}")
    ratio_A = m_muon_A / m_electron
    print(f"  RATIO m_μ/m_e = {_df(ratio_A):.6f}  (CODATA: {_df(cal2_target):.4f})")
    print(f"  Relative error = {_df((ratio_A - cal2_target) / cal2_target * 100):+.4f}%")
    print()

    # Mass-formula breakdown for proton (cross-check vs paper "Application" section)
    # m_p/m_e ≈ 1870 (CODATA 1836.15; 1.8% error) per mass-endomorphism-tower.md line 384
    V_0_p = mp.mpf("0.989")
    V_1_p = mp.mpf("0.971")
    V_01_p = V_0_p * V_1_p
    m_proton = (mp.fabs(V_01_p)
                - li2q(-mp.fabs(V_0_p))
                - li2q(-mp.fabs(V_1_p))
                - z**2 * li2q(-mp.fabs(V_01_p)))
    ratio_p_e = m_proton / m_electron
    print(f"=== Cross-check: proton (also 4_1-like? V̂_0=0.989, V̂_1=0.971) ===")
    print(f"  m_p_dim = {_df(m_proton):.6f}")
    print(f"  m_p/m_e = {_df(ratio_p_e):.6f}  (CODATA: 1836.15)")
    print(f"  Paper reports m_p/m_e ≈ 1870 from same per-braid mass tower (1.8% error)")
    print()

    # Note: muon and proton have IDENTICAL V̂_i in this naive interpretation.
    # The framework distinguishes them via different braid words / typed crossings,
    # which produce different V̂_i. The values above (from mass-endomorphism-tower.md)
    # are PROTON-specific; using them for muon is a CRUDE TEST.
    print("=== ⚠️ Caveat ===")
    print(f"  The V̂_0=0.989, V̂_1=0.971 values from mass-endomorphism-tower.md are")
    print(f"  PROTON-specific (line 362-363). Using them for muon-as-4_1 is a")
    print(f"  CRUDE proxy — the actual muon V̂_i depend on its specific braid word.")
    print(f"  The framework does NOT publish V̂_i for muon explicitly because the")
    print(f"  Skein formula bypasses the per-braid mass tower for leptons.")
    print()

    # Verdict
    verdict_text = ""
    if mp.fabs(ratio_A - cal2_target) / cal2_target < mp.mpf("0.05"):
        verdict_text = "CLOSE — within 5% of CODATA; F_ℓ may be the per-braid mass tower"
    elif mp.fabs(ratio_A - cal2_target) / cal2_target < mp.mpf("0.50"):
        verdict_text = "PARTIAL — 5-50% from CODATA; per-braid mass tower has right order of magnitude but wrong details"
    else:
        verdict_text = ("FAR — >50% from CODATA; per-braid mass tower with PROTON V̂_i values "
                        "DOES NOT give muon mass. Either V̂_i are muon-specific (unpublished) "
                        "or the per-braid mass tower needs different inputs for leptons.")

    print(f"=== Verdict ===")
    print(f"  Computed m_μ/m_e = {_df(ratio_A):.4f}")
    print(f"  CODATA  m_μ/m_e = {_df(cal2_target):.4f}")
    print(f"  Verdict: {verdict_text}")
    print()

    # Witness
    witness = {
        "description": "T6 — F_ℓ derivation via per-braid mass tower (canonical, post-2026-05-17 Li_2^q form)",
        "computation": "f_ell_derivation_via_per_braid_mass_tower",
        "audit_only": True,
        "precision_dps": 60,
        "context": {
            "source": "docs/audits/2026-05-24-superseded-rho-q-purge.md T6",
            "canonical_formula": "mass-endomorphism-tower.md §Proposition (post-2026-05-17 Li_2^q corrected)",
            "purpose": "Test whether per-braid mass tower alone (no SUPERSEDED ρ_q) gives correct lepton mass ratios",
        },
        "constants": {
            "q_0": str(q0),
            "h": str(h),
            "z_markov": str(z),
            "hbar_q_sq": str(hbar_q_sq),
            "cal2_target_codata": str(cal2_target),
        },
        "electron": {
            "braid": "σ_1³ trefoil (1 generator)",
            "V_e": str(V_e),
            "m_electron_dimensionless": str(m_electron),
            "li2q_neg_Ve": str(li2q(-V_e)),
        },
        "muon_scenario_A_figure_eight": {
            "braid": "4_1 figure-eight (canonical paper; using proton V̂_i as crude proxy)",
            "V_0": str(V_0_4_1),
            "V_1": str(V_1_4_1),
            "V_01_product": str(V_01_4_1),
            "m_muon_dimensionless": str(m_muon_A),
            "ratio_m_mu_over_m_e": str(ratio_A),
            "codata_ratio": str(cal2_target),
            "relative_error_percent": fmt((ratio_A - cal2_target) / cal2_target * 100),
            "caveat": (
                "V̂_0=0.989, V̂_1=0.971 are PROTON-specific values from "
                "mass-endomorphism-tower.md line 362-363. Using them for muon is "
                "a CRUDE TEST; the framework does not publish muon-specific V̂_i."
            ),
        },
        "cross_check_proton": {
            "ratio_m_p_over_m_e_computed": str(ratio_p_e),
            "codata_m_p_over_m_e": "1836.15",
            "paper_reports": "1870 (1.8% error) per mass-endomorphism-tower.md line 384",
        },
        "verdict": verdict_text,
        "timestamp": datetime.now(timezone.utc).isoformat(timespec="seconds"),
    }

    here = Path(__file__).resolve().parent
    import sys as _sys  # noqa: E402
    _sys.path.insert(0, str(here / "substrate"))
    from witness_base import WitnessBuilder  # noqa: E402 — P30 rollup (bean cmiy)
    from qou_substrate.witness import _check_raw_float64, atomic_write_json  # noqa: E402
    _wb = WitnessBuilder.wrap_legacy(
        "f-ell-derivation-via-per-braid-mass-tower", witness,
        script_path=__file__, engine="mpmath", start_time=_T0,
        output_dir=str(here),
    )
    _out_path = _wb._output_dir / f"{_wb.name}.witness.json"
    _payload = _wb.build()
    _payload.pop("allPassed", None)
    _payload.pop("assertions", None)
    _check_raw_float64(_payload, _out_path.name)
    out = atomic_write_json(_out_path, _payload)
    print(f"Witness: {out}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
