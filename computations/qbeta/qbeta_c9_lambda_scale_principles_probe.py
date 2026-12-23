#!/usr/bin/env python3
"""C9-Lambda probe: which principle could force the 9-strand KMS scale Lambda (issue #10846).

Preregistration (committed before this script, d4695b0ec):
  docs/audits/2026-12-03-c9-lambda-preregistration.md

Q_beta = 2 Lambda ln q0 (Lean `nine_strand_release`, given C9-F and C9-H). C9-Lambda says
Lambda / m_e = 8G. Every candidate below is a principle fixed before running; none is tuned.
mpmath throughout, proton q0 pin; CODATA enters only at the comparison boundary.
"""

from __future__ import annotations

import sys
from pathlib import Path

_ROOT = Path(__file__).resolve().parents[2]
for _p in (_ROOT / "tools" / "qou-substrate" / "python", _ROOT / "computations"):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from mpmath import mp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402

DPS = 60


def run() -> dict:
    with mp.workdps(max(DPS + 10, mp.dps)):
        return _run()


def _run() -> dict:
    q = q_at(DPS + 10)
    lq = mp.log(q)
    me = mp.mpf(codata("electron mass energy equivalent in MeV").value_str)
    G8 = 8 * mp.catalan
    hq = 1 - 1 / q
    carrier = mp.sqrt(q) - 1 / mp.sqrt(q)          # q^1/2 - q^-1/2
    Q_bulk = -carrier**2                            # fusion-graph quantum pressure, sl2 bulk

    def qint_bal(n):
        return (q**n - q**(-n)) / (q - 1 / q)

    # Poincare polynomial of S3: lengths 0,1,1,2,2,3
    lens = [0, 1, 1, 2, 2, 3]
    P_std = mp.fsum(q**l for l in lens)            # sum q^l(w)
    P_sq = mp.fsum(q**(2 * l) for l in lens)       # sum q^(2 l(w))
    P_bal = qint_bal(2) * qint_bal(3)              # = q^-3 * P_sq

    e0_order0 = 1 / (q * (q - 1))
    e0_tower = q / ((q - 1) * (2 * q - 1))

    cands = {
        "C9L_8G": (G8, "C9-Lambda as stated (selected)"),
        "P1a_E0_order0": (e0_order0, "one temperature: ruled binding scale, order zero"),
        "P1b_E0_tower": (e0_tower, "one temperature: ruled binding scale, tower"),
        "P2_grade_unit_me": (1 / lq, "eps_K = m_e"),
        "P3_T_eq_me": (mp.mpf(1), "Lambda = m_e"),
        "P4a_S3_balanced": (P_bal, "[2][3], balanced q-integers"),
        "P4b_S3_std": (P_std, "sum_w q^l(w)"),
        "P4c_S3_sq": (P_sq, "sum_w q^(2 l(w))"),
        "P5_corpus_mass_map": (G8 / hq**2, "m_e Vol rho / hbar_q^2, rho = 1"),
        "P6a_Lambda_me_over_Q": (1 / abs(Q_bulk), "Lambda = m_e / |Q_bulk|"),
        "P6b_epsK_me_sqrtQ": (carrier / lq, "eps_K = m_e sqrt|Q_bulk|"),
    }
    qb_exp = mp.mpf(codata("neutron mass energy equivalent in MeV").value_str) - mp.mpf(
        codata("proton mass energy equivalent in MeV").value_str) - me
    need = qb_exp / (2 * me * lq)
    rows = []
    for k, (r, why) in cands.items():
        qb = 2 * r * me * lq
        rows.append({"id": k, "principle": why, "Lambda_over_me": mp.nstr(r, 12),
                     "Q_beta_MeV": mp.nstr(qb, 10), "rel_err_pct": mp.nstr(100 * (qb / qb_exp - 1), 6)})
    return {
        "q0": mp.nstr(q, 20), "ln_q0": mp.nstr(lq, 15),
        "Q_bulk": mp.nstr(Q_bulk, 12), "carrier": mp.nstr(carrier, 15),
        "carrier_minus_lnq": mp.nstr(carrier - lq, 6),
        "Q_beta_codata_MeV": mp.nstr(qb_exp, 10),
        "Lambda_over_me_needed": mp.nstr(need, 12),
        "eps_K_over_me_needed": mp.nstr(need * lq, 12),
        "check_P4_bal_eq_qm3_Psq": mp.nstr(P_bal - P_sq / q**3, 5),
        "rows": rows,
    }


if __name__ == "__main__":
    out = run()
    for k, v in out.items():
        if k != "rows":
            print(f"{k}: {v}")
    for r in out["rows"]:
        print(f"{r['id']:24s} Lambda/m_e={r['Lambda_over_me']:>16s}  Q_beta={r['Q_beta_MeV']:>14s} MeV  err={r['rel_err_pct']:>10s} %  ({r['principle']})")
