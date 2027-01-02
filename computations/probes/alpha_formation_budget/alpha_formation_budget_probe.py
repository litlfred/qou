#!/usr/bin/env python3
"""Where the missing powers of ten in the 212Po alpha formation probability go (bean qou-o6v0).

Rule and predictions: PREREGISTRATION.md (committed first). Exact arithmetic (sympy) apart from the
logarithms and the tail, which come from the stored witness of `alpha_formation_amplitude`. The needed
S is a comparison only; nothing is fitted.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[2]
for _p in (_ROOT / "tools" / "qou-substrate" / "python", _HERE.parent / "alpha_formation_amplitude"):
    sys.path.insert(0, str(_p))

import sympy as sp  # noqa: E402
from alpha_formation_amplitude_probe import project_rel0s  # noqa: E402
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # noqa: E402

DIGITS = 12


def dex(x) -> sp.Float:
    return sp.log(x, 10).evalf(30)


def brackets(shell: int) -> dict[int, sp.Rational]:
    """Orbit l -> squared bracket of the L = 0, S = 0 pair (n l)^2 onto relative 0s."""
    out = {}
    for l in range(shell % 2, shell + 1, 2):
        n = (shell - l) // 2
        br, norm2 = project_rel0s(n, n, l, shell)
        assert sp.simplify(br**2 - norm2) == 0
        out[l] = sp.nsimplify(sp.simplify(br**2))
        assert out[l].is_Rational
    return out


def levels(shell: int, closed_intruder: bool) -> list[tuple[int, sp.Rational]]:
    """(l, j) of the shell; the highest j is dropped when the heavy core already fills it."""
    out = []
    for l in range(shell % 2, shell + 1, 2):
        for j in (l + sp.Rational(1, 2), l - sp.Rational(1, 2)):
            if j > 0 and not (closed_intruder and l == shell and j > l):
                out.append((l, j))
    return out


def singlet(l: int, j) -> sp.Rational:
    """Squared L = 0, S = 0 share of (l 1/2)j^2 with J = 0."""
    return (2 * j + 1) / (2 * (2 * l + 1))


def main() -> int:
    old = json.loads((_HERE.parent / "alpha_formation_amplitude"
                      / "alpha-formation-amplitude.witness.json").read_text())
    c2 = sp.Rational(old["exact"]["c2"])
    b_alpha2 = sp.nsimplify(old["exact"]["TM_alpha"]) ** 2
    s_req = sp.Rational(old["data"]["S_req_212Po"])
    s_th = sp.Rational(old["data"]["S_th_wigner"])

    mu = sp.factorial(22) / (sp.factorial(5) ** 2 * sp.factorial(6) ** 2 * sp.Integer(4) ** 22)
    bp, bn = brackets(5), brackets(6)
    pp, pn = sum(bp.values()), sum(bn.values())
    ceiling = pp * pn * b_alpha2

    def open_ceiling(b, shell):
        return sum(singlet(l, j) * b[l] for l, j in levels(shell, True))

    def degenerate(b, shell):
        lv = levels(shell, True)
        cap = sum(2 * j + 1 for _, j in lv)
        return sum(sp.sqrt((2 * j + 1) / cap * singlet(l, j) * b[l]) for l, j in lv) ** 2

    ceiling_open = open_ceiling(bp, 5) * open_ceiling(bn, 6) * b_alpha2
    paired = degenerate(bp, 5) * degenerate(bn, 6) * b_alpha2
    single = singlet(5, sp.Rational(9, 2)) * bp[5] * singlet(4, sp.Rational(9, 2)) * bn[4] * b_alpha2

    exact = {"mu_22": str(mu), "proton_brackets2": {str(k): str(v) for k, v in bp.items()},
             "neutron_brackets2": {str(k): str(v) for k, v in bn.items()}, "P_p": str(pp), "P_n": str(pn),
             "pair_ceiling": str(ceiling), "ceiling_over_mu": str(ceiling / mu),
             "ceiling_open_over_mu": str(ceiling_open / mu)}
    budget = {
        "norm": -dex(mu),
        "proton_neutron_correlation_at_most": dex(mu / ceiling),
        "closed_intruder_orbits": dex(ceiling / ceiling_open),
        "level_spacing_at_most": dex(ceiling_open / paired),
        "pairing_over_the_shell": dex(paired / c2),
        "tail": dex(c2 / s_th),
        "needed_S_below_one": dex(s_req),
    }
    total = dex(s_req / s_th)
    assert abs(sum(budget.values()) - total) < sp.Rational(1, 10**20)
    assert single == c2
    data = {"total_gap_dex": sp.N(total, DIGITS), "ceiling_over_mu": sp.N(ceiling / mu, DIGITS),
            "ceiling_open_over_mu": sp.N(ceiling_open / mu, DIGITS),
            "degenerate_pairing_over_mu": sp.N(paired / mu, DIGITS),
            "single_configuration_over_mu": sp.N(c2 / mu, DIGITS)}
    checks = {
        "B1_brackets_match_the_norm_theorem": pp == sp.binomial(10, 5) / sp.Integer(2) ** 10
        and pn == sp.binomial(12, 6) / sp.Integer(2) ** 12,
        "B2_old_value_below_mu_and_ceiling": c2 < mu and c2 < ceiling,
        "B3_norm_worth_2.07_dex": abs(budget["norm"] - sp.Rational(207, 100)) < sp.Rational(1, 200),
        "B4_ceiling_over_mu_in_0.1_0.25": sp.Rational(1, 10) < ceiling / mu < sp.Rational(1, 4),
        "B5_degenerate_pairing_above_2_dex": budget["pairing_over_the_shell"] > 2,
    }
    out = {"id": "alpha-formation-budget-212Po", "bean": "qou-o6v0", "prereg": "PREREGISTRATION.md",
           "exact": exact, "budget_dex": {k: str(sp.N(v, DIGITS)) for k, v in budget.items()},
           "data": {k: str(v) for k, v in data.items()}, "checks": {k: bool(v) for k, v in checks.items()}}
    (_HERE / "alpha-formation-budget.witness.json").write_text(
        json.dumps(_WB.stamp_staleness_metadata(q0_stamped(out, "proton"), script_path=__file__, engine="sympy", q0_anchor="proton"), indent=1) + "\n", encoding="utf-8")
    print(json.dumps(out, indent=1))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
