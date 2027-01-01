"""Pairing staggering from back-scatter and the coframe action. Preregistration: PREREGISTRATION.md.

T1 identity I (exact, sympy). T2 measured odd-odd residual on AME2020 against r/Delta = -c(1).
T3 production arm_4 with the odd-odd term replaced by the derived counting. The producer builds its
binding table inside main(), so, as in ../beta_species_pairing, a copy of its source is run with a hook
that dumps the arm's tables; the producer file and its witness are not touched.
"""
import json
import os
import subprocess
import sys
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
for rel in ("tools/qou-substrate/python", "computations", "computations/substrate"):
    p = str(ROOT / rel)
    if p not in sys.path:
        sys.path.insert(0, p)

import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402
from q_parameter import q_at  # noqa: E402

PRODUCER = ROOT / "computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py"
AME = ROOT / "computations/data/ame2020.json"
OUT = HERE / "pairing-backscatter-coframe.witness.json"

DUMP_HOOK = '''        _bulk = lambda zz, nn: classify_nuclear_phase(zz, nn) == "bulkFccHoneycomb"
        _dump = {
            "w_tet": mp.nstr(w_tet, 60),
            "beta": [[za, na, mp.nstr(qe, 60), mp.nstr(eval_q_beta_two_mass_sub(za, na), 60),
                      bool(in_1009), _bulk(za, na), _bulk(za + 1, na - 1)]
                     for za, na, aa, _lbl, qe, in_1009 in beta_1013],
            "nuclides": [[zi, ni, mp.nstr(bmap[(zi, ni)], 60), mp.nstr(b_ame, 60), _bulk(zi, ni)]
                         for zi, ni, _ai, _lbl, b_ame, _m, _in in nuclides_2548],
            "pair": [[k[0], k[1], mp.nstr(v[0], 60), mp.nstr(v[1], 60)] for k, v in _BSP_PAIR.items()],
        }
        json.dump(_dump, open(os.environ["BSP_DUMP"], "w"))
        sys.exit(0)
'''
LOOP_ANCHOR = "            dpair = pair_four_parity(pu, -pu + dnp_v, zi % 2 == 0, ni % 2 == 0)\n"
LOOP_HOOK = "            _BSP_PAIR[(zi, ni)] = (pu, dnp_v)\n"


def dump_production_arm(path: Path) -> dict:
    src = PRODUCER.read_text()
    src = src.replace("HERE = Path(__file__).resolve().parent", f'HERE = Path("{PRODUCER.parent}")', 1)
    for arm in ("arm_0_", "arm_1_", "arm_2_", "arm_3_", "arm_5_"):
        i = src.index(f'("{arm}', src.index("arm_specs"))
        src = src[:i] + "# " + src[i:]
    anchor = "        abs_dex_bcs: list[mp.mpf] = []"
    assert src.count(anchor) == 1 and src.count(LOOP_ANCHOR) == 1, "producer layout changed"
    src = src.replace(anchor, DUMP_HOOK + anchor, 1)
    src = src.replace(LOOP_ANCHOR, LOOP_ANCHOR + LOOP_HOOK, 1)
    src = src.replace("from __future__ import annotations\n", "from __future__ import annotations\n_BSP_PAIR = {}\n", 1)
    with tempfile.TemporaryDirectory() as td:
        mod = Path(td) / "producer_copy.py"
        mod.write_text(src)
        env = dict(os.environ, BSP_DUMP=str(path))
        subprocess.run([sys.executable, "-u", str(mod)], check=True, env=env, cwd=str(ROOT))
    return json.loads(path.read_text())


