#!/usr/bin/env python3
"""C3 runner (issue 14736): proved intervals for the H2+ Born-Oppenheimer levels N = 0, 1, 2; v = 0, 1, 2,
and the observables built from them (rational interval arithmetic).

Upper bounds: certify_c3_levels.py (Rayleigh-Ritz on U_hi, Sylvester inertia of exact LDL^T).
Lower bounds: certify_c3_lower.py (Kato-Temple on U_lo, Morse comparison for the gap, cited Lieb-Simon tail).
Resumable: one JSON entry per N in c3-levels.json. Usage: certify_c3.py N  (then with no argument to assemble).
"""
from __future__ import annotations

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
import certify_c3_levels as C3  # noqa: E402
import certify_c3_lower as L  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

CACHE = HERE / "c3-levels.json"
WIT = HERE / "h2plus-certified-c3.witness.json"
INP = json.loads((HERE / "h2plus-inputs.json").read_text())
# starting shifts for inverse iteration (any values near the levels; they only choose the trial functions)
SHIFT = {0: ["-0.5973963", "-0.5874087", "-0.5780013"], 1: ["-0.5971308", "-0.5871572", "-0.5777633"],
         2: ["-0.5966020", "-0.5866562", "-0.5772893"]}


def s(x):
    return f"{x.numerator}/{x.denominator}"


def mpq(x):
    return mp.mpf(x.numerator) / x.denominator


def certify_N(N):
    sh = [F(x) for x in SHIFT[N]]
    # upper bounds: Rayleigh quotients of the U_hi Ritz vectors, then inertia
    cells, emap, vecs, (H, S, n) = L.ritz_vectors(N, sh, which="hi")
    ups = []
    for k, v in enumerate(vecs):
        nrm, num, _ = L.temple_moments(cells, emap, v, N)        # <chi,chi>, <chi,H_hi chi> on U_hi cells
        rq = num / nrm
        for marg in (F(1, 10 ** 13), F(1, 10 ** 11), F(1, 10 ** 9)):
            E = L.rup(rq + marg)
            c = C3.negatives(H, S, n, E)
            if c is not None and c >= k + 1:
                ups.append(E)
                break
        else:
            raise AssertionError(("no upper certificate", N, k))
    lows = L.lower_bounds(N, ups, L.morse_levels(5), sh)
    for lo, up in zip(lows, ups):
        assert lo["lo"] <= up
    return {"up": [s(u) for u in ups], "lo": [s(x["lo"]) for x in lows],
            "var": [mp.nstr(mpq(x["var"]), 5) for x in lows], "dofs": n}


def assemble():
    tab = json.loads(CACHE.read_text())
    lv = {(int(N), v): (F(tab[N]["lo"][v]), F(tab[N]["up"][v])) for N in tab for v in range(3)}
    two_ry = F(INP["two_rydberg_cm"]["value"])
    half = F(-1, 2)                                   # BO dissociation limit H(1s) + p, exact

    def iv(lo, hi):
        return [mp.nstr(mpq(lo * two_ry), 13), mp.nstr(mpq(hi * two_ry), 13), mp.nstr(mpq((hi - lo) * two_ry), 3)]
    obs = {
        "D0": iv(half - lv[(0, 0)][1], half - lv[(0, 0)][0]),
        "dG12": iv(lv[(0, 1)][0] - lv[(0, 0)][1], lv[(0, 1)][1] - lv[(0, 0)][0]),
        "G2mG0": iv(lv[(0, 2)][0] - lv[(0, 0)][1], lv[(0, 2)][1] - lv[(0, 0)][0]),
        "N1": iv(lv[(1, 0)][0] - lv[(0, 0)][1], lv[(1, 0)][1] - lv[(0, 0)][0]),
        "N2": iv(lv[(2, 0)][0] - lv[(0, 0)][1], lv[(2, 0)][1] - lv[(0, 0)][0]),
    }
    bo = json.loads((HERE / "h2plus-bo-probe.witness.json").read_text())["levels_Eh"]
    inside = all(lv[(N, v)][0] <= F(bo[str(N)][v]) <= lv[(N, v)][1] for N in range(3) for v in range(3))
    ok_m, worst, Rf, Rl = L.check_morse()
    out = {"computation": "h2plus-certified-c3", "issue": 14736, "arithmetic": "exact rationals",
           "levels_Eh": {f"N{N}v{v}": [mp.nstr(mpq(lv[(N, v)][0]), 15), mp.nstr(mpq(lv[(N, v)][1]), 15),
                                        mp.nstr(mpq(lv[(N, v)][1] - lv[(N, v)][0]), 3)] for N in range(3) for v in range(3)},
           "observables_cm": {k: {"lo": a, "hi": b, "width": w} for k, (a, b, w) in obs.items()},
           "morse_comparison": {"Re": str(L.M_RE), "a": str(L.M_A), "L": str(L.M_L), "c": str(L.M_C),
                                 "levels_Eh": [mp.nstr(mpq(x), 10) for x in L.morse_levels(5)],
                                 "min_margin_Eh": mp.nstr(mpq(worst[0]), 3)},
           "cited": ["Lieb and Simon, J. Phys. B 11 (1978) L537: E_el(R) non-decreasing (used only for R > %s)" % Rl],
           "inputs": {"mu": "M/2, M from codata_2022_source (CAL-2)", "two_rydberg_cm": str(two_ry) + " (unit conversion)"},
           "trial": {"window": [str(C3.A_), str(C3.B_)], "element": str(C3.HE), "degree": C3.P,
                     "dofs": {N: tab[N]["dofs"] for N in tab}, "temple_variance": {N: tab[N]["var"] for N in tab}},
           "assertions": [{"name": "morse_below_comparison_potential", "passed": ok_m},
                          {"name": "lower_le_upper_every_level", "passed": all(a <= b for a, b in lv.values())},
                          {"name": "exploratory_bo_dvr_levels_inside", "passed": inside}]}
    out["allPassed"] = all(a["passed"] for a in out["assertions"])
    WIT.write_text(json.dumps(q0_stamped(out, "independent",
        reason="reads no value of q0: certified H2+ rovibrational levels in atomic units and CODATA 2022 constants"), indent=2, default=_mpf_strict_json_default) + "\n")
    print(json.dumps(out, indent=1, default=_mpf_strict_json_default))


if __name__ == "__main__":
    sys.set_int_max_str_digits(0)
    if len(sys.argv) > 1:
        N = sys.argv[1]
        t0 = time.time()
        row = certify_N(int(N))
        row["seconds"] = int(time.time() - t0)
        import fcntl
        with open(str(CACHE) + ".lock", "w") as lk:     # several N may run at once
            fcntl.flock(lk, fcntl.LOCK_EX)
            tab = json.loads(CACHE.read_text()) if CACHE.exists() else {}
            tab[N] = row
            CACHE.write_text(json.dumps(tab, indent=1, default=_mpf_strict_json_default) + "\n")
        print(N, row["seconds"], flush=True)
    else:
        assemble()
