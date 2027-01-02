"""Orbital matching for the pn cup. Preregistration: PREREGISTRATION_ORBITAL.md."""
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import probe as P  # noqa: E402
import probe_pn as PN  # noqa: E402
mp = P.mp
OUT = HERE / "pairing-backscatter-coframe-orbital.witness.json"
CLOSURES = [2, 8, 20, 40, 70, 112, 168, 240]


def shell(k):
    for i, c in enumerate(CLOSURES):
        if k <= c:
            return i
    raise ValueError(k)


def main():
    P.set_compute_dps()
    c1 = P.theta_numbers()["c1"]
    rows = PN.ame_rows()
    bands = {"A<40": (0, 40), "40-100": (40, 100), "100-150": (100, 150), ">=150": (150, 999)}
    def pred(f):
        w = f / 2
        return 2 * w - (1 - w) * c1
    res = {}
    passes = {"O1": True, "O3": True}
    for k, (lo, hi) in bands.items():
        sel = [(z, n, x) for z, n, _r, x in rows if lo <= z + n < hi]
        meas = P.median([x for _z, _n, x in sel])
        same = [shell(z) == shell(n) for z, n, _x in sel]
        o1 = [pred(mp.mpf(1) if s else mp.mpf(0)) for s in same]
        o3 = [pred(mp.mpf(1) / ((shell(z) + 1) * (shell(z) + 2) / 2) if s else mp.mpf(0))
              for (z, n, _x), s in zip(sel, same)]
        m1, m3 = P.median(o1), P.median(o3)
        passes["O1"] = passes["O1"] and abs(m1 - meas) <= mp.mpf("0.1")
        passes["O3"] = passes["O3"] and abs(m3 - meas) <= mp.mpf("0.1")
        res[k] = {"n": len(sel), "measured_median": mp.nstr(meas, 6),
                  "same_shell_share": mp.nstr(mp.mpf(sum(same)) / len(same), 4),
                  "O1_median": mp.nstr(m1, 6), "O1_mean": mp.nstr(sum(o1) / len(o1), 6),
                  "O3_median": mp.nstr(m3, 6), "O3_mean": mp.nstr(sum(o3) / len(o3), 6)}
    w = {"computation": "pairing-backscatter-coframe-orbital", "scriptFile": "probe_orbital.py",
         "preregistration": "computations/probes/pairing_backscatter_coframe/PREREGISTRATION_ORBITAL.md",
         "q0Anchor": "proton", "fitted_parameters": 0, "selected": "none",
         "T7": res, "O1_passes": passes["O1"], "O3_passes": passes["O3"],
         "predictions": {"O1_pass": False, "O3_pass": False}, "scope": "a: readings O1, O3 only"}
    from qou_substrate.witness import WitnessBuilder as _WB
    _WB.stamp_staleness_metadata(w, script_path=__file__, engine="mpmath", q0_anchor="proton")
    P.atomic_write_json(str(OUT), w)
    print(json.dumps(w, indent=1, default=str))


if __name__ == "__main__":
    main()
