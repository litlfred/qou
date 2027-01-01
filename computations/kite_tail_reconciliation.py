#!/usr/bin/env python3
"""
kite_tail_reconciliation.py — the kite tail of the canonical Markov trace
under convention D.

Checks the denominator shape stated in ``prop:full-pole-structure-mass-trace``:
for a closed braid word on n strands, with u = q^(1/2) and Markov parameter
z = q^3/(q^2+1) (convention D),

    tr_M(u^2) = N(u) / D(u),   D(u) = c · u^e · (u^4 + 1)^(n-1),   e >= 0,

where c is a positive integer. For the atom words n = 3A, so the kite power
is 3A - 1. The check runs on the un-reduced form (``sp.together``). The
reduced form (``sp.cancel``) is recorded as data: a common (u^4+1) factor
cancels for some atoms and not others, and the reduced power is not
asserted.

Rescoped to convention D on owner decision 2026-12-19 (bean qou-bb0i). The
earlier version tested convention-C objects: the kite factor (u^2+1), and
PR #545's 2^(2A+1)·u^shift·(1+u^2)^(3A-1). These cannot hold after the
2026-08-09 C -> D switch or the 2026-06-01 colour-weighted p-n letter.
Diagnosis: docs/audits/2026-12-19-kite-tail-drift-two-owner-rulings.md.

Run:
    python3 computations/kite_tail_reconciliation.py
"""
from __future__ import annotations

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import sys
import time
from pathlib import Path

import sympy as sp

HERE = Path(__file__).resolve().parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

from term6_residues_at_roots import tr_M_atomic, lift_q_to_u  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

q_sym = sp.Symbol("q", positive=True)
u_sym = sp.Symbol("u", positive=True)
KITE_FACTOR = u_sym ** 4 + 1  # (q^2+1): one factor per Markov peel under convention D


def factorise_both_forms(Z: int, N: int):
    """Factor the canonical tr_M(u^2) of the (Z, N) atom word in the
    un-reduced (``sp.together``) and reduced (``sp.cancel``) forms.

    For each form, returns the factored numerator and denominator, the
    u-exponent e, the kite power (exponent of u^4+1), and the residual left
    after stripping u^e and the kite power. The content block's shape holds
    when that residual is a positive integer.
    """
    tr_q = tr_M_atomic(Z, N)
    tr_u_lifted = lift_q_to_u(tr_q, q_sym, u_sym)

    out = {}
    for label, expr in [("together_un_reduced", sp.together(tr_u_lifted)),
                        ("cancel_reduced", sp.cancel(tr_u_lifted))]:
        n, d = sp.fraction(expr)
        d_factored = sp.factor(d)
        powers = d_factored.as_powers_dict()
        kite_power = int(powers.get(KITE_FACTOR, 0))
        tail_exponent = int(powers.get(u_sym, 0))
        residual = sp.cancel(d_factored / KITE_FACTOR ** kite_power
                             / u_sym ** tail_exponent)
        out[label] = {
            "numerator_factored": str(sp.factor(n)),
            "denominator_factored": str(d_factored),
            "tail_exponent_observed": tail_exponent,
            "kite_power_observed": kite_power,
            "prefactor_residual": str(residual),
            "prefactor_is_positive_integer": bool(residual.is_Integer
                                                  and residual > 0),
        }
    return out


def main() -> int:
    print("=" * 72)
    print(" Kite tail under convention D: D(u) = c·u^e·(u^4+1)^(3A-1)")
    print("=" * 72)

    w = WitnessBuilder("kite-tail-reconciliation", engine="sympy")
    w.set_description(
        "Convention-D kite tail of the canonical Markov trace of the atom "
        "words (p, n, d). Checks prop:full-pole-structure-mass-trace's "
        "denominator shape D(u) = c·u^e·(u^4+1)^(n-1), n = 3A, on the "
        "un-reduced sp.together form. The reduced sp.cancel form is "
        "recorded as data only. Rescoped from the convention-C PR #545/#546 "
        "reconciliation on owner decision 2026-12-19 (bean qou-bb0i)."
    )
    w.set_audit_only("docs/audits/2026-12-19-kite-tail-drift-two-owner-rulings.md")
    w.set_content_block("prop:full-pole-structure-mass-trace")

    results = {}
    for label, Z, N in [("proton", 1, 0), ("neutron", 0, 1), ("deuteron", 1, 1)]:
        A = Z + N
        t0 = time.time()
        forms = factorise_both_forms(Z, N)
        un, cl = forms["together_un_reduced"], forms["cancel_reduced"]
        print(f"--- {label} (Z={Z}, N={N}, A={A})  [{time.time() - t0:.1f}s]")
        print(f"  together: den={un['denominator_factored']}  "
              f"kite={un['kite_power_observed']} (expect {3 * A - 1})")
        print(f"  cancel:   den={cl['denominator_factored']}  "
              f"kite={cl['kite_power_observed']}")
        w.add_assertion(
            name=f"kite_power_equals_3A_minus_1[{label}]",
            computed=un["kite_power_observed"],
            expected=3 * A - 1,
            source="prop:full-pole-structure-mass-trace",
        )
        w.add_assertion(
            name=f"denominator_is_c_u_e_kite[{label}]",
            computed=un["prefactor_is_positive_integer"],
            expected=True,
            source="prop:full-pole-structure-mass-trace",
        )
        results[label] = forms

    w.add_data("results", results)
    w.add_data("convention", "D: z = q^3/(q^2+1); p-n letter bring_color_weighted")
    w.save({
        "q0Anchor": "independent",
        "q0AnchorReason": (
            "exact symbolic sympy factorisation of convention-D Markov trace "
            "denominator in formal u=q^(1/2); no substrate q0 read"
        ),
    })
    return 0


if __name__ == "__main__":
    sys.exit(main())
