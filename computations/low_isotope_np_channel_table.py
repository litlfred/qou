#!/usr/bin/env python3
"""Per-channel neutron-proton difference of the full-twist nucleon words.

Witnesses ``observations/recomputed-low-isotope-mass-table-table3-data``
(beans qou-rmn7, qou-t0fc). The parent remark
(rem:recomputed-low-isotope-mass-table) and prop:qbeta-counit-closed-form fix
every input:

  NF(N) = (s0 (s1 - h))^3 (s0 + d01)(s0 + d02)(s1 + d12) (s0 s1)^3  in H_3(q),
  shifts 0 (uu), -h/2 (ud), -h (dd); proton [u,u,d], neutron [u,d,d];
  Delta = NF(n) - NF(p),  h = q - 1/q,
  Markov trace at z = q^3/(q^2+1) (convention D),
  E0 = m_e / (q (q - 1)).

The characters chi_lambda(Delta) are the traces of Delta in the three
irreducible representations of H_3(q): (3) s_i -> q, (1,1,1) s_i -> -1/q, and
(2,1) the two-dimensional representation
  s0 = [[-1/q, 0], [1, q]],  s1 = [[q, 1], [0, -1/q]],
which satisfies the Hecke and braid relations (asserted below). Everything is
exact in Q(q) with sympy; the closed forms are evaluated at the proton pin with
mpmath at package compute precision.

Convention-D Markov weights: y_(3) = (q^4+1)/(q^2+1)^2,
y_(2,1) = q^2/(q^2+1)^2, y_(1,1,1) = 0, so
tr_M(Delta) = y_(3) chi_(3)(Delta) + y_(2,1) chi_(2,1)(Delta).

Checks (exact, symbolic): the character sum equals the closed form of
tr_M(Delta) in prop:qbeta-counit-closed-form; chi_(3) equals the augmentation
value -q^3(q^2-1)(q^2+1)^2/4 and chi_(1,1,1) the sign-character value
-(q^2-1)(q^2+1)^2/(4q^9) stated there.

The short-model producer this replaces (Delta = (h^2/2) - (h/2)s0 - (h/2)s1) is
in fsh-guts at retired-producers/short-model-np-channel/.

Usage:  python3 computations/low_isotope_np_channel_table.py
Output: computations/low-isotope-np-channel-table.witness.json
"""
from __future__ import annotations

import sys
from pathlib import Path

_HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(_HERE))
sys.path.insert(0, str(_HERE / "substrate"))

import sympy as sp  # noqa: E402
from mpmath import mp  # noqa: E402

from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

set_compute_dps()  # package default (70)

from q_parameter import Q_MP  # noqa: E402  proton pin
from codata_constants import M_E_MEV  # noqa: E402  CODATA 2022 registry

QS = sp.Symbol("q", positive=True)
HS = QS - 1 / QS
ZD = QS ** 3 / (QS ** 2 + 1)
LAMBDAS = ("(3)", "(2,1)", "(1,1,1)")
Y = {"(3)": (QS ** 4 + 1) / (QS ** 2 + 1) ** 2,
     "(2,1)": QS ** 2 / (QS ** 2 + 1) ** 2,
     "(1,1,1)": sp.Integer(0)}
SHIFTS = {"p": (0, -HS / 2, -HS / 2),      # u u d: pairs 01 uu, 02 ud, 12 ud
          "n": (-HS / 2, -HS / 2, -HS)}    # u d d: pairs 01 ud, 02 ud, 12 dd


def irrep(lam):
    if lam == "(3)":
        return sp.Matrix([[QS]]), sp.Matrix([[QS]])
    if lam == "(1,1,1)":
        return sp.Matrix([[-1 / QS]]), sp.Matrix([[-1 / QS]])
    return (sp.Matrix([[-1 / QS, 0], [1, QS]]),
            sp.Matrix([[QS, 1], [0, -1 / QS]]))


def nucleon(s0, s1, shifts):
    one = sp.eye(s0.shape[0])
    m = one
    for _ in range(3):
        m = m * s0 * (s1 - HS * one)
    d01, d02, d12 = shifts
    m = m * (s0 + d01 * one) * (s0 + d02 * one) * (s1 + d12 * one)
    return m * (s0 * s1) ** 3


def is_zero(expr):
    return sp.simplify(expr) == 0


