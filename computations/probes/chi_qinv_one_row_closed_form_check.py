"""Backend-free check of the one-row block of the eight chi-at-qinv witnesses.

Recomputes chi^(n)(beta; 1/q_0) from the classified braid word alone and compares it
with the recorded lambda=(n) entry. Cited by chi-at-qinv-averaged-atomic.derivation.json
step 4. Needs no pyhecke_native. Prints the worst relative difference; exits 1 above 1e-45.
"""
import json
import pathlib
import sys

import mpmath as mp

HERE = pathlib.Path(__file__).resolve().parent
COMP = HERE.parent
sys.path.insert(0, str(COMP))
from qou_substrate.precision import set_compute_dps  # noqa: E402
import chi_at_q_inv_via_native_mpfr as m  # noqa: E402
from _li_2_q_util import flavor_split_leading  # noqa: E402

ISO = {"deuteron": (1, 1), "tritium": (1, 2), "helium-3": (2, 1), "helium-4": (2, 2)}


def main() -> int:
    set_compute_dps()
    with mp.workdps(max(80, mp.mp.dps)):
        worst = mp.mpf(0)
        for atom, (Z, N) in ISO.items():
            n = 3 * (Z + N)
            classified = m._classify_word(m.atom_braid_word_3A(Z, N))
            for suffix, colour in (("", False), ("-colour-weighted", True)):
                w = json.loads((COMP / f"chi-{atom}-h{n}-at-qinv-50dps{suffix}.witness.json").read_text())
                q = mp.mpf(w["q_inv_50dps_str"])
                h = q - 1 / q
                blind = h / 2
                weighted = h * (mp.mpf(1) / 2 - flavor_split_leading(q) / 4)
                val = mp.mpf(1)
                for sgn, _g, kind in classified:
                    if sgn == 1:
                        val *= q
                    elif sgn == -1:
                        val /= q
                    else:
                        val *= q - (weighted if (kind == "weighted" and colour) else blind)
                rec = mp.mpf([r for r in w["by_partition"] if r["partition"] == [n]][0]["chi_lambda"])
                d = abs(val - rec) / abs(rec)
                worst = max(worst, d)
                print(atom, "weighted" if colour else "blind", mp.nstr(d, 3))
        print("worst", mp.nstr(worst, 3))
        return 0 if worst < mp.mpf("1e-45") else 1


if __name__ == "__main__":
    raise SystemExit(main())
