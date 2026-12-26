#!/usr/bin/env python3
"""From-scratch derivation: ³He at H_3 with SDP-canonical braid.

Per joint-tower-sdp-h6-h9.witness.json:
  ³He: n_0 = 3, braid_word = [-1, 2, -1, 2, -1, 2], ρ = 2, knot = L6a4

Same chain as D:
  Hecke axioms → braid → GB-NF → Wedderburn → Markov-axiom y_λ → tr_M

Cross-check vs existing Wenzl-Schur compute on ³He.
"""
from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402
import sympy as sp
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
sys.path.insert(0, str(Path(__file__).parent.parent))  # for experimental_constants
import _path_bridge  # noqa: F401, E402
import mpmath as mp  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from hecke_step_by_step import q, from_braid_word  # noqa: E402
from h3_canonical_basis import normalize_to_h3_basis, display_basis_coeffs  # noqa: E402
from wedderburn_markov import (  # noqa: E402
    markov_trace_from_basis, chi_lambda_on_basis_word, wenzl_y_lambda,
)
from experimental_constants import M_E_MEV  # noqa: E402


if __name__ == "__main__":
    set_compute_dps()
    print("=" * 78)
    print("From-scratch ³He derivation (H_3, SDP-canonical braid)")
    print("=" * 78)

    # ³He: braid = [-1, 2, -1, 2, -1, 2], ρ = 2, knot = L6a4
    braid = [-1, 2, -1, 2, -1, 2]
    rho = 2
    print(f"  Braid word: {braid}")
    print(f"  ρ_factor: {rho}")
    print()

    # Step 1: reduce to H_3 basis
    elt = from_braid_word(n=3, braid_word=braid)
    basis_coeffs = normalize_to_h3_basis(elt)

    print(f"After reduction (jet order {elt.jet_order}):")
    display_basis_coeffs(basis_coeffs)
    print()

    # Step 2: Markov trace via Wenzl y_λ from axioms
    tr_M_sym, per_lam = markov_trace_from_basis(basis_coeffs)

    q0 = sp.Rational(11099785827513808, 10**16)
    tr_M_q0 = mp.mpf(0)
    print("Per-λ contributions to tr_M(T_w(³He)):")
    for p, contrib in per_lam.items():
        c_val = mp.mpf(str(contrib.subs(q, q0).evalf(30)))
        tr_M_q0 += c_val
        # Use `_print` suffix to trigger the display-context exemption
        # in compute_no_mpf_to_float_cast — these values are for the
        # console formatter only.
        c_q0_print = float(c_val)
        print(f"  λ = {p}: at q_0 = {c_q0_print:>+10.6f}")
    print()

    tr_M_q0_print = float(tr_M_q0)
    print(f"tr_M(T_w(³He)) at q_0 = {tr_M_q0_print:.6f}")
    print()

    # Step 3: paper formula B = m_e · ρ · tr_M
    M_E = M_E_MEV
    B_pred = M_E * rho * tr_M_q0
    B_AME = _NI.mpf("AME2020_B_He3_MEV")
    err = (B_pred - B_AME) / B_AME * 100
    print(f"Paper formula B = m_e · ρ · tr_M:")
    print(f"  B_pred = {M_E} · {rho} · {tr_M_q0_print:.6f} = {float(B_pred):.6f} MeV")
    print(f"  B_AME  = {float(B_AME):.6f} MeV")
    print(f"  err = {float(err):+.2f}%")
    print()

    print("Cross-check vs existing compute (probe_sdp_canonical_paper_formula):")
    print("  Plancherel  tr_M(³He) = 0.985520")
    print("  Wenzl-Schur tr_M(³He) = 0.998367")
    print()

    if abs(tr_M_q0 - mp.mpf("0.998367")) < mp.mpf("1e-4"):
        print("✓ MATCHES Wenzl-Schur to 4 decimal places")
    elif abs(tr_M_q0 - mp.mpf("0.985520")) < mp.mpf("1e-4"):
        print("✓ MATCHES Plancherel to 4 decimal places")
    else:
        print(f"✗ Disagrees with both — investigate")