def median(xs):
    s = sorted(xs)
    k = len(s)
    return s[k // 2] if k % 2 else (s[k // 2 - 1] + s[k // 2]) / 2


def t1_identity() -> dict:
    q = sp.symbols("q", positive=True)
    two_q = q + 1 / q
    cas = lambda a: (q ** (a + 1) + q ** (-a - 1)) / two_q  # 1 + c(a)
    dim = lambda a: sum(q ** (a - 2 * k) for k in range(a + 1))
    lhs = (dim(0) * cas(0) + dim(2) * cas(2)) / (dim(0) + dim(2))
    return {"identity_I_holds": bool(sp.simplify(lhs - cas(1) ** 2) == 0)}


def theta_numbers() -> dict:
    q = mp.mpf(q_at())
    b = q + 1 / q
    c = lambda a: (q ** (a + 1) + q ** (-a - 1)) / b - 1
    return {"q0": q, "c1": c(1), "c2": c(2), "triplet_r_over_delta": 2 - c(2) / c(1)}


def t2_ame(c1) -> dict:
    raw = json.loads(AME.read_text())
    rows = raw["entries"]
    B = {}
    for r in rows:
        if r.get("mass_excess_estimated") or r.get("binding_energy_per_A_estimated"):
            continue
        z, n = int(r["Z"]), int(r["N"])
        bt = r.get("binding_energy_total_keV")
        if bt is None:
            continue
        B[(z, n)] = mp.mpf(str(bt)) / 1000
    def D(z, n):
        return B[(z, n)] - B[(z + 1, n)] - B[(z, n + 1)] + B[(z + 1, n + 1)]
    def gap_n(z, n):  # three-point neutron gap at odd n
        return -((-1) ** n) * (B[(z, n + 1)] - 2 * B[(z, n)] + B[(z, n - 1)]) / 2
    def gap_p(z, n):
        return -((-1) ** z) * (B[(z + 1, n)] - 2 * B[(z, n)] + B[(z - 1, n)]) / 2
    bands = {"A<40": (0, 40), "40-100": (40, 100), "100-150": (100, 150), ">=150": (150, 999)}
    res = {k: {"r": [], "ratio": []} for k in bands}
    for (z, n) in list(B):
        if z % 2 == 0 or n % 2 == 0 or z < 3 or n < 3:
            continue
        try:
            r = (D(z - 1, n - 1) + D(z, n) - D(z - 1, n) - D(z, n - 1)) / 4
            gaps = [gap_n(z - 1, n), gap_n(z + 1, n), gap_p(z, n - 1), gap_p(z, n + 1)]
        except KeyError:
            continue
        dl = sum(gaps) / 4
        if dl <= 0:
            continue
        a = z + n
        for k, (lo, hi) in bands.items():
            if lo <= a < hi:
                res[k]["r"].append(r)
                res[k]["ratio"].append(r / dl)
    out, passes = {}, True
    for k, v in res.items():
        mr = median(v["ratio"])
        out[k] = {"n": len(v["r"]), "median_r_MeV": mp.nstr(median(v["r"]), 8),
                  "median_r_over_delta": mp.nstr(mr, 8)}
        passes = passes and abs(mr) < mp.mpf("0.05")
    out["predicted_by_averaged_rule"] = mp.nstr(-c1, 8)
    out["averaged_rule_passes"] = passes
    return out


def t3_score(d, c1) -> dict:
    one = mp.mpf(1)
    pair = {(z, n): (mp.mpf(pu), mp.mpf(dn)) for z, n, pu, dn in d["pair"]}
    def oo_term(arm, pu, dn):
        return {"B0": -pu + dn, "C1": -pu * (1 + c1), "C0": -pu}[arm]
    def delta(arm, z, n, bulk):
        if not bulk or z % 2 == 0 or n % 2 == 0 or (z, n) not in pair:
            return mp.mpf(0)
        pu, dn = pair[(z, n)]
        return oo_term(arm, pu, dn) - oo_term("B0", pu, dn)
    out = {}
    for arm in ("B0", "C1", "C0"):
        rel, sq = [], []
        cls = {"A_odd": [], "oo_to_ee": [], "ee_to_oo": []}
        cres = {"A_odd": [], "oo_to_ee": [], "ee_to_oo": []}
        for z, n, qe, q2, in1009, bp, bd in d["beta"]:
            if not in1009:
                continue
            qe = mp.mpf(qe)
            q = mp.mpf(q2) + delta(arm, z + 1, n - 1, bd) - delta(arm, z, n, bp)
            r = q - qe
            e = abs(r) / qe * 100
            rel.append(e)
            sq.append(r ** 2)
            k = "A_odd" if (z + n) % 2 else ("oo_to_ee" if z % 2 else "ee_to_oo")
            cls[k].append(e)
            cres[k].append(r)
        brel = [abs(mp.mpf(b) + delta(arm, z, n, bulk) - mp.mpf(ba)) / mp.mpf(ba) * 100
                for z, n, b, ba, bulk in d["nuclides"]]
        out[arm] = {
            "qbeta_1009_median_pct": median(rel),
            "qbeta_1009_rms_MeV": mp.sqrt(sum(sq) / len(sq)),
            "classes": {k: {"n": len(cls[k]), "median_pct": median(cls[k]),
                            "mean_resid_MeV": sum(cres[k]) / len(cres[k])} for k in cls},
            "binding_2548_median_pct": median(brel),
        }
    b0 = out["B0"]
    c = out["C1"]
    passes = (c["classes"]["oo_to_ee"]["median_pct"] <= b0["classes"]["oo_to_ee"]["median_pct"] + mp.mpf("0.5")
              and c["qbeta_1009_median_pct"] <= b0["qbeta_1009_median_pct"] + mp.mpf("0.2"))
    def s(x):
        if isinstance(x, dict):
            return {k: s(v) for k, v in x.items()}
        return mp.nstr(x, 10) if isinstance(x, mp.mpf) else x
    res = s(out)
    res["C1_passes"] = bool(passes)
    return res


def main() -> int:
    set_compute_dps()
    th = theta_numbers()
    t1 = t1_identity()
    t2 = t2_ame(th["c1"])
    with tempfile.TemporaryDirectory() as td:
        d = dump_production_arm(Path(td) / "dump.json")
    set_compute_dps()
    t3 = t3_score(d, th["c1"])
    witness = {
        "computation": "pairing-backscatter-coframe",
        "scriptFile": "probe.py",
        "preregistration": "computations/probes/pairing_backscatter_coframe/PREREGISTRATION.md",
        "producer": str(PRODUCER.relative_to(ROOT)),
        "arm": "arm_4_combined_ln_shared_hf_pauli_y1",
        "q0Anchor": "proton",
        "fitted_parameters": 0,
        "selected": "none; the unit pu = 3 w_tet/sqrt(A) is production's labelled Reading, unchanged",
        "theta": {k: mp.nstr(v, 20) for k, v in th.items()},
        "T1": t1,
        "T2": t2,
        "T3": t3,
        "predictions": {"T1_pass": True, "T2_pass": False, "T3_C1_pass": False},
        "scope": "a: this rule and these three arms only",
    }
    atomic_write_json(str(OUT), witness)
    print(json.dumps(witness, indent=1, default=str))
    return 0


if __name__ == "__main__":
    sys.exit(main())
