#!/usr/bin/env python3
"""C5.4 runner (issue 14736): certified CORRECTED H2+ levels N = 0, 1, 2; v = 0, 1, 2 and the observables.
Usage: certify_c54.py N  (one rotational level per process; resumable via c54-levels.json), then with no
argument to write the witness. The model and the proofs are in certify_c54_levels.py.
"""
from __future__ import annotations

import fcntl
import json
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-3f7a)
import sys
import time
from fractions import Fraction as F
from pathlib import Path

import mpmath as mp
from qou_substrate.precision import set_compute_dps

set_compute_dps()

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import certify_c54_levels as L  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

CACHE = HERE / "c54-levels.json"
WIT = HERE / "h2plus-certified-c54.witness.json"
INP = json.loads((HERE / "h2plus-inputs.json").read_text())


def mpq(x):
    return mp.mpf(x.numerator) / x.denominator


def assemble():
    tab = json.loads(CACHE.read_text())
    c3 = json.loads((HERE / "c3-levels.json").read_text())
    two_ry = F(INP["two_rydberg_cm"]["value"])

    def lv(t, N, v):
        return F(t[str(N)]["lo"][v]), F(t[str(N)]["up"][v])

    def diff(t, a, b):
        (alo, ahi), (blo, bhi) = lv(t, *a), lv(t, *b)
        return alo - bhi, ahi - blo

    def cm(iv):
        lo, hi = iv
        return [mp.nstr(mpq(lo * two_ry), 12), mp.nstr(mpq(hi * two_ry), 12), mp.nstr(mpq((hi - lo) * two_ry), 3)]
    pairs = {"dG12": ((0, 1), (0, 0)), "G2mG0": ((0, 2), (0, 0)), "N1": ((1, 0), (0, 0)), "N2": ((2, 0), (0, 0))}
    obs = {k: cm(diff(tab, *p)) for k, p in pairs.items()}
    bo = {k: cm(diff(c3, *p)) for k, p in pairs.items()}
    probe = json.loads((HERE / "h2plus-relativistic.witness.json").read_text())["after_rel_cm"]
    inside = {k: mp.mpf(obs[k][0]) <= mp.mpf(probe[k]) <= mp.mpf(obs[k][1]) for k in pairs}
    meas = mp.mpf(INP["measured_fundamental_cm"]["value"])
    out = {"computation": "h2plus-certified-c54", "issue": 14736, "arithmetic": "exact rationals",
           "model": "BO + adiabatic + nonadiabatic R-dependent masses (W_par, W_perp) + one-electron alpha^2 "
                    "(mass-velocity, Darwin), corrections on R in [3/5, 61/10] (the whole C3 window); not included: QED (alpha^3), "
                    "relativistic recoil, the second-order nonadiabatic potential",
           "theorem": "bounds on the eigenvalues of H_w, whose corrections are DEFINED to act on the C3 window [3/5, 61/10] only",
           "H_cut": "proved (issue 16411): switching the corrections on for R < 3/5 and R > 61/10 keeps every level in its interval; "
                    "IMS localisation (certify_hcut_ims.py) reduces it to c >= 0 and c_perp >= 0 outside the window, proved by "
                    "certify_hpos_small.py (0 < R <= 3/5) and certify_hpos_large.py (R >= 61/10)",
           "measured_value_role": "comparison after the theorem; enters no proof",
           "levels_Eh": {f"N{N}v{v}": [mp.nstr(mpq(lv(tab, N, v)[0]), 15), mp.nstr(mpq(lv(tab, N, v)[1]), 15)]
                         for N in range(3) for v in range(3)},
           "observables_cm": obs, "bo_observables_cm": bo, "exploratory_after_rel_cm": probe,
           "comparison": {"measured_fundamental_cm": INP["measured_fundamental_cm"],
                          "dG12_minus_measured_cm": [mp.nstr(mp.mpf(obs["dG12"][0]) - meas, 4),
                                                     mp.nstr(mp.mpf(obs["dG12"][1]) - meas, 4)],
                          "bo_dG12_minus_measured_cm": [mp.nstr(mp.mpf(bo["dG12"][0]) - meas, 4),
                                                        mp.nstr(mp.mpf(bo["dG12"][1]) - meas, 4)]},
           "per_N": tab,
           "assertions": [{"name": "lower_le_upper_every_level",
                           "passed": all(lv(tab, N, v)[0] <= lv(tab, N, v)[1] for N in range(3) for v in range(3))},
                          {"name": "exploratory_corrected_values_inside", "passed": all(inside.values())}]}
    out["allPassed"] = all(a["passed"] for a in out["assertions"])
    WIT.write_text(json.dumps(q0_stamped(out, "independent",
        reason="reads no value of q0: certified H2+ relativistic/nonadiabatic residual cut in atomic units"), indent=2, default=_mpf_strict_json_default) + "\n")
    print(json.dumps(out, indent=1, default=_mpf_strict_json_default))


if __name__ == "__main__":
    sys.set_int_max_str_digits(0)
    if len(sys.argv) > 1:
        N = sys.argv[1]
        t0 = time.time()
        row = L.certify_N(int(N))
        row["seconds"] = int(time.time() - t0)
        with open(str(CACHE) + ".lock", "w") as lk:
            fcntl.flock(lk, fcntl.LOCK_EX)
            tab = json.loads(CACHE.read_text()) if CACHE.exists() else {}
            tab[N] = row
            CACHE.write_text(json.dumps(tab, indent=1, default=_mpf_strict_json_default) + "\n")
        print(N, row["seconds"], flush=True)
    else:
        assemble()
