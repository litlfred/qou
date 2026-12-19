#!/usr/bin/env python3
"""Q_beta bridge with z free, under the second-row skein readout.

Bean `qou-cds1`. Updated 2026-12-11 to the corrected readout
(owner ruling 2026-12-11, prop:skein-polynomial-transfer-matrix, Lean
QOU.Interactions.CorrectedReadout.readout, PR #13554): the traced volume
of a chain M is its SECOND ROW, Vhat = z.M_21 + M_22, the Markov trace of
M_21.sigma + M_22. Preregistration:
/mnt/project-files/beta-decay-second-row-2026-12-11/preregistration.md.

## Where z enters

`beta-decay-transfer-matrix-proof.md` gives the transfer matrices:

    T_pp = [[h, 1], [1,  0]]      T_nn = [[0, 1], [1, -h]]
    T_mix = [[h/2, 1], [1, -h/2]]     Delta_beta = (h/2) . I

All four are z-free, built from h = q - 1/q alone. z enters only through
the trace and the normalisation:

    Vhat_i = z . M_21 + M_22          Markov trace of M_21.sigma + M_22
    Q^B    = ln(Vhat_dau/Vhat_par) . E_0 / z

## The result (z carried as a free symbol)

    Vhat_pp = z            Vhat_nn = z - h
    Q^B/E_0 = ln(z/(z - h))/z
    Q^A/E_0 = (1 + 2q - q^2)(q^2 - 1) / (2 q^2)   (prop:neutron-qvalue-symbolic)

expanded about q = 1 + w with z held fixed:

    w^0 : z^2
    w^1 : -z(z + 1)
    w^2 : (3z^2 + 9z - 2)/6

So the leading term is z^2, not 1: the bridge 1 + (z-1)h/2 + O(h^2) does
not hold for any fixed z except z = 1, and the phase alpha = (z-1)h/2 is no
longer a generic-z output of the bridge. With z = z_D = q^3/(q^2+1)
substituted before expanding (z_D -> 1/2 at q = 1) the ratio is
1/4 + w/4 - 5w^2/24 + O(w^3), the refutation recorded in PR #13554
(QOU.Interactions.CorrectedReadout.bridge_refuted).

Under the retired first-column readout (Vhat = z.M_11 + M_21) this script
reported w^0 = 1, w^1 = z - 1 and concluded the phase was generic in z.
That conclusion rested on the retired readout and is withdrawn.

## Scope

The qbeta_utils.py guard (no D ladder; decayLadder_zC_threeRow_ne_zero,
eigenphase_bar_defect_of_fullBar) is unaffected and stays as it is. The
values alpha_C, alpha_D below are the corpus formula (z-1)h/2 evaluated at
the proton pin, kept as formula values only; they are not derived from the
bridge and are not wired anywhere.

Run:  python3 -u computations/qbeta/qbeta_d_frame_bridge_generic_z.py
"""
from __future__ import annotations

import sys
from pathlib import Path

import sympy as sp

HERE = Path(__file__).resolve().parent
REPO = HERE.parent.parent
COMP = REPO / "computations"
for _p in (str(COMP), str(COMP / "substrate"), str(REPO / "tools" / "qou-substrate" / "python")):
    if _p not in sys.path:
        sys.path.insert(0, _p)

from _precision import set_compute_dps  # noqa: E402
from q_parameter import q_at  # noqa: E402 — proton pin
from witness_base import WitnessBuilder  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402

q, z, w = sp.symbols("q z w", positive=True)
h = q - 1 / q


def bar(e):
    return sp.simplify(sp.together(e.subs(q, 1 / q)))


def _ratio_series(zval, order: int = 3):
    """Q^A/Q^B about q = 1 + w, as a truncated series in w.

    ln(z/(z-h)) = sum_n (h/z)^n / n, expanded term by term so sympy never
    series-expands a log with a symbolic argument (slow)."""
    N = order + 2
    hw = sp.series(h.subs(q, 1 + w), w, 0, N).removeO()
    zw = sp.series(zval.subs(q, 1 + w), w, 0, N).removeO() \
        if zval.has(q) else zval
    u = sp.expand(hw / zw) if not zval.has(q) else \
        sp.series(hw / zw, w, 0, N).removeO()
    L = sp.expand(sum(u**n / n for n in range(1, N)))
    L = sum(L.coeff(w, k) * w**k for k in range(N))
    QA = sp.series(((1 + 2*q - q**2) * (q**2 - 1) / (2*q**2)).subs(q, 1 + w),
                   w, 0, N).removeO()
    return sp.expand(sp.series(QA * zw / L, w, 0, order).removeO())


