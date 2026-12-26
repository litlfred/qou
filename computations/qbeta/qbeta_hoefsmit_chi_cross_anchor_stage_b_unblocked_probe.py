#!/usr/bin/env python3
"""qbeta_hoefsmit_chi_cross_anchor_stage_b_unblocked_probe.py: Stage B test,
the electron's Wedderburn characters at the two anchors.

The electron is sigma_0 sigma_1 sigma_0 in B_3, written in the engine's 1-based
(sign, generator) form as ELECTRON_WORD. Its characters are exact:

| lambda   | chi        | q dchi/chi dq |
|----------|------------|---------------|
| (3,)     | q^3        | 3             |
| (2,1)    | 0          | none (chi = 0)|
| (1,1,1)  | -q^(-3)    | -3            |

so the relative swing between the anchors is 3 dq/q on the two one-dimensional
blocks, and the (2,1) block vanishes at every q.

What this does and does not show. A Laurent polynomial in q moves by O(dq/q)
between two nearby anchors whatever the word is, so the Stage B gate cannot
fail for a correct engine: it checks the engine against the closed forms, and
says nothing about a level-by-level extraction.

Until 2026-12-22 (bean qou-2t9y) the word was [(1, 0), (1, 1), (1, 0)]. Index 0
is out of range for the engine; the Python fallback skipped it, so the probe
reported the characters of a single crossing, (q, q - 1/q, -1/q), under the
electron's name.
"""
from __future__ import annotations

import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parent.parent))
import _path_bridge as _bridge  # noqa: E402, F401
del _sys, _Path, _bridge

import time
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "hecke"))

import os  # noqa: E402
os.environ.setdefault("QOU_COMPUTE_DPS", "65")
os.environ.setdefault("QOU_OUTPUT_DPS", "50")

from _precision import set_compute_dps  # noqa: E402
set_compute_dps(65)
import mpmath as mp  # noqa: E402

import hecke_characters as _hc  # noqa: E402
from hecke_characters import (  # noqa: E402
    chi_lambda_braid, chi_lambda_braid_mpf, partitions_of
)
from hecke_characters_symbolic import q as q_sym  # noqa: E402
import sympy as sp  # noqa: E402

from witness_base import WitnessBuilder  # noqa: E402
from qou_substrate.witness import q0_comparison  # noqa: E402

# The canonical anchor carriers. Both are STRINGS/derivations, not float
# literals -- that is the point of importing them rather than typing them.
from q_parameter import Q_50_DIGIT_STR, Q_MP, q_muon_at  # noqa: E402


# sigma_1 sigma_2 sigma_1 in the engine's 1-based numbering.
ELECTRON_WORD = [(1, 1), (1, 2), (1, 1)]
SIGNED_WORD = [sign * gen for sign, gen in ELECTRON_WORD]
EXPECTED = {(3,): q_sym**3, (2, 1): sp.Integer(0), (1, 1, 1): -q_sym**-3}
OUT_DPS = 50
ZERO_TOL = mp.mpf(10) ** -45


