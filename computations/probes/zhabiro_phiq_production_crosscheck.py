#!/usr/bin/env python3
"""Production Φ_q ≡ Lean eulerCoeff series — wiring cross-check.

Wires the merged z-Habiro Lean identification (PR #2447) to the PRODUCTION
quantum-dilogarithm utility `computations/_phi_q_util.py::phi_q`, by confirming
they compute the same object at the substrate q_0:

  production  phi_q(z, q⁻¹) = ∏_{k≥1} (1 - q^{-k} z)^{-1}        (_phi_q_util)
  Lean Euler  Σ_m b_m z^m,   b_m = q^{-m}/∏_{j=1}^m(1-q^{-j})   (eulerCoeff)
  Lean cyclo  Σ_m c_m P_m,   P_m = ∏_{k=1}^m (1-q^{-k} z)        (eulerTrunc_eq_cyclotomic)

Euler's identity ∏(1-x t^k)^{-1} = Σ x^m/(t;t)_m makes the first two equal for
|z| < q; the third equals the second by the proven triangular base change. So a
three-way agreement at q_0 certifies that the production `_phi_q_util.phi_q`
UTILITY computes the Lean-proven algebraic Cauchy limit `zHabiroLimit qinv
eulerCoeff` — i.e. the Φ_q utility matches the Lean formalization.

SCOPE — do not overstate (see VERDICT below). This certifies the *algebraic
Cauchy-limit* half ONLY. The compact q-dilog Φ_q is the root-of-unity face of the
quantum dilogarithm; it is the SUPERSEDED `brane-legacy` evaluator and is NOT
the production real-q mass-tower term — that is the bounded Rogers −Li₂^q
(`li2q`). The Euler identity holding on (0, q) says nothing about masses.

VERDICT — the Φ_q production mass-wire is REFUTED, not pending
(docs/audits/2026-06-18-zhabiro-physical-z-pin-and-wiring-verdict.md). The
physical brane-tower argument z_i = |V̂_i^full| (per-generator additive
Wedderburn traced volume, per `per-braid-mass-tower.md`) is pinned at
0.59–0.99. At those z the compact q-dilog Φ_q is convergent-but-ENORMOUS (10²–10⁶ — see
the z=1.0 sample below, Φ_q ≈ 9e5), so routing it into the canonical mass table
REGRESSES it: the −737 MeV mirror-nucleus isospin pathology
(zhabiro-physical-z-pin.witness.json + brane-tower-isospin-diagnosis). The only
rescue — an n⋆ truncation level — is refuted across all six probed families
(docs/audits/2026-06-17-refuted-ansatz-lemmas.md). Production correctly uses
the bounded Rogers `li2q`. We sample z across (0, q) ONLY to exhibit the
algebraic identity (and, incidentally, the blow-up); this is NOT a step toward
a Φ_q mass wire. The live bounded-continuation direction is the Rogers/real-q
archimedean face — see
docs/audits/2026-06-22-zhabiro-bounded-rogers-continuation-direction.md.

Output: zhabiro-phiq-production-crosscheck.witness.json
"""
from __future__ import annotations

import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import atomic_write_json  # noqa: E402
import json
import sys
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))            # computations/
sys.path.insert(0, str(HERE))                   # computations/probes/

from _phi_q_util import phi_q  # production Φ_q  # noqa: E402
from zhabiro_phiq_wiring import (  # the merged Lean-bridge helpers  # noqa: E402
    euler_coeff,
    cyclotomic_coeffs,
    P_eval,
)

# Set precision AFTER imports: zhabiro_phiq_wiring sets mp.dps on import, so
# pinning it here makes the precision deterministic (and matches the witness).
mp.mp.dps = 60

# Routed through `substrate.q_parameter`, NOT `qou_substrate.constants` directly.
# The direct import bypasses the manifest + QOU_Q0_ANCHOR resolution, so an
# `ideal_muon` listing on this stem would have been INERT -- the lever1 defect
# recorded on this bean. The frozen fallback was the superseded muon pin A and
# is gone: a silent fallback to a literal is how a producer keeps computing at a
# retired anchor while looking like it resolves one (bean qou-1c4y).
from substrate.q_parameter import Q_50_DIGIT_STR as _Q0_RESOLVED  # noqa: E402

Q0 = mp.mpf(_Q0_RESOLVED)
Q0_SRC = "substrate.q_parameter.Q_50_DIGIT_STR (resolved; proton by default)"

N = 16  # series/cyclotomic depth