def main() -> int:
    set_compute_dps(85)
    # transfer matrices, verbatim from beta-decay-transfer-matrix-proof.md
    T_pp = sp.Matrix([[h, 1], [1, 0]])
    T_nn = sp.Matrix([[0, 1], [1, -h]])
    T_mix = sp.Matrix([[h / 2, 1], [1, -h / 2]])
    delta = sp.simplify(T_mix - T_nn)
    z_free_ops = all(sp.simplify(sp.diff(M, z)) == sp.zeros(*M.shape)
                     for M in (T_pp, T_nn, T_mix))

    # Second-row readout:  Vhat = z*M_21 + M_22  (CorrectedReadout.readout)
    Vhat = lambda M: sp.simplify(z * M[1, 0] + M[1, 1])  # noqa: E731
    Vpp, Vnn = Vhat(T_pp), Vhat(T_nn)

    QB = sp.log(Vpp / Vnn) / z                      # in units of E_0
    QA = (1 + 2 * q - q**2) * (q**2 - 1) / (2 * q**2)   # q>1 near 1: sign resolved
    ser = _ratio_series(z)
    coeffs = {f"w^{k}": str(sp.factor(sp.simplify(ser.coeff(w, k))))
              for k in range(3)}

    corpus = 1 + (z - 1) * h / 2
    corpus_ser = sp.expand(sp.series(corpus.subs(q, 1 + w), w, 0, 3).removeO())
    leading_is_one = bool(sp.simplify(ser.coeff(w, 0) - 1) == 0)
    first_order_matches = bool(
        sp.simplify(ser.coeff(w, 1) - corpus_ser.coeff(w, 1)) == 0)

    z_C = sp.sqrt(q) / (q + 1)
    z_D = q**3 / (q**2 + 1)
    serD = _ratio_series(z_D)
    coeffs_D = {f"w^{k}": str(sp.nsimplify(serD.coeff(w, k))) for k in range(3)}
    q0 = q_at(85)
    q0s = sp.Float(str(q0), 85)
    ratio_D_q0 = sp.N((QA / QB).subs(z, z_D).subs(q, q0s), 18)
    QB_D_q0 = sp.N(QB.subs(z, z_D).subs(q, q0s), 18)
    QA_q0 = sp.N(QA.subs(q, q0s), 18)
    phases = {}
    for nm, zv in (("C", z_C), ("D", z_D)):
        a = (zv - 1) * h / 2
        phases[nm] = {
            "alpha_at_q0": str(sp.N(a.subs(q, q0s), 18)),
            "cos_alpha_at_q0": str(sp.N(sp.cos(a.subs(q, q0s)), 18)),
            "bar_ratio": str(sp.factor(sp.simplify(bar(a) / a))),
        }

    payload = {
        "description": (
            "Q_beta bridge with z free under the second-row readout "
            "Vhat = z*M21 + M22: Q^A/Q^B = z^2 + O(w) at q = 1+w, so the "
            "bridge 1 + (z-1)h/2 holds for no fixed z other than 1; at z_D "
            "the limit is 1/4 (PR #13554). The earlier 'alpha generic in z' "
            "conclusion rested on the retired first-column readout."
        ),
        "readout": "second row: Vhat = z*M_21 + M_22 (CorrectedReadout.readout)",
        "where_z_enters": {
            "transfer_matrices_are_z_free": bool(z_free_ops),
            "T_pp": str(T_pp.tolist()), "T_nn": str(T_nn.tolist()),
            "T_mix": str(T_mix.tolist()),
            "Delta_beta": str(sp.simplify(delta).tolist()),
            "trace_functional": "Vhat = z*M_21 + M_22   (z-linear)",
            "normalisation": "Q^B = ln(Vhat_dau/Vhat_par) * E_0/z",
        },
        "generic_z_bridge": {
            "Vhat_pp": str(Vpp), "Vhat_nn": str(Vnn),
            "QB_over_E0": str(QB), "QA_over_E0": str(sp.simplify(QA)),
            "expansion_about_q_eq_1_z_fixed": coeffs,
            "leading_term_is_1": leading_is_one,
            "first_order_matches_corpus_(z-1)": first_order_matches,
            "expansion_about_q_eq_1_z_D": coeffs_D,
            "ratio_at_q0_z_D": str(ratio_D_q0),
            "QB_over_E0_at_q0_z_D": str(QB_D_q0),
            "QA_over_E0_at_q0": str(QA_q0),
        },
        "phases_at_proton_pin": phases,
        "scope": {
            "bridge_term": ("not an output of the bridge under the second-row "
                            "readout for any fixed z != 1"),
            "phase_values": ("alpha_C, alpha_D are the corpus formula (z-1)h/2 "
                             "at q0, formula values only, not wired"),
            "guard_is_correct_for_the_ladder": (
                "qbeta_utils.py's KeyError (decayLadder_zC_threeRow_ne_zero, "
                "eigenphase_bar_defect_of_fullBar) is unaffected and stays."
            ),
            "no_ck_wired": True,
        },
        "context": {"beans": ["qou-cds1"],
                    "prior": ["qbeta_d_frame_ladder_bar_weight_prune.py",
                              "qbeta_trm_identity_normalisation_under_d.py"],
                    "ruling": "owner 2026-12-11, PR #13554 (second-row readout)"},
        "q0Anchor": "proton",
        "q0Value": str(q0),
    }

    leading_is_z_squared = bool(sp.simplify(ser.coeff(w, 0) - z**2) == 0)
    _wb = WitnessBuilder.wrap_legacy(
        "qbeta-d-frame-bridge-generic-z", payload,
        script_path=__file__, engine="python+sympy (exact in q, z free)",
    )
    _wb.add_assertion(
        "beta_transfer_matrices_are_z_free",
        computed=1 if z_free_ops else 0,
        expected=1,
        tolerance=0,
        source="d/dz T_pp = d/dz T_nn = d/dz T_mix = 0 in beta-decay-transfer-matrix-proof.md",
    )
    _wb.add_assertion(
        "second_row_bridge_leading_term_is_z_squared",
        computed=1 if leading_is_z_squared else 0,
        expected=1,
        tolerance=0,
        source=("Series of Q^A / Q^B about q = 1 + w with free z under the "
                "second-row readout Vhat = z*M21 + M22 has w^0 coefficient z^2 "
                "(PR #13554, CorrectedReadout.bridge_refuted)"),
    )
    _wb.add_assertion(
        "retired_first_order_bridge_does_not_hold",
        computed=1 if first_order_matches else 0,
        expected=0,
        tolerance=0,
        source=("The retired first-column conclusion 1 + (z - 1) h / 2 to O(w^2) "
                "is withdrawn under the second-row readout"),
    )
    out = atomic_write_json(
        HERE / "qbeta-d-frame-bridge-generic-z.witness.json",
        _wb.build(),
    )

    print("=== Q_beta bridge, z free, second-row readout ===")
    print(f"  transfer matrices are z-free        : {z_free_ops}")
    print(f"  Vhat_pp = {Vpp},  Vhat_nn = {Vnn}")
    print()
    print("  Q^A/Q^B about q = 1+w, z held fixed:")
    for k, v in coeffs.items():
        print(f"     {k} : {v}")
    print(f"  leading term is 1                   : {leading_is_one}")
    print(f"  first order matches corpus (z-1)    : {first_order_matches}")
    print("  Q^A/Q^B about q = 1+w, z = z_D:")
    for k, v in coeffs_D.items():
        print(f"     {k} : {v}")
    print(f"  Q^A/Q^B at q0 (z_D) = {ratio_D_q0}")
    print()
    for nm in ("C", "D"):
        p = phases[nm]
        print(f"  {nm}: (z-1)h/2 at q0 = {p['alpha_at_q0']}  (formula value only)")
    print(f"\n  witness -> {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
