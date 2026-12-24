#!/usr/bin/env python3
"""Quantum pressure of a world holding a single photon (owner ask 2026-11-30, bean qou-2k68).

Corpus definitions used, none chosen here:
  def:quantum-pressure      P_q = -dF_q/dV_q at T_q = hbar_q, F_q = -T_q ln Z_q.
  def:quantum-ideal-gas-law N non-interacting knots, single-fibre Z independent of V_q:
                            P_q V_q = N T_q.  Stated (NOT proved) boundary correction:
                            P_q V_q = N T_q (1 + hbar_q^2/[2]_q * <S_ex>),
                            S_ex(K) = tr_M(rho(K)) - 1, measured from the vacuum tr_M(1) = 1.
  def:photon                gamma = 1 + phi0 s0 + phi1 s1 + phi01 s0 s1^-1 (fourth term s0 s1^-1).
  Canonical photon weights: the Borromean factorisation V^3 = gamma(0,0,qh) gamma(0,0,-q^-1 h)
                            (AGENTS.md photon ruling, borromeanV3A_eq_switched_photon_product).
Markov trace: convention D, z = q^3/(q^2+1), tr(s) = z, tr(x s_n y) = z tr(xy), s^-1 = s - h.

STATUS: the numbers below were first seen in an exploratory chat run on 2026-11-30, before this file
existed, so nothing here is a pre-registered prediction. The single-photon pressure is the ideal-gas
term N = 1, P_q V_q = hbar_q, plus the correction factor, which is CONDITIONAL on the unproved
boundary term of def:quantum-ideal-gas-law.
Exact sympy over Q(q); point values at the proton-pinned q0, mpmath 80 dps. No float64.
"""
from __future__ import annotations

import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import _mpf_strict_json_default, atomic_write_json  # noqa: E402
import json
import sys
from pathlib import Path

import mpmath as mp
import sympy as sp

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
q, p0, p1, p01 = sp.symbols("q phi0 phi1 phi01")
h = q - 1 / q
z = q**3 / (q**2 + 1)
hbar = 1 - 1 / q
br2 = q + 1 / q


def main():
    with mp.workdps(max(80, mp.mp.dps)):
        _run_main()


def _run_main():
    sys.path.insert(0, str(ROOT / "tools/qou-substrate/python"))
    from qou_substrate.constants import Q_50_DIGIT_STR  # proton pin (owner directive 2026-08-07)
    q0 = sp.Rational(Q_50_DIGIT_STR)
    num = lambda e: mp.nstr(mp.mpf(str(sp.N(e.subs(q, q0), 90))), 30)
    trV = sp.factor(z * (z - h))  # tr(s0 s1^-1) = tr(s0 s1) - h tr(s0) = z^2 - h z
    S_general = sp.factor((p0 + p1) * z + p01 * trV)
    rows = {}
    for name, phi in (("gamma_0_0_qh", q * h), ("gamma_0_0_minus_h_over_q", -h / q)):
        S = sp.factor(phi * trV)
        corr = sp.factor(1 + hbar**2 / br2 * S)
        rows[name] = {"phi01": str(phi), "S_ex": str(S), "PV_over_T": str(corr), "PV": str(sp.factor(hbar * corr)),
                      "S_ex_at_q0": num(S), "PV_over_T_at_q0": num(corr), "PV_at_q0": num(hbar * corr)}
    pair = sp.factor((q * h - h / q) * trV)
    out = {"description": "single-photon quantum pressure from def:quantum-pressure + def:quantum-ideal-gas-law",
           "workdps": "80", "trM_photon_vertex": str(trV), "S_ex_general_photon": str(S_general),
           "PV_ideal_N1": str(hbar), "PV_ideal_N1_at_q0": num(hbar), "photons": rows,
           "S_ex_sum_two_borromean_photons": str(pair), "S_ex_sum_at_q0": num(pair),
           "status": "exploratory; correction factor conditional on the unproved boundary term"}
    from qou_substrate.witness import WitnessBuilder  # noqa: PLC0415
    WitnessBuilder.stamp_staleness_metadata(out, script_path=__file__, engine="sympy", q0_anchor="proton")
    atomic_write_json(HERE / "single-photon-pressure.witness.json", out, indent=2, ensure_ascii=True)
    print(json.dumps({k: out[k] for k in ("trM_photon_vertex", "S_ex_general_photon", "PV_ideal_N1_at_q0")}, indent=1, default=_mpf_strict_json_default))
    for k, v in rows.items():
        print(k, v["S_ex"], "| PV/T at q0 =", v["PV_over_T_at_q0"])


if __name__ == "__main__":
    main()
