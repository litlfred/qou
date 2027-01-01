"""Pauli switch for the pn pair (PS, PS1, PS2). Preregistration: PREREGISTRATION_PAULI.md."""
import json
import sys
import tempfile
from fractions import Fraction
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import probe as P  # noqa: E402
import probe_pn as PN  # noqa: E402
import probe_spin_jshell as SJ  # noqa: E402
mp = P.mp
OUT = HERE / "pairing-backscatter-coframe-pauli.witness.json"


def before(i):
    return sum(d for _l, d in SJ.SUB[:i])


def main():
    P.set_compute_dps()
    th = P.theta_numbers()
    c1, q = th["c1"], th["q0"]
    b2 = (q + 1 / q) ** 2
    three = q ** 2 + 1 + q ** -2
    w1, w2 = three / b2 / 2, 1 / b2 / 2
    def g_of(name, z, n):
        i = SJ.sub(z)
        om = SJ.SUB[i][1]
        if name == "PS":
            return mp.mpf(1)
        if name == "PS1":
            return mp.mpf(2) / om
        kp, kn = z - before(i), n - before(i)
        return mp.mpf(om - kp - kn + 2) / om
    def w(name, z, n):
        if SJ.sub(z) != SJ.sub(n):
            return w2
        g = g_of(name, z, n)
        return g * w1 + (1 - g) * w2
    pr = lambda x: 2 * x - (1 - x) * c1
    rows = [r for r in PN.ame_rows() if r[0] <= 184 and r[1] <= 184]
    cells, ok = {}, {"PS": True, "PS1": True, "PS2": True}
    for k, (lo, hi) in SJ.BANDS.items():
        for shared in (True, False):
            sel = [(z, n, x) for z, n, _r, x in rows if lo <= z + n < hi and (SJ.sub(z) == SJ.sub(n)) == shared]
            if len(sel) < 5:
                continue
            meas = P.median([x for *_a, x in sel])
            e = {"n": len(sel), "measured": mp.nstr(meas, 6)}
            for nm in ok:
                pm = P.median([pr(w(nm, z, n)) for z, n, _x in sel])
                ok[nm] = ok[nm] and abs(pm - meas) <= mp.mpf("0.1")
                e[nm] = mp.nstr(pm, 6)
            cells[f"{k}|{'shared' if shared else 'unshared'}"] = e
    with tempfile.TemporaryDirectory() as td:
        d = P.dump_production_arm(Path(td) / "dump.json")
    P.set_compute_dps()
    pair = {(z, n): (mp.mpf(a), mp.mpf(b)) for z, n, a, b in d["pair"]}
    oo = {"B0": lambda z, n, pu, dn: -pu + dn, "C1": lambda z, n, pu, dn: -pu * (1 + c1),
          "PS1": lambda z, n, pu, dn: pu - (1 - w("PS1", z, n)) * pu * (2 + c1)}
    def delta(arm, z, n, bulk):
        if not bulk or z % 2 == 0 or n % 2 == 0 or (z, n) not in pair or z > 184 or n > 184:
            return mp.mpf(0)
        pu, dn = pair[(z, n)]
        return oo[arm](z, n, pu, dn) - oo["B0"](z, n, pu, dn)
    t14, keep = {}, {}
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
        t14[arm] = {"qbeta_1009_median_pct": mp.nstr(keep[arm][0], 8),
                    **{k + "_median_pct": mp.nstr(P.median(v), 8) for k, v in cls.items()}}
    t14["PS1_passes"] = bool(keep["PS1"][0] <= keep["C1"][0] and keep["PS1"][1] <= keep["C1"][1])
    out = {"computation": "pairing-backscatter-coframe-pauli", "scriptFile": "probe_pauli.py",
           "preregistration": "PREREGISTRATION_PAULI.md", "q0Anchor": "proton", "fitted_parameters": 0,
           "selected": "none", "w_S1": mp.nstr(w1, 10), "w_S2": mp.nstr(w2, 10),
           "T13": cells, "T13_passes": ok, "T14": t14,
           "predictions": {"PS": False, "PS1": True, "PS2": False, "T14_PS1": False},
           "scope": "a: readings PS, PS1, PS2 only"}
    P.atomic_write_json(str(OUT), out)
    print(json.dumps(out, indent=1, default=str))


if __name__ == "__main__":
    main()
