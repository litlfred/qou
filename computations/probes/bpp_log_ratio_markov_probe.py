#!/usr/bin/env python3
"""The pp bond in log-ratio form is exactly A-independent and ordering-independent.

Work item `qou-gcmn`; owner choice "C" (2026-12-15): restate the EM-linking
kappa on a per-pair unit that does not depend on the intra-nucleon ordering.

On the pure-proton chain (Z = A, N = 0) let S_off and S_on be the Schur-Weyl
sums Sum_lambda y_lambda chi^lambda(beta) of the atomic word without and with
its A - 1 inter-nucleon connectors (the construction of
`bpp_higher_a_sparse_probe.py`, unchanged). This probe checks

    S_off / S_on = z^{-(A-1)},    z = q^3 / (q^2 + 1),

for A = 2, 3, 4 and for both intra-nucleon orderings ("borromean", the ruled
one, and "grouped"). Consequence: the log-ratio bond
E0 * ln(S_off/S_on) / (A - 1) = -E0 ln z is the same for every A and either
ordering, and equals the chain bond of `bpp_a_dependence_bound_probe.py`
(retired to fsh-guts 2026-12-24).

Why (cited, not derived here): Sum_lambda y_lambda chi^lambda is the Ocneanu
Markov trace, and each connector closes two blocks by one crossing, a connected
sum, under which the trace picks up exactly one factor z (Jones 1987, Ann. of
Math. 126; Markov property tr(x sigma_n) = z tr(x)). The difference bond
E0 (S_off - S_on)/(A - 1) = E0 S_off (1 - z^{A-1})/(A - 1) inherits the A- and
ordering-dependence of the absolute trace S_off, which is the whole of the
B_pp "decline".

Scope (a). Confirmation of a cited identity, so no hypothesis is preregistered
(the values were seen while tracing issue #14922). No fit, no extrapolation; no
measured value enters any Lean statement.
"""
from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

_HERE = Path(__file__).resolve().parent
_COMP = _HERE.parent
for _p in (str(_COMP), str(_COMP / "hecke"), str(_COMP / "habiro"),
           str(_COMP / "substrate")):
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge as _bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402

from _precision import set_compute_dps  # noqa: E402
from canonical_braid_crossings import atom_canonical_crossings  # noqa: E402
from wedderburn_jones_markov import y_lambda_at  # noqa: E402
from q_parameter import Q_MP  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

set_compute_dps(30)

_spec = importlib.util.spec_from_file_location(
    "_cw", str(_HERE / "colour_weighting_across_mixed_nuclei_probe.py"))
_cw = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(_cw)

A_LIST = (2, 3, 4)
ORDERS = ("borromean", "grouped")


def main() -> int:
    q = Q_MP
    h = q - 1 / q
    z = q**3 / (q**2 + 1)
    E0 = mp.mpf(str(M_E_MEV)) / (q * (q - 1))
    d_blind = _cw.d_for_ctype("averaged", h)
    chain_bond = -E0 * mp.log(z)

    wb = WitnessBuilder("bpp-log-ratio-markov", engine="mpmath")
    wb.set_description(
        "qou-gcmn, owner choice C: on pure-proton chains S_off/S_on = z^-(A-1) "
        "(z = q^3/(q^2+1)) for A = 2,3,4 under both intra-nucleon orderings, so "
        "the log-ratio pp bond -E0 ln z is A- and ordering-independent and equals "
        "the chain bond. Cited mechanism: Markov property of the Ocneanu trace "
        "(Jones 1987). Scope (a).")
    rows = []
    print(f"  z = {mp.nstr(z, 20)}   -E0 ln z = {mp.nstr(chain_bond, 15)} MeV\n")
    for A in A_LIST:
        cr = atom_canonical_crossings(A, 0, include_inter=True)
        n = max(g for g, _ in cr) + 2
        yt = y_lambda_at(n, q)
        cache = _cw.build_sparse_cache(q, yt, n)
        for order in ORDERS:
            s_on = _cw.schur_weyl_sum(q, atom_canonical_crossings(
                A, 0, include_inter=True, intra_order=order), yt, cache, d_blind)[0]
            s_off = _cw.schur_weyl_sum(q, atom_canonical_crossings(
                A, 0, include_inter=False, intra_order=order), yt, cache, d_blind)[0]
            ratio = s_off / s_on
            expected = z ** (-(A - 1))
            bond = E0 * mp.log(ratio) / (A - 1)
            diff_bond = E0 * (s_off - s_on) / (A - 1)
            print(f"  A={A} {order:9s} S_off/S_on={mp.nstr(ratio, 20)}  "
                  f"log-ratio bond={mp.nstr(bond, 15)}  difference bond="
                  f"{mp.nstr(diff_bond, 12)}")
            rows.append({"A": A, "intra_order": order,
                         "S_off": mp.nstr(s_off, 25), "S_on": mp.nstr(s_on, 25),
                         "ratio": mp.nstr(ratio, 25),
                         "log_ratio_bond_MeV": mp.nstr(bond, 25),
                         "difference_bond_MeV": mp.nstr(diff_bond, 25)})
            wb.add_assertion(
                name=f"ratio_is_z_power_A{A}_{order}",
                computed=ratio, expected=expected, tolerance=1e-20,
                source=(f"S_off/S_on = z^-(A-1) at A={A}, intra_order={order}: "
                        f"each connector contributes one Markov factor z."))
    wb.add_data("z", mp.nstr(z, 30))
    wb.add_data("chain_bond_MeV", mp.nstr(chain_bond, 25))
    wb.add_data("rows", rows)
    import q_parameter as _qp  # the anchor Q_MP was resolved under
    _a = "muon" if _qp._anchor in ("ideal", "muon") else "proton"
    out = wb.save({"q0Anchor": _a, "q0Value": mp.nstr(Q_MP, 50, strip_zeros=False),
                   "q0AnchorReason": "evaluates at q_parameter.Q_MP"})
    print(f"\n  witness: {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
