#!/usr/bin/env python3
import json
import sys
from pathlib import Path
import mpmath as mp
import sympy as sp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
import _path_bridge as _bridge

from _precision import set_compute_dps, fmt
from qou_substrate.constants import q_at, q_muon_at

from canonical_braid_crossings import atom_canonical_crossings
from hecke_character_symbolic import q_character_on_braid_word
from y_lambda_wenzl_bridge import y_lambda_wenzl_bridge_symbolic
from witness_base import WitnessBuilder
import qbeta_utils


def _safe_target_div(target: mp.mpf, weight: mp.mpf) -> mp.mpf:
    """Return target / weight when the block weight is nonzero, else 0.

    Under trace convention D (z = q^3/(q^2 + 1), owner ruling qou-wgta item 3),
    the Wenzl parameter collapses to X = q^4 = Q^2 (SU_q(2) level r = 2, row
    cap ell(lambda) <= 2), so y_{(1,1,1)} == 0 identically and w_lambda[(1,1,1)]
    vanishes. Setting c_{3,lambda} = 0 on zero-weight blocks restricts each
    ansatz to the blocks actually supported by the trace.
    """
    return target / weight if weight != 0 else mp.mpf(0)


def main():
    dps = 80
    set_compute_dps(dps)
    mp.mp.dps = dps
    q_p = q_at(dps)
    q_m = q_muon_at(dps)

    # READ from the habiro-cascade witness, not typed (qou-g158).
    Q_N2 = mp.mpf(json.loads(
        (Path(__file__).resolve().parents[2] / "computations"
         / "mn-delta-pn-qbeta-habiro-cascade-probe.witness.json").read_text()
    )["data"]["Q_beta_N2_MeV"])
    C3_TARGET = qbeta_utils.c3_proton_extracted(dps)

    q_sym = sp.Symbol("q", positive=True)
    p_crossings = atom_canonical_crossings(1, 0, include_inter=False)
    n_crossings = atom_canonical_crossings(0, 1, include_inter=False)

    blocks = [(3,), (2, 1), (1, 1, 1)]
    delta_tr_sym = {}
    for lam in blocks:
        chi_p = q_character_on_braid_word(lam, p_crossings, q_sym)
        chi_n = q_character_on_braid_word(lam, n_crossings, q_sym)
        y_w = y_lambda_wenzl_bridge_symbolic(lam)
        q_pos = sp.Symbol("q", positive=True)
        y_w = y_w.subs(q_pos, q_sym)
        delta_tr_sym[lam] = sp.cancel(y_w * (chi_n - chi_p))

    vals_p = {}
    vals_m = {}
    total_p = mp.mpf(0)
    total_m = mp.mpf(0)
    for lam in blocks:
        vals_p[lam] = mp.mpf(str(delta_tr_sym[lam].subs(q_sym, q_p).evalf(dps)))
        vals_m[lam] = mp.mpf(str(delta_tr_sym[lam].subs(q_sym, q_m).evalf(dps)))
        total_p += vals_p[lam]
        total_m += vals_m[lam]

    print(f"Total at q_p: {total_p}")
    print(f"Total at q_m: {total_m}")

    print("\nFractions w_lambda = Delta tr_lambda / Total:")
    w_p = {lam: vals_p[lam] / total_p for lam in blocks}
    w_m = {lam: vals_m[lam] / total_m for lam in blocks}
    zero_weight_blocks = [str(lam) for lam in blocks if w_p[lam] == 0]

    for lam in blocks:
        print(f"  {lam}: w_p = {w_p[lam]}, w_m = {w_m[lam]}")
        print(f"        diff = {w_m[lam] - w_p[lam]}")

    print("\nIf c_3_eff = sum_lambda w_lambda * c_3_lambda")

    builder = WitnessBuilder(
        "qbeta-multiblock-ck-lambda-probe",
        engine="python+mpmath",
    )
    builder.set_description("Test non-uniform per-λ c_k_λ ansatz vs empirical Q_β / Q_0")

    ansatze = [
        (
            "triv=c3, sign=c3, std=0",
            {
                (3,): _safe_target_div(C3_TARGET, w_p[(3,)] + w_p[(1, 1, 1)]),
                (1, 1, 1): _safe_target_div(C3_TARGET, w_p[(3,)] + w_p[(1, 1, 1)]),
                (2, 1): mp.mpf(0),
            },
        ),
        (
            "std only",
            {
                (2, 1): _safe_target_div(C3_TARGET, w_p[(2, 1)]),
                (3,): mp.mpf(0),
                (1, 1, 1): mp.mpf(0),
            },
        ),
        (
            "1-dim only",
            {
                (3,): _safe_target_div(C3_TARGET, w_p[(3,)]),
                (1, 1, 1): _safe_target_div(C3_TARGET, w_p[(1, 1, 1)]),
                (2, 1): mp.mpf(0),
            },
        ),
    ]

    results = []
    c3_eff_p_vals = []
    for name, c3_dict in ansatze:
        c3_eff_p = mp.fsum(w_p[lam] * c3_dict[lam] for lam in blocks)
        c3_eff_m = mp.fsum(w_m[lam] * c3_dict[lam] for lam in blocks)
        swing = abs(c3_eff_m - c3_eff_p)
        c3_eff_p_vals.append(c3_eff_p)

        print(f"\nAnsatz: {name}")
        print(f"  c3_eff(q_p) = {c3_eff_p}")
        print(f"  c3_eff(q_m) = {c3_eff_m}")
        print(f"  swing       = {swing}")

        results.append({
            "name": name,
            "c3_eff_qp": fmt(c3_eff_p),
            "c3_eff_qm": fmt(c3_eff_m),
            "swing": fmt(swing),
        })

    builder.add_data("Q_beta_N2_MeV", fmt(Q_N2))
    builder.add_data("c3_target_proton", fmt(C3_TARGET))
    builder.add_data("zero_weight_blocks", zero_weight_blocks)
    builder.add_data("fractions_qp", {str(k): fmt(v) for k, v in w_p.items()})
    builder.add_data("fractions_qm", {str(k): fmt(v) for k, v in w_m.items()})
    builder.add_data("ansatze", results)

    builder.add_assertion(
        "weights_sum_to_one_qp",
        computed=abs(mp.fsum(w_p.values()) - 1),
        expected=mp.mpf(0),
        tolerance=mp.mpf("1e-50"),
        source="Partition of unity: sum_lambda w_lambda(q_p) == 1.",
    )
    builder.add_assertion(
        "weights_sum_to_one_qm",
        computed=abs(mp.fsum(w_m.values()) - 1),
        expected=mp.mpf(0),
        tolerance=mp.mpf("1e-50"),
        source="Partition of unity: sum_lambda w_lambda(q_m) == 1.",
    )
    builder.add_assertion(
        "sign_block_zero_under_convention_d",
        computed=abs(w_p[(1, 1, 1)]),
        expected=mp.mpf(0),
        tolerance=mp.mpf(0),
        source="Under SU_q(2) trace convention D (z = q^3/(q^2+1), row cap ell(lambda) <= 2), y_{(1,1,1)} == 0 identically.",
    )
    max_target_err = max(abs(val - C3_TARGET) for val in c3_eff_p_vals)
    builder.add_assertion(
        "ansatze_reproduce_c3_target_at_qp",
        computed=max_target_err,
        expected=mp.mpf(0),
        tolerance=mp.mpf("1e-50"),
        source="Each supported per-lambda ansatz reproduces C3_TARGET at q_p.",
    )
    builder.add_caveat(
        "Under trace convention D (z = q^3/(q^2 + 1), owner ruling qou-wgta item 3), "
        "y_{(1,1,1)} == 0 identically (SU_q(2) row cap ell(lambda) <= 2), so the (1,1,1) "
        "sign block carries zero weight and '1-dim only' is supported solely on (3,)."
    )
    builder.add_caveat(
        "C3_TARGET is computed via qbeta_utils.c3_proton_extracted(80) (convention-C "
        "extraction against CODATA-2022 Q_BETA_MEV, pending convention-D ladder "
        "re-derivation in qou-cds1)."
    )

    builder.save(extra={
        "q0Anchor": "comparison",
        "q0Values": {
            "proton": mp.nstr(q_p, 50),
            "muon": mp.nstr(q_m, 50),
        },
        "q0AnchorReason": (
            "Explicit proton-vs-muon comparison (exception E1): computes per-block "
            "Markov trace fractions w_lambda and effective c_3 anchor swing between "
            "q_proton and q_muon."
        ),
    })
    print("✓ Witness: qbeta-multiblock-ck-lambda-probe.witness.json")


if __name__ == "__main__":
    main()
