#!/usr/bin/env python3
"""Scores of the production arm with the better of the two fillings for A <= 16 (diagnostic, not wired).

See PREREGISTRATION.md. Usage: better_filling_score_probe.py {own|150} OUT.json
"""
from __future__ import annotations

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "own_mass_pairing"))
import own_mass_pairing_probe as own  # noqa: E402

_base = own.patched


def patched(mode: str) -> str:
    src = _base(mode)
    table = ("        poly_reg2_zm[av_r] = precompute_incident_star_polynomials(\n"
             "            comp_r, stars_r, sh_zm_dict, b_pair, b_like, w_face, w_tet, w_hinge\n        )\n")
    other = table.replace("poly_reg2_zm[av_r]", "poly_other[av_r]").replace("stars_r,", "stars_r[::-1],")
    src = own.once(src, table, table + other)
    src = own.once(src, "    poly_reg2_zm: dict[int, list] = {}\n",
                   "    poly_reg2_zm: dict[int, list] = {}\n    poly_other: dict[int, list] = {}\n"
                   "    def better(a_key, z_at):\n"
                   "        return max(eval_poly_continuous(t[a_key], z_at) for t in (poly_reg2_zm, poly_other))\n")
    src = own.once(src, "eval_poly_continuous(poly_reg2_zm[12], yp * mp.mpf(12))", "better(12, yp * mp.mpf(12))")
    src = own.once(src, "eval_poly_continuous(\n                poly_reg2_zm[16], yp * mp.mpf(16)\n            )",
                   "better(16, yp * mp.mpf(16))")
    return own.once(src, "eval_poly_continuous(poly_reg2_zm[a_val], mp.mpf(zl))", "better(a_val, mp.mpf(zl))")


own.patched = patched
if __name__ == "__main__":
    raise SystemExit(own.main())