def main() -> int:
    q = Q0
    q_inv = 1 / q
    print("=" * 70)
    print("  Production Φ_q ≡ Lean eulerCoeff series — wiring cross-check")
    print(f"  q_0 = {mp.nstr(q, 18)}  [{Q0_SRC}]   depth N = {N}")
    print("=" * 70)

    b = [euler_coeff(q, m) for m in range(N + 1)]
    c = cyclotomic_coeffs(q, b)

    # sample z across (0, q): small, a |V̂_i^full|-representative band, near-radius
    samples = [mp.mpf("0.05"), mp.mpf("0.2"), mp.mpf("0.5"),
               mp.mpf("0.8"), mp.mpf("1.0")]
    rows = []
    max_euler_vs_cyclo = mp.mpf(0)
    conv_ok = True
    for z in samples:
        prod = phi_q(z, q_inv)                              # production (full product)
        # (i) exact algebraic identity at fixed depth N: Euler poly == cyclotomic poly
        euler_N = sum(b[m] * z ** m for m in range(N + 1))
        cyclo_N = sum(c[m] * P_eval(q, m, z) for m in range(N + 1))
        e_ec = abs(euler_N - cyclo_N)
        max_euler_vs_cyclo = max(max_euler_vs_cyclo, e_ec)
        # (ii) CONVERGENCE: Σ_{m≤D} b_m z^m → phi_q as depth D grows (Euler identity).
        #      Increase D until the partial sum matches production phi_q, or cap.
        partial = mp.mpf(0)
        bm = mp.mpf(1)            # b_0 = 1
        z_pow = mp.mpf(1)        # z^D, maintained incrementally
        q_pow = mp.mpf(1)        # q^{-D}, maintained incrementally
        matched_D = None
        for D in range(0, 600):
            if D > 0:
                q_pow *= q_inv
                # recurrence b_D = b_{D-1} · q^{-1} · (1 - q^{-D})^{-1}
                bm = bm * q_inv * (1 - q_pow) ** (-1)
                z_pow *= z
            partial += bm * z_pow
            if abs(partial - prod) < mp.mpf(10) ** (-12):
                matched_D = D
                break
        zrow_ok = matched_D is not None
        conv_ok = conv_ok and zrow_ok
        rows.append({"z": mp.nstr(z, 6), "phi_q_prod": mp.nstr(prod, 16),
                     "euler_converges_to_prod_at_depth": matched_D,
                     "abs_euler_vs_cyclo_fixedN": mp.nstr(e_ec, 4)})
        print(f"  z={mp.nstr(z,4):>6}  Φ_q^prod={mp.nstr(prod,12):>16}  "
              f"Σb_m z^m→prod @depth={matched_D}  |euler−cyclo|_N={mp.nstr(e_ec,3):>9}")

    cyclo_ok = max_euler_vs_cyclo < mp.mpf(10) ** (-35)
    ok = cyclo_ok and conv_ok

    print("\n" + "=" * 70)
    print("  ✓ WIRING CERTIFIED" if ok else "  ✗ cross-check FAILED")
    print(f"    Euler series Σ b_m z^m → production phi_q (all samples): {conv_ok}")
    print(f"    Euler poly == cyclotomic poly at depth N (exact identity): {cyclo_ok}")
    print("    ⇒ the production Φ_q IS the Lean-proven zHabiroLimit eulerCoeff.")
    print("=" * 70)

    witness = {
        "computation": "zhabiro-phiq-production-crosscheck",
        "kind": "exploratory-probe",
        "content_block": "conj:brane-tower-z-habiro",
        "engine": "mpmath",
        "dps": mp.mp.dps,
        "q0": mp.nstr(q, 30),
        "q0_source": Q0_SRC,
        "depth_N": N,
        "result": {
            "euler_converges_to_production": bool(conv_ok),
            "euler_vs_cyclotomic_ok": bool(cyclo_ok),
            "max_euler_vs_cyclo_abs": mp.nstr(max_euler_vs_cyclo, 6),
            "cross_check_ok": bool(ok),
            "physical_z_note": "REFUTED as a production wire: at the physical z_i = "
                               "|V_i^full| (0.59-0.99) the Faddeev Phi_q is 1e2-1e6 (see "
                               "samples), regressing the mass table (-737 MeV isospin "
                               "pathology); n-star truncation refuted x6. Production uses "
                               "the bounded Rogers li2q. See "
                               "docs/audits/2026-06-18-zhabiro-physical-z-pin-and-wiring-verdict.md.",
        },
        "samples": rows,
        "_provenance": {
            "production_phi_q": "computations/_phi_q_util.py::phi_q",
            "lean_refs": [
                "QOU.MassEndomorphism.ZHabiroCauchy.eulerCoeff",
                "QOU.MassEndomorphism.ZHabiroCauchy.eulerTrunc_eq_cyclotomic",
                "QOU.MassEndomorphism.ZHabiroCauchy.zHabiroLimit_coord_eq_eulerTrunc",
            ],
            "wiring_status": "production phi_q UTILITY == Lean eulerCoeff/cyclotomic "
                             "algebraic Cauchy-limit CERTIFIED at q_0 (the surviving half). "
                             "Phi_q production mass-wire REFUTED (regresses; n-star refuted "
                             "x6) -- see docs/audits/2026-06-18-zhabiro-physical-z-pin-and-"
                             "wiring-verdict.md SS5-6. Bounded-continuation direction: "
                             "Rogers/real-q face, see docs/audits/2026-06-22-zhabiro-bounded-"
                             "rogers-continuation-direction.md.",
        },
    }
    out = HERE.parent / "zhabiro-phiq-production-crosscheck.witness.json"
    # Provenance stamp (bean qou-4un2): this producer writes its
    # witness directly, so nothing else records which script made
    # it -- and a re-run of an unstamped producer DELETES the
    # scriptFile a downstream pass had added. resolve and stamp the q0 anchor.
    from qou_substrate.witness import WitnessBuilder as _WB
    import os as _os  # noqa: E402 -- provenance stamp
    witness.setdefault("scriptFile", _os.path.basename(__file__))
    _WB.stamp_staleness_metadata(
        witness, script_path=__file__, engine=None, q0_anchor=None)
    atomic_write_json(out, witness, indent=2, ensure_ascii=True)
    print(f"\n  Witness: {out}")
    return 0 if ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
