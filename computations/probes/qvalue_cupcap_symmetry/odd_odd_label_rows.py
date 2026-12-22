#!/usr/bin/env python3
"""Amendment 2: the odd-odd SU(4) label on the wired composite Q_beta- rows (measurement only).

Rebuilds the "conditional" and "conditional_pair" Q rows of pauli_ladder_conditional.py for the
measured beta- transitions into odd-odd N = Z daughters, with the label, without it, and with
the singlet pair bonus P0 = -U1 ln mu_minus in its place. Reads the same inputs as that script.
"""
from __future__ import annotations

import json
import sys
from fractions import Fraction
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE.parents[1]), str(HERE.parents[1] / "substrate")]
import _path_bridge  # noqa: E402,F401
import certified_cut as cc  # noqa: E402
import pauli_ladder_conditional as plc  # noqa: E402
from flint import arb  # noqa: E402
from coulomb_energy import HBAR_C_MEV_FM, R0_FM  # noqa: E402


def ns(x):
    for n in (6, 7, 8, 9):
        try:
            return cc.nstr(x, n)
        except ArithmeticError:
            continue
    return str(x)


def main():
    mt = json.loads(plc.MASS_TABLE.read_text())["data"]
    summ = mt["summary"]
    m_n_model = (cc.fr(summ["m_p_pred_MeV"]) + cc.fr(summ["m_n_pred_MeV"])) / 2
    pi, sqrt2 = arb.pi(), arb(2).sqrt()
    r0 = (3 / (4 * pi * sqrt2)).root(3) * cc.ball(Fraction(3, 2) * cc.fr(R0_FM))
    eps_f = (9 * pi / 8).root(3) ** 2 * cc.ball(cc.fr(HBAR_C_MEV_FM) ** 2) / (2 * cc.ball(m_n_model) * r0 ** 2)
    b_pred = {(int(r["A"]), int(r["Z"])): cc.fr(r["B_pred_MeV"]) for r in mt["rows"] if r.get("B_pred_MeV") is not None}
    q_n = cc.fr(json.loads(plc.T3D.read_text())["data"]["downstream_composite_qbeta_1009"]["qbeta_free_neutron_qou_MeV"])
    ame = json.loads(plc.AME.read_text(), parse_float=str)["entries"]
    meas = {}
    for e in ame:
        z, a = int(e["Z"]), int(e["A"])
        if a >= 2 and not e.get("beta_decay_energy_estimated") and e.get("beta_decay_energy_keV") is not None:
            q = cc.fr(str(e["beta_decay_energy_keV"])) / 1000
            if q > Fraction(1, 100):
                meas[(a, z)] = q
    t1 = plc.t1_pair_bonus()
    p, u1, q = t1["P_MeV"], t1["U1_MeV"], t1["q0"]
    mu_m = (q - q ** 3 / (q ** 2 + 1)) / (q + 1 / q)
    p0 = -cc.ball(u1) * cc.ball(mu_m).log()
    rows = []
    for (a, z), qe in sorted(meas.items()):
        nd, zd = a - z - 1, z + 1
        if not (nd == zd and zd % 2) or (a, z) not in b_pred or (a, z + 1) not in b_pred:
            continue
        qp = q_n + b_pred[(a, z + 1)] - b_pred[(a, z)]
        qc = cc.ball(qp) - plc.ladder_shift(nd, zd, eps_f) + plc.ladder_shift(a - z, z, eps_f)
        label = eps_f * cc.ball(Fraction(8, 3 * a) / 2)
        dpair = p * (plc.pair_count(nd, zd) - plc.pair_count(a - z, z))
        r = {"A": a, "Z_parent": z, "Q_meas": ns(cc.ball(qe)), "Q_production": ns(cc.ball(qp)),
             "label_MeV": ns(label),
             "Q_conditional_wired": ns(qc), "Q_conditional_no_label": ns(qc + label),
             "Q_conditional_pair_wired": ns(qc + dpair),
             "Q_conditional_pair_no_label": ns(qc + label + dpair),
             "Q_conditional_pair_P0_for_label": ns(qc + label + dpair + p0)}
        rows.append(r)
        print(r)
    (HERE / "odd_odd_label_rows.out.json").write_text(json.dumps({"P0_MeV": cc.nstr(p0, 10), "rows": rows}, indent=1) + "\n")


if __name__ == "__main__":
    main()
