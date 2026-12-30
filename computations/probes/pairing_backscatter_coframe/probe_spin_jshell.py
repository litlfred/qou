"""Spin channel (S1, S2; PREREGISTRATION_SPIN.md) and j-shell labels (J1, J3; PREREGISTRATION_JSHELL.md)."""
import json
import sys
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import probe as P  # noqa: E402
import probe_pn as PN  # noqa: E402
mp = P.mp
OUT = HERE / "pairing-backscatter-coframe-spin-jshell.witness.json"
SUB = [("1s1/2", 2), ("1p3/2", 4), ("1p1/2", 2), ("1d5/2", 6), ("2s1/2", 2), ("1d3/2", 4), ("1f7/2", 8),
       ("2p3/2", 4), ("1f5/2", 6), ("2p1/2", 2), ("1g9/2", 10), ("1g7/2", 8), ("2d5/2", 6), ("2d3/2", 4),
       ("3s1/2", 2), ("1h11/2", 12), ("1h9/2", 10), ("2f7/2", 8), ("2f5/2", 6), ("3p3/2", 4), ("3p1/2", 2),
       ("1i13/2", 14), ("2g9/2", 10), ("1i11/2", 12), ("1j15/2", 16), ("3d5/2", 6), ("4s1/2", 2),
       ("2g7/2", 8), ("3d3/2", 4)]
MAGIC = [2, 8, 20, 28, 50, 82, 126, 184]
BANDS = {"A<40": (0, 40), "40-100": (40, 100), "100-150": (100, 150), ">=150": (150, 999)}


def sub(k):
    c = 0
    for i, (_l, d) in enumerate(SUB):
        c += d
        if k <= c:
            return i
    raise ValueError(k)


def major(k):
    for i, m in enumerate(MAGIC):
        if k <= m:
            return i
    raise ValueError(k)


def main():
    P.set_compute_dps()
    c1 = P.theta_numbers()["c1"]
    q = P.theta_numbers()["q0"]
    b2 = (q + 1 / q) ** 2
    three = q ** 2 + 1 + q ** -2
    rows = [r for r in PN.ame_rows() if r[0] <= 184 and r[1] <= 184]
    def pr(w):
        return 2 * w - (1 - w) * c1
    s_w = {"S1": three / b2 / 2, "S2": 1 / b2 / 2}
    t8, ok = {}, {"S1": True, "S2": True, "J1": True, "J3": True}
    t10 = {}
    for k, (lo, hi) in BANDS.items():
        sel = [(z, n, x) for z, n, _r, x in rows if lo <= z + n < hi]
        meas = P.median([x for *_a, x in sel])
        t8[k] = {"n": len(sel), "measured": mp.nstr(meas, 6)}
        for s, w in s_w.items():
            ok[s] = ok[s] and abs(pr(w) - meas) <= mp.mpf("0.1")
        e = {"n": len(sel), "measured": mp.nstr(meas, 6)}
        for lab, fn in (("J1", major), ("J3", sub)):
            same = [fn(z) == fn(n) for z, n, _x in sel]
            pm = P.median([pr(mp.mpf(1) / 2 if s else mp.mpf(0)) for s in same])
            ok[lab] = ok[lab] and abs(pm - meas) <= mp.mpf("0.1")
            ys = [x for (z, n, x), s in zip(sel, same) if s]
            no = [x for (z, n, x), s in zip(sel, same) if not s]
            e[lab] = {"pred_median": mp.nstr(pm, 6), "same_n": len(ys),
                      "same_meas_median": mp.nstr(P.median(ys), 6) if ys else None,
                      "diff_n": len(no), "diff_meas_median": mp.nstr(P.median(no), 6) if no else None}
        t10[k] = e
    for s, w in s_w.items():
        t8[s] = {"w": mp.nstr(w, 10), "prediction": mp.nstr(pr(w), 10)}
    # T9 beta Q arm S2
    w = s_w["S2"]
    oo = {"B0": lambda pu, dn: -pu + dn, "C1": lambda pu, dn: -pu * (1 + c1),
          "S2": lambda pu, dn: pu - (1 - w) * pu * (2 + c1)}
    with tempfile.TemporaryDirectory() as td:
        d = P.dump_production_arm(Path(td) / "dump.json")
    P.set_compute_dps()
    pair = {(z, n): (mp.mpf(a), mp.mpf(b)) for z, n, a, b in d["pair"]}
    def delta(arm, z, n, bulk):
        if not bulk or z % 2 == 0 or n % 2 == 0 or (z, n) not in pair:
            return mp.mpf(0)
        pu, dn = pair[(z, n)]
        return oo[arm](pu, dn) - oo["B0"](pu, dn)
    t9, keep = {}, {}
    for arm in oo:
        rel, cls = [], {"A_odd": [], "oo_to_ee": [], "ee_to_oo": []}
        for z, n, qe, q2, in1009, bp, bd in d["beta"]:
            if not in1009:
                continue
            qe = mp.mpf(qe)
            e = abs(mp.mpf(q2) + delta(arm, z + 1, n - 1, bd) - delta(arm, z, n, bp) - qe) / qe * 100
            rel.append(e)
            cls["A_odd" if (z + n) % 2 else ("oo_to_ee" if z % 2 else "ee_to_oo")].append(e)
        keep[arm] = (P.median(rel), P.median(cls["oo_to_ee"]))
        t9[arm] = {"qbeta_1009_median_pct": mp.nstr(keep[arm][0], 8),
                   **{k + "_median_pct": mp.nstr(P.median(v), 8) for k, v in cls.items()}}
    t9["S2_passes"] = bool(keep["S2"][0] <= keep["C1"][0] and keep["S2"][1] <= keep["C1"][1])
    out = {"computation": "pairing-backscatter-coframe-spin-jshell", "scriptFile": "probe_spin_jshell.py",
           "preregistration": ["PREREGISTRATION_SPIN.md", "PREREGISTRATION_JSHELL.md"],
           "q0Anchor": "proton", "fitted_parameters": 0, "selected": "none",
           "T8": t8, "T9": t9, "T10": t10, "passes": ok,
           "predictions": {"S1": False, "S2": False, "J1": False, "J3": False, "T9_S2": False},
           "scope": "a: readings S1, S2, J1, J3 only"}
    P.atomic_write_json(str(OUT), out)
    print(json.dumps(out, indent=1, default=str))


if __name__ == "__main__":
    main()
