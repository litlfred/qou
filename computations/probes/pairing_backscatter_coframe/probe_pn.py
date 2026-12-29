"""pn cup in isospin (rule R'). Preregistration: PREREGISTRATION_PN.md.

T4 measured r/Delta against D1 = 1 - c1/2. T5 r/Delta at |N-Z|<=2 vs >=4 for A<60 (D2 shape).
T6 beta Q with the D1 odd-odd term. Reuses probe.py's AME reader, dump and scorer layout.
"""
import json
import sys
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import probe as P  # noqa: E402
mp = P.mp

OUT = HERE / "pairing-backscatter-coframe-pn.witness.json"


def ame_rows():
    raw = json.loads(P.AME.read_text())
    B = {}
    for r in raw["entries"]:
        if r.get("mass_excess_estimated") or r.get("binding_energy_per_A_estimated"):
            continue
        bt = r.get("binding_energy_total_keV")
        if bt is None:
            continue
        B[(int(r["Z"]), int(r["N"]))] = mp.mpf(str(bt)) / 1000
    def D(z, n):
        return B[(z, n)] - B[(z + 1, n)] - B[(z, n + 1)] + B[(z + 1, n + 1)]
    def gn(z, n):
        return -((-1) ** n) * (B[(z, n + 1)] - 2 * B[(z, n)] + B[(z, n - 1)]) / 2
    def gp(z, n):
        return -((-1) ** z) * (B[(z + 1, n)] - 2 * B[(z, n)] + B[(z - 1, n)]) / 2
    rows = []
    for (z, n) in list(B):
        if z % 2 == 0 or n % 2 == 0 or z < 3 or n < 3:
            continue
        try:
            r = (D(z - 1, n - 1) + D(z, n) - D(z - 1, n) - D(z, n - 1)) / 4
            dl = (gn(z - 1, n) + gn(z + 1, n) + gp(z, n - 1) + gp(z, n + 1)) / 4
        except KeyError:
            continue
        if dl > 0:
            rows.append((z, n, r, r / dl))
    return rows


def t4(rows, pred):
    bands = {"A<40": (0, 40), "40-100": (40, 100), "100-150": (100, 150), ">=150": (150, 999)}
    out, ok = {}, True
    for k, (lo, hi) in bands.items():
        v = [x for z, n, _r, x in rows if lo <= z + n < hi]
        m = P.median(v)
        out[k] = {"n": len(v), "median_r_over_delta": mp.nstr(m, 8), "measured_over_D1": mp.nstr(m / pred, 6)}
        ok = ok and abs(m - pred) <= mp.mpf("0.1")
    out["D1_prediction"] = mp.nstr(pred, 10)
    out["D1_passes"] = ok
    return out


def t5(rows):
    near = [x for z, n, _r, x in rows if z + n < 60 and abs(n - z) <= 2]
    far = [x for z, n, _r, x in rows if z + n < 60 and abs(n - z) >= 4]
    mn, mf = P.median(near), P.median(far)
    ratio = mn / mf
    return {"near_NZ": {"n": len(near), "median_r_over_delta": mp.nstr(mn, 8)},
            "far": {"n": len(far), "median_r_over_delta": mp.nstr(mf, 8)},
            "ratio": mp.nstr(ratio, 6), "D2_shape_passes": bool(ratio >= mp.mpf("1.3")),
            "D2_w_by_Tc": {str(t): mp.nstr(mp.mpf(t + 1) / (2 * t + 1), 6) for t in range(5)}}


def t6(d, c1):
    w = mp.mpf(1) / 2
    oo = {"B0": lambda pu, dn: -pu + dn, "C1": lambda pu, dn: -pu * (1 + c1),
          "D1": lambda pu, dn: pu - (1 - w) * pu * (2 + c1)}
    pair = {(z, n): (mp.mpf(pu), mp.mpf(dn)) for z, n, pu, dn in d["pair"]}
    def delta(arm, z, n, bulk):
        if not bulk or z % 2 == 0 or n % 2 == 0 or (z, n) not in pair:
            return mp.mpf(0)
        pu, dn = pair[(z, n)]
        return oo[arm](pu, dn) - oo["B0"](pu, dn)
    out = {}
    for arm in oo:
        rel, sq, cls, cres = [], [], {"A_odd": [], "oo_to_ee": [], "ee_to_oo": []}, {"A_odd": [], "oo_to_ee": [], "ee_to_oo": []}
        for z, n, qe, q2, in1009, bp, bd in d["beta"]:
            if not in1009:
                continue
            qe = mp.mpf(qe)
            r = mp.mpf(q2) + delta(arm, z + 1, n - 1, bd) - delta(arm, z, n, bp) - qe
            e = abs(r) / qe * 100
            rel.append(e)
            sq.append(r ** 2)
            k = "A_odd" if (z + n) % 2 else ("oo_to_ee" if z % 2 else "ee_to_oo")
            cls[k].append(e)
            cres[k].append(r)
        brel = [abs(mp.mpf(b) + delta(arm, z, n, bulk) - mp.mpf(ba)) / mp.mpf(ba) * 100
                for z, n, b, ba, bulk in d["nuclides"]]
        out[arm] = {"qbeta_1009_median_pct": mp.nstr(P.median(rel), 10),
                    "qbeta_1009_rms_MeV": mp.nstr(mp.sqrt(sum(sq) / len(sq)), 10),
                    "classes": {k: {"n": len(cls[k]), "median_pct": mp.nstr(P.median(cls[k]), 10),
                                    "mean_resid_MeV": mp.nstr(sum(cres[k]) / len(cres[k]), 10)} for k in cls},
                    "binding_2548_median_pct": mp.nstr(P.median(brel), 10),
                    "_m": P.median(rel), "_oo": P.median(cls["oo_to_ee"])}
    ok = out["D1"]["_m"] <= out["C1"]["_m"] and out["D1"]["_oo"] <= out["C1"]["_oo"]
    for a in out.values():
        a.pop("_m"); a.pop("_oo")
    out["D1_passes"] = bool(ok)
    return out


def main():
    P.set_compute_dps()
    c1 = P.theta_numbers()["c1"]
    pred = 1 - c1 / 2
    rows = ame_rows()
    r4, r5 = t4(rows, pred), t5(rows)
    with tempfile.TemporaryDirectory() as td:
        d = P.dump_production_arm(Path(td) / "dump.json")
    P.set_compute_dps()
    r6 = t6(d, c1)
    w = {"computation": "pairing-backscatter-coframe-pn", "scriptFile": "probe_pn.py",
         "preregistration": "computations/probes/pairing_backscatter_coframe/PREREGISTRATION_PN.md",
         "q0Anchor": "proton", "fitted_parameters": 0, "selected": "none",
         "T4": r4, "T5": r5, "T6": r6,
         "predictions": {"T4_pass": False, "T5_pass": True, "T6_pass": False},
         "scope": "a: rule R' readings D1, D2 only"}
    P.atomic_write_json(str(OUT), w)
    print(json.dumps(w, indent=1, default=str))


if __name__ == "__main__":
    main()
