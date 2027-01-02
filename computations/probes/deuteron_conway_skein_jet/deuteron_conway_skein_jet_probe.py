#!/usr/bin/env python3
"""Deuteron bar-even gap h^2 as an exact skein jet (forward, no fit).

Lean: QOU/MassTheory/DeuteronConwaySkeinJet.lean (sorry-free, no R).
Audit: docs/audits/2026-12-04-deuteron-h2-conway-skein-jet.md

The counit skein sigma - sigma^{-1} = h, h = q - q^{-1}, resolves the deuteron channel word
sigma^3 as h*1 + (1 + h^2)*sigma. The one-crossing coefficient is the trefoil Conway polynomial
nabla_3(h) = 1 + h^2 = q^2 - 1 + q^{-2}: g2 = 1 exactly, no higher terms.

This probe (1) checks the skein identities symbolically, (2) evaluates the two readings
E+ * nabla_3(h) (counit skein, fixed colour) and E+ / nabla_3(h) (Melvin-Morton-Rozansky
large-colour form) forward against AME. AME appears only in the comparison column.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
import sympy as sp
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default, WitnessBuilder as _WB
from qou_substrate.witness import q0_stamped  # noqa: E402

_HERE = Path(__file__).resolve().parent
_COMP = _HERE.parent.parent
for _p in (str(_COMP), str(_COMP / "substrate")):
    if _p not in sys.path:
        sys.path.insert(0, _p)

from substrate.q_parameter import Q_50_DIGIT_STR  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402

set_compute_dps(50)
AME_D_MEV = mp.mpf("2.2245662")  # comparison only (AME2020 deuteron binding)


def symbolic_checks() -> dict:
    q, s, z = sp.symbols("q s z")
    h = q - 1 / q
    # Hecke: s^2 = h s + 1  =>  s^3 = h + (1 + h^2) s
    cube = sp.rem(sp.expand(s**3 - h - (1 + h**2) * s), sp.expand(s**2 - h * s - 1), s)
    # Conway T(2,n)
    nab = [sp.Integer(0), sp.Integer(1)]
    for n in range(2, 8):
        nab.append(sp.expand(nab[n - 2] + z * nab[n - 1]))
    parity = all(sp.expand(nab[n].subs(z, -z) - (-1) ** (n + 1) * nab[n]) == 0 for n in range(8))
    alex = sp.simplify(1 + h**2 - (q**2 - 1 + q**-2))
    return {
        "hecke_cube_remainder_zero": sp.simplify(cube) == 0,
        "conway_T2_3": str(nab[3]),
        "conway_T2_n": [str(p) for p in nab],
        "conway_parity": parity,
        "one_plus_h2_is_balanced_alexander": alex == 0,
    }


def main() -> int:
    sym = symbolic_checks()
    q = mp.mpf(Q_50_DIGIT_STR)
    me = mp.mpf(str(M_E_MEV))

    def qi(n):
        return (q**n - q**-n) / (q - 1 / q)

    h = q - 1 / q
    e_plus = me * qi(3) * qi(4) / 3
    e_rot = e_plus * 2 / (1 + q)
    nab3 = 1 + h**2
    rows = {
        "E_rot (first-order tier)": e_rot,
        "E+ (bar-even projection)": e_plus,
        "E+ * nabla3(h) (counit skein, derived g2=1)": e_plus * nab3,
        "E+ / nabla3(h) (MMR large-colour alternative)": e_plus / nab3,
    }
    out = {
        "computation": "deuteron-conway-skein-jet",
        "q0": Q_50_DIGIT_STR,
        "symbolic": sym,
        "h2": mp.nstr(h**2, 15),
        "nabla3_at_h": mp.nstr(nab3, 15),
        "rows_MeV": {k: mp.nstr(v, 12) for k, v in rows.items()},
        "rows_err_pct_vs_AME": {k: mp.nstr(100 * (v / AME_D_MEV - 1), 6) for k, v in rows.items()},
        "g2_derived": 1,
        "g2_measured_4158": mp.nstr((AME_D_MEV / e_plus - 1) / h**2, 8),
        "remainder_beyond_h2": "0 (nabla3 is a polynomial; skein recursion terminates)",
        "no_fit": True,
        "auditOnly": True,
    }
    assert sym["hecke_cube_remainder_zero"] and sym["conway_parity"]
    assert sym["one_plus_h2_is_balanced_alexander"] and sym["conway_T2_3"] == "z**2 + 1"
    path = _HERE / "deuteron-conway-skein-jet.witness.json"
    path.write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped(out, "proton"), script_path=__file__, engine="mpmath", q0_anchor="proton"), indent=2, ensure_ascii=False, default=_mpf_json_default) + "\n")
    for k, v in rows.items():
        print(f"{k:50s} {mp.nstr(v, 10):>14s} MeV  {mp.nstr(100*(v/AME_D_MEV-1), 5):>9s} %")
    print("witness ->", path)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
