#!/usr/bin/env python3
"""Q_beta with the pivot moved past the weak vertex: K F K^-1 = q^-2 F (comparison only).

Owner, 2026-12-07: "we are missing someing ... cehck didnt miss a non-comm factor somewhere";
then "lean prove, update siblings, paper and comptute".

Lean: QOU.Nuclear.PivotVertex.pivot_conj_lower (K F K^-1 = q^-2 F) and pivot_trace_three
(trace of K (x) K (x) K = [2]^3, against 2^3 for the identity).

Two static cells, both already in the corpus, each multiplied by the same factor
    c(q) = q^-2 * ([2]_q / 2)^3 :
  A. the scored per-state cell |eps_per_state| * E0  (derived_masses.q_beta_scored_mev);
  B. the weight-space log splitting 2 * E0 * ln q.
E0 is qbeta_e0.canonical (U-1 class unit, tower-summed). m_e and q0 are the calibration
inputs. The CODATA values are used only to print the residual; nothing is fitted.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[2]
for p in ("computations", "computations/qbeta", "computations/substrate", "tools/qou-substrate/python"):
    sys.path.insert(0, str(REPO / p))

from mpmath import mp, mpf, log  # noqa: E402

import qbeta_e0  # noqa: E402
from derived_masses import q_beta_scored_mev  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped  # noqa: E402,F401

with mp.workdps(max(80, mp.dps)):
    Q_BETA_CODATA = mpf("0.78233355931")   # comparison only
    DM_NP_CODATA = mpf("1.29333236")       # comparison only
    from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
    M_E = +_CODATA_M_E


def main() -> int:
    with mp.workdps(60):
        return _main()


def _main() -> int:
    q = q_at(50)
    two = q + 1 / q
    c = q ** -2 * (two / 2) ** 3
    E0 = qbeta_e0.canonical(q=q, m_e=M_E)
    cellA = q_beta_scored_mev(q, M_E)
    cellB = 2 * E0 * log(q)
    out = {"q0": mp.nstr(q, 40), "E0_canonical_MeV": mp.nstr(E0, 30),
           "factor_qm2_two_over_2_cubed": mp.nstr(c, 30), "rows": []}
    for name, cell in (("A scored per-state cell", cellA), ("B 2 E0 ln q", cellB)):
        Qb = c * cell
        row = {"cell": name, "static_MeV": mp.nstr(cell, 25), "Q_beta_MeV": mp.nstr(Qb, 25),
               "Q_beta_residual_pct": mp.nstr((Qb / Q_BETA_CODATA - 1) * 100, 6),
               "m_n_minus_m_p_MeV": mp.nstr(Qb + M_E, 25),
               "dm_residual_pct": mp.nstr((Qb + M_E) / DM_NP_CODATA * 100 - 100, 6)}
        out["rows"].append(row)
        print(row)
    _awj(HERE / "result.json", out, indent=1)
    return 0


if __name__ == "__main__":
    sys.exit(main())
