"""Flat-namespace re-export shim for `qou_substrate.divided_power` (`Refs: qou-dk7p`)."""
from __future__ import annotations

import sys
from pathlib import Path

for _anc in Path(__file__).resolve().parents:
    _cand = _anc / "tools" / "qou-substrate" / "python"
    if _cand.is_dir():
        if str(_cand) not in sys.path:
            sys.path.insert(0, str(_cand))
        break

from qou_substrate.divided_power import (  # noqa: E402, F401
    bessel_dp_eval_mp,
    bessel_siegel_jet_exact,
    chen_dp_segment_sig_int,
    colour_weight_ladder_mpf,
    colour_weight_partial_sum_exact,
    colour_weight_tail_closed_mpf,
    exp_series_dp_coeffs,
    ggm_casoratian_coeffs_int,
    ggm_wronskian_g0_exact,
    hurwitz_mul_int,
    log1p_series_dp_coeffs,
    phi_q_divided_power,
    plethystic_slot_log_exact,
    q_fact_poly_int,
    qi_homog_pair,
    qi_ladder_mpf,
    slot_f_commring_mpf,
    to_hurwitz2_int,
    to_hurwitz_int,
)
