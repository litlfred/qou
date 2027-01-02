"""Backup readings B1 (surface strands), B2 (S2 + shared j-subshell). PREREGISTRATION_BACKUPS.md."""
import json
import sys
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import probe as P  # noqa: E402
import probe_pn as PN  # noqa: E402
import probe_spin_jshell as SJ  # noqa: E402
mp = P.mp
OUT = HERE / "pairing-backscatter-coframe-backups.witness.json"


def main():
    P.set_compute_dps()
    th = P.theta_numbers()
    c1, q = th["c1"], th["q0"]
    b2 = (q + 1 / q) ** 2
    s = lambda a: 1 - (1 - (4 * mp.pi / (3 * a)) ** (mp.mpf(1) / 3)) ** 3
    def wB1(z, n):
        return s(mp.mpf(z + n)) / 2
    def wB2(z, n):
        return mp.mpf(1) / 2 if SJ.sub(z) == SJ.sub(n) else 1 / b2 / 2
    pr = lambda w: 2 * w - (1 - w) * c1
    rows = [r for r in PN.ame_rows() if r[0] <= 184 and r[1] <= 184]
    t11, ok = {}, {"B1": True, "B2": True}
    for k, (lo, hi) in SJ.BANDS.items():
        sel = [(z, n, x) for z, n, _r, x in rows if lo <= z + n < hi]
        meas = P.median([x for *_a, x in sel])
        e = {"n": len(sel), "measured": mp.nstr(meas, 6)}
        for nm, wf in (("B1", wB1), ("B2", wB2)):
            pm = P.median([pr(wf(z, n)) for z, n, _x in sel])
            ok[nm] = ok[nm] and abs(pm - meas) <= mp.mpf("0.1")
            e[nm] = mp.nstr(pm, 6)
        same = [x for z, n, x in sel if SJ.sub(z) == SJ.sub(n)]
        e["B2_same_subshell"] = {"n": len(same), "pred": mp.nstr(pr(mp.mpf(1) / 2), 6),
                                 "meas": mp.nstr(P.median(same), 6) if same else None}
        t11[k] = e
    with tempfile.TemporaryDirectory() as td:
        d = P.dump_production_arm(Path(td) / "dump.json")
    P.set_compute_dps()
    pair = {(z, n): (mp.mpf(a), mp.mpf(b)) for z, n, a, b in d["pair"]}
    oo = {"B0": lambda z, n, pu, dn: -pu + dn, "C1": lambda z, n, pu, dn: -pu * (1 + c1),
          "B1": lambda z, n, pu, dn: pu - (1 - wB1(z, n)) * pu * (2 + c1),
          "B2": lambda z, n, pu, dn: pu - (1 - wB2(z, n)) * pu * (2 + c1)}
    def delta(arm, z, n, bulk):
        if not bulk or z % 2 == 0 or n % 2 == 0 or (z, n) not in pair or z > 184 or n > 184:
            return mp.mpf(0)
        pu, dn = pair[(z, n)]
        return oo[arm](z, n, pu, dn) - oo["B0"](z, n, pu, dn)
    t12, keep = {}, {}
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
        t12[arm] = {"qbeta_1009_median_pct": mp.nstr(keep[arm][0], 8),
                    **{k + "_median_pct": mp.nstr(P.median(v), 8) for k, v in cls.items()}}
    for nm in ("B1", "B2"):
        t12[nm + "_passes"] = bool(keep[nm][0] <= keep["C1"][0] and keep[nm][1] <= keep["C1"][1])
    out = {"computation": "pairing-backscatter-coframe-backups", "scriptFile": "probe_backups.py",
           "preregistration": "PREREGISTRATION_BACKUPS.md", "q0Anchor": "proton", "fitted_parameters": 0,
           "selected": "none", "s_30": mp.nstr(s(30), 6), "s_200": mp.nstr(s(200), 6),
           "T11": t11, "T11_passes": ok, "T12": t12,
           "predictions": {"B1": False, "B2": False, "T12_B1": False, "T12_B2": False},
           "scope": "a: readings B1, B2 only"}
    P.atomic_write_json(str(OUT), out)
    print(json.dumps(out, indent=1, default=str))


if __name__ == "__main__":
    main()
