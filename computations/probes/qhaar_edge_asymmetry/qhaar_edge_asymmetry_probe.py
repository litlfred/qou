"""q-Haar average of the edge weight vs the asymmetry A-law (preregistered, #14127, bean qou-o16c).

Preregistration: PREREGISTRATION.md beside this file (committed before this script).

E1: two-nucleon channel split with triplet weight d (classical 3, q-Haar [3]_q0):
    d V10 = (d+1) w_pn - w_like,  V01 = w_like,  d Delta = (d+1)(w_pn - w_like).
E2: the like/pn weights recomputed from the corpus 6-strand path model with total-spin
    sector weight (a) 1 per path (current), (b) j+1 (classical magnetic count),
    (c) [j+1]_q0 (q-Haar invariant state, the quantum dimension).

The E2 variants reuse the corpus function `_k2_slot1_balls` verbatim; only the three
sector-weight lambdas are rewritten (each substitution is asserted to happen once).
Exact (owner 2026-12-18, "exact where possible"): q0 is read as the exact rational it is, [3]_q0
and the E1 ratio are exact rationals, ln q0 and the E2 sector sums are certified Arb balls
(closed-form cuts), the comparison inputs are the exact rationals their decimal strings print,
and every pass/fail test is decided on exact rationals or on balls whose cuts separate. Printing
rounds an exact midpoint; nothing is decided on a rounded value. No float, no mpmath arithmetic.
"""
from __future__ import annotations

import inspect
import json
import os
import sys
import textwrap
from pathlib import Path

os.environ.setdefault("QOU_COMPUTE_DPS", "60")
HERE = Path(__file__).resolve().parent
REPO = HERE.parents[2]
for _rel in ("tools/qou-substrate/python", "schemas/witness-schema/python",
             "computations/substrate", "computations/probes", "computations/nuclear", "computations"):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

from fractions import Fraction  # noqa: E402

from flint import arb, ctx  # noqa: E402

import tetrahedral_3d_simplicial_binding as tb  # noqa: E402
from exact_print import ball, ball_lt, frac, interval, nstr  # noqa: E402
from q_parameter import q_at  # noqa: E402
from qou_substrate.constants import M_E_MEV_STR  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # mpf-safe json default (qou-rlqb)

DPS = 40

SRC = textwrap.dedent(inspect.getsource(tb._k2_slot1_balls))
OLD = {
    "w0": "weight_w0 = lambda j: one if (j >= 0 and j % 2 == 0) else zero",
    "w1": "weight_w1 = lambda j: one if (j >= 1 and (j - 1) % 2 == 0) else zero",
    "w2": "weight_w2 = lambda j: one if (j >= 2 and (j - 2) % 2 == 0) else zero",
}
COND = {"w0": "(j >= 0 and j % 2 == 0)", "w1": "(j >= 1 and (j - 1) % 2 == 0)", "w2": "(j >= 2 and (j - 2) % 2 == 0)"}


def variant(mult: str):
    """mult: expression in j giving the sector multiplier ('one', 'arb(j + 1)', 'qint(j + 1)')."""
    src = SRC.replace("def _k2_slot1_balls(", f"def _k2_variant_{abs(hash(mult))}(")
    for k, line in OLD.items():
        assert src.count(line) == 1, k
        src = src.replace(line, f"weight_{k} = lambda j: ({mult}) if {COND[k]} else zero")
    ns = dict(vars(tb))
    exec(compile(src, "<variant>", "exec"), ns)  # noqa: S102 (corpus source, three asserted edits)
    return ns[[n for n in ns if n.startswith("_k2_variant_")][-1]]


def main() -> None:
    from qou_substrate.exact import _bits, to_fraction
    qf = to_fraction(q_at(DPS + 20))          # q0 as the exact rational it is
    with ctx.workprec(_bits(DPS) + 256):
        q = ball(qf)
        lam = q.log()                          # certified cut of ln q0
        qn = lambda m: (qf**m - qf**(-m)) / (qf - 1 / qf)  # noqa: E731  exact [m]_q0
        d_q = qn(3)

        # E1 (exact rational ratio; the series is a ball through ln q0)
        e1_ratio = 3 * (d_q + 1) / (4 * d_q)
        e1_series = 1 - lam**2 / 3

        # E2 (corpus balls, certified)
        m_e = frac(M_E_MEV_STR)
        q_m1_lin = (1 + qf) / ((1 - 1 / qf) ** 3)
        cur = tb._k2_slot1_balls(qf)
        out = {}
        for name, mult in (("a_per_path", "one"), ("b_classical_j_plus_1", "arb(j + 1)"),
                           ("c_qhaar_qdim", "qint(j + 1)")):
            r = variant(mult)(qf)
            rho = r["w_like_over_pn"]
            b_pair = ball(m_e * q_m1_lin) * r["b1_k2_markov"]
            kw_cl = 8 * b_pair * (1 - rho)                                # classical E1 factor 4/3, z = 12
            kw_q = ball(6 * (d_q + 1) / d_q) * b_pair * (1 - rho)        # q-Haar E1 factor ([3]+1)/[3]
            out[name] = {"rho": rho, "kappa_W_E1_classical": kw_cl, "kappa_W_E1_qHaar": kw_q}
        # reproduce: the per-path variant is the corpus function, cut for cut
        lo, hi = interval(out["a_per_path"]["rho"] - cur["w_like_over_pn"])
        assert max(abs(lo), abs(hi)) < Fraction(1, 10 ** (DPS - 5)), "reproduce"

        base = out["a_per_path"]["kappa_W_E1_classical"]
        vals = [v[k] for v in out.values() for k in ("kappa_W_E1_classical", "kappa_W_E1_qHaar")]
        best = vals[0]
        for v in vals[1:]:
            if ball_lt(abs(best), abs(v)):
                best = v
        best = abs(best)
        demand = [frac(x) for x in ("85.4", "80.2", "55.0", "32.3")]  # #13724, comparison only
        spread = max(demand) / min(demand)  # a per-edge constant c leaves max(g/c)/min(g/c) unchanged

        res = {
            "q0_rational": f"{qf.numerator}/{qf.denominator}",
            "lambda": nstr(lam, 30), "qdim3": nstr(d_q, 30),
            "P1_E1_ratio": nstr(e1_ratio, 30), "P1_series_1_minus_lam2_over_3": nstr(e1_series, 30),
            "P1_percent": nstr(100 * (e1_ratio - 1), 8),
            "E2": {k: {kk: nstr(vv, 25) for kk, vv in v.items()} for k, v in out.items()},
            "P2_spread_unchanged": nstr(spread, 6),
            "P3_max_kappa_over_base": nstr(best / base, 12),
            "P3_pass_bar": 5,
        }
        res["P1_pass"] = bool(ball_lt(abs(ball(e1_ratio) - e1_series), lam**4) and e1_ratio < 1)
        res["P2_pass"] = bool(spread <= frac("1.3"))
        res["P3_pass"] = not ball_lt(best / base, ball(5))     # best/base >= 5
        res["attack3_pass"] = res["P2_pass"] and res["P3_pass"]
    (HERE / "result.json").write_text(json.dumps(res, indent=2, default=_mpf_strict_json_default) + "\n")
    print(json.dumps(res, indent=2, default=_mpf_strict_json_default))


if __name__ == "__main__":
    main()