def main() -> int:
    # Both anchors come from the canonical carriers, as mpf.
    q_proton = Q_MP
    q_muon = mp.mpf(str(q_muon_at()))
    dq = (q_muon - q_proton) / q_proton

    builder = WitnessBuilder(
        "qbeta-hoefsmit-chi-cross-anchor-stage-b-unblocked-probe",
        engine="python+sympy+pyhecke_native+mpmath",
        start_time=time.monotonic(),
    )
    builder.set_description(
        "Characters of the electron sigma_0 sigma_1 sigma_0 on the three "
        "Wedderburn blocks of H_3(q): exactly (q^3, 0, -q^-3), evaluated at the "
        "proton and muon anchors. The relative swing is 3 dq/q on the two "
        "one-dimensional blocks; the (2,1) block is identically zero."
    )
    builder.set_content_block("prop:q-beta-c-k-recursion-from-habiro-q-difference")
    print(f"dq/q = {mp.nstr(dq * 10**9, 12)} ppb")

    exact_ok = numeric_ok = swing_ok = True
    per_block = []
    for lam in partitions_of(3):
        lam = tuple(lam)
        chi_sym = sp.simplify(
            chi_lambda_braid(lam, ELECTRON_WORD, precision="symbolic_q"))
        exact_ok &= sp.simplify(chi_sym - EXPECTED[lam]) == 0
        f = sp.lambdify(q_sym, EXPECTED[lam], "mpmath")
        chi = {}
        for name, qv in (("proton", q_proton), ("muon", q_muon)):
            chi[name] = chi_lambda_braid_mpf(lam, SIGNED_WORD, q_value=qv, dps=60)
            numeric_ok &= abs(chi[name] - f(qv)) < ZERO_TOL
        if EXPECTED[lam] == 0:
            swing = None
        else:
            swing = (chi["muon"] - chi["proton"]) / chi["proton"]
            degree = sp.degree(EXPECTED[lam] * q_sym**4, q_sym) - 4
            # First order in dq/q, with the second-order term bounded by 10 dq^2.
            swing_ok &= abs(swing - int(degree) * dq) < 10 * dq**2
        print(f"  {lam}: {chi_sym}   swing "
              f"{'none (chi = 0)' if swing is None else mp.nstr(swing, 12)}")
        per_block.append({
            "lambda": list(lam),
            "chi_exact": str(chi_sym),
            "chi_at_q_proton": mp.nstr(f(q_proton), OUT_DPS),
            "chi_at_q_muon": mp.nstr(f(q_muon), OUT_DPS),
            "relative_swing": None if swing is None else mp.nstr(swing, 25),
        })

    # The pre-2026-12-22 word must be refused by the Python fallback, which used
    # to drop its out-of-range letters.
    rust, _hc._RUST_CHI_AVAILABLE = _hc._RUST_CHI_AVAILABLE, False
    try:
        chi_lambda_braid((3,), [(1, 0), (1, 1), (1, 0)])  # float64-ok: refusal test of the f64 Python fallback; the call must raise and no value is kept
        refused = False
    except ValueError:
        refused = True
    finally:
        _hc._RUST_CHI_AVAILABLE = rust

    builder.add_data("anchors", {
        "q_proton": mp.nstr(q_proton, OUT_DPS),
        "q_muon": mp.nstr(q_muon, OUT_DPS),
        "delta_q_over_q": mp.nstr(dq, 25),
        "delta_q_over_q_ppb": mp.nstr(dq * 10**9, 12),
    })
    builder.add_data("braid_word", {
        "electron": "sigma_0 sigma_1 sigma_0",
        "engine_word_1_based": [list(x) for x in ELECTRON_WORD],
    })
    builder.add_data("per_block_cross_anchor", per_block)
    builder.add_data("scope", (
        "Any Laurent polynomial in q moves by O(dq/q) between two nearby "
        "anchors, so this checks the engine against closed forms; it is not "
        "evidence about a level-by-level extraction."
    ))

    for name, ok, source in (
        ("exact_characters_are_q3_0_minus_qinv3", exact_ok,
         "symbolic Hoefsmit characters of sigma_0 sigma_1 sigma_0 on H_3(q)"),
        ("numeric_kernel_agrees_with_closed_forms", numeric_ok,
         "60-digit native kernel at both anchors, within 1e-45"),
        ("swing_is_three_dq_over_q", swing_ok,
         "first-order expansion of q^3 and q^-3, second order bounded by 10 (dq/q)^2"),
        ("out_of_range_generator_is_refused", refused,
         "generator 0 is outside 1..2 for n = 3 (Python fallback)"),
    ):
        builder.add_assertion(name, computed=int(ok), expected=1, tolerance=0,
                              source=source)
    builder.save(q0_comparison(
        muon=mp.nstr(q_muon, OUT_DPS, strip_zeros=False),
        proton=Q_50_DIGIT_STR,
        reason=("evaluates the electron's per-block Hoefsmit characters at the "
                "proton pin (Q_MP) and the CAL-2 muon pin (q_muon_at)"),
    ))
    return 0 if (exact_ok and numeric_ok and swing_ok and refused) else 1


if __name__ == "__main__":
    raise SystemExit(main())