def S(x, n=30):
    return mp.nstr(x, n)


def main() -> int:
    chi, rep_ok = {}, True
    for lam in LAMBDAS:
        s0, s1 = irrep(lam)
        one = sp.eye(s0.shape[0])
        rep_ok &= all(is_zero(e) for e in (s0 * s1 * s0 - s1 * s0 * s1))
        rep_ok &= all(is_zero(e) for e in (s0 * s0 - HS * s0 - one))
        rep_ok &= all(is_zero(e) for e in (s1 * s1 - HS * s1 - one))
        d = nucleon(s0, s1, SHIFTS["n"]) - nucleon(s0, s1, SHIFTS["p"])
        chi[lam] = sp.factor(sp.simplify(d.trace()))

    tr_chars = sp.simplify(sum(Y[lam] * chi[lam] for lam in LAMBDAS))
    tr_closed = HS / 4 * (2 * HS ** 4 + HS ** 2 - 2
                          + (HS ** 5 - 5 * HS ** 3 - 10 * HS) * ZD
                          - (HS ** 6 + 9 * HS ** 4 + 14 * HS ** 2 + 2) * ZD ** 2)
    aug = -QS ** 3 * (QS ** 2 - 1) * (QS ** 2 + 1) ** 2 / 4
    sgn = -(QS ** 2 - 1) * (QS ** 2 + 1) ** 2 / (4 * QS ** 9)

    q = mp.mpf(Q_MP)
    m_e = mp.mpf(str(M_E_MEV))
    E0 = m_e / (q * (q - 1))

    def ev(expr):
        return sp.lambdify(QS, expr, modules="mpmath")(q)

    part_rows, total = [], mp.mpf(0)
    for lam in LAMBDAS:
        c, yv = ev(chi[lam]), ev(Y[lam])
        total += yv * c
        part_rows.append({
            "lambda": lam, "y_lambda_zD": S(yv),
            "chi_lambda_Delta_closed_form": str(chi[lam]),
            "chi_lambda_Delta": S(c), "y_chi": S(yv * c),
            "y_chi_times_E0_MeV": S(yv * c * E0),
        })

    wb = WitnessBuilder("low-isotope-np-channel-table", output_dir=_HERE)
    wb.set_description(
        "n-p difference of the full-twist fifteen-crossing nucleon words of "
        "prop:qbeta-counit-closed-form, split over the H_3 characters, with "
        "the Markov trace at z = q0^3/(q0^2+1) and energies at the order-zero "
        "scale E0 = m_e/(q0(q0-1)). Witnesses "
        "tbl:recomputed-low-isotope-mass-table-table3-data (beans qou-rmn7, qou-t0fc)."
    )
    wb.set_content_block("tbl:recomputed-low-isotope-mass-table-table3-data")
    wb.add_parameter("q0", S(q, 40))
    wb.add_parameter("m_e_MeV", S(m_e))
    wb.add_parameter("h", S(q - 1 / q))
    wb.add_parameter("z_D", S(q ** 3 / (q ** 2 + 1)))
    wb.add_parameter("E0_order_zero_MeV", S(E0))
    wb.add_data("partition_rows", part_rows)
    wb.add_data("partition_total", {
        "y_chi": S(total), "times_E0_MeV": S(total * E0),
        "abs_times_E0_MeV": S(abs(total * E0))})
    wb.add_assertion("irreps_satisfy_hecke_and_braid_relations",
                     str(rep_ok), "True", "exact")
    wb.add_assertion("character_sum_equals_closed_form_trace",
                     str(sp.simplify(tr_chars - tr_closed)), "0", "exact")
    wb.add_assertion("chi_3_equals_augmentation_value",
                     str(sp.simplify(chi["(3)"] - aug)), "0", "exact")
    wb.add_assertion("chi_111_equals_sign_character_value",
                     str(sp.simplify(chi["(1,1,1)"] - sgn)), "0", "exact")
    wb.add_assertion("markov_weights_normalised",
                     str(sp.simplify(Y["(3)"] + 2 * Y["(2,1)"] + Y["(1,1,1)"] - 1)),
                     "0", "exact")
    for r in part_rows:
        print(r)
    print("total", S(total), "x E0 =", S(total * E0), "MeV")
    out = wb.save({"q0Anchor": "proton"})
    print("witness ->", out)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
