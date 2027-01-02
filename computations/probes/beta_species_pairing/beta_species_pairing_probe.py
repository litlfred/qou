"""Species-split pairing in composite beta-minus Q. Preregistration: PREREGISTRATION.md beside this file.

The production producer (computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py) builds its
binding table inside main(), so this probe cannot import it. It copies the producer's source to a temporary
directory, keeps only the production arm (arm_4), adds a hook that writes the arm's binding table, the beta
transitions and w_tet as decimal strings, and stops before any witness is written. The producer file and its
witness are not touched. Everything after the dump is mpmath at the producer's own working precision.
"""
import json
import os
import subprocess
import sys
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1].parent
for rel in ("tools/qou-substrate/python", "computations"):
    p = str(ROOT / rel)
    if p not in sys.path:
        sys.path.insert(0, p)

import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate._witness_io import _mpf_strict_json_default  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402

PRODUCER = ROOT / "computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py"
OUT = HERE / "beta-species-pairing.witness.json"

DUMP_HOOK = '''        _bulk = lambda zz, nn: classify_nuclear_phase(zz, nn) == "bulkFccHoneycomb"
        _dump = {
            "w_tet": mp.nstr(w_tet, 60),
            "beta": [[za, na, mp.nstr(qe, 60), mp.nstr(eval_q_beta_two_mass_sub(za, na), 60),
                      bool(in_1009), _bulk(za, na), _bulk(za + 1, na - 1)]
                     for za, na, aa, _lbl, qe, in_1009 in beta_1013],
            "nuclides": [[zi, ni, mp.nstr(bmap[(zi, ni)], 60), mp.nstr(b_ame, 60), _bulk(zi, ni)]
                         for zi, ni, _ai, _lbl, b_ame, _m, _in in nuclides_2548],
        }
        json.dump(_dump, open(os.environ["BSP_DUMP"], "w"))
        sys.exit(0)
'''


def dump_production_arm(path: Path) -> dict:
    src = PRODUCER.read_text()
    src = src.replace("HERE = Path(__file__).resolve().parent", f'HERE = Path("{PRODUCER.parent}")', 1)
    for arm in ("arm_0_", "arm_1_", "arm_2_", "arm_3_", "arm_5_"):
        i = src.index(f'("{arm}', src.index("arm_specs"))
        src = src[:i] + "# " + src[i:]
    anchor = "        abs_dex_bcs: list[mp.mpf] = []"
    assert src.count(anchor) == 1, "producer layout changed; update the dump hook"
    src = src.replace(anchor, DUMP_HOOK + anchor, 1)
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


def main() -> int:
    with tempfile.TemporaryDirectory() as td:
        d = dump_production_arm(Path(td) / "dump.json")
    set_compute_dps()
    one, two, three = mp.mpf(1), mp.mpf(2), mp.mpf(3)
    w_tet = mp.mpf(d["w_tet"])

    def P(a):  # half the production pairing scale pu = 3 w_tet / sqrt(A)
        return three * w_tet / mp.sqrt(a) / two

    def sgn(k):
        return one if k % 2 == 0 else -one

    readings = {
        "baseline": lambda nt, a: one,
        "R1_seniority": lambda nt, a: (two * nt / a) ** (two / three),
        "R2_madland_nix": lambda nt, a: (a / (two * nt)) ** (one / three),
    }

    def dB(z, n, bulk, f):
        if not bulk:
            return mp.mpf(0)
        a = mp.mpf(z + n)
        return sgn(z) * P(a) * (f(mp.mpf(z), a) - one) + sgn(n) * P(a) * (f(mp.mpf(n), a) - one)

    out = {}
    for name, f in readings.items():
        rel, sq, odd_z, even_z = [], [], [], []
        for z, n, qe, q2, in1009, bp, bd in d["beta"]:
            if not in1009:
                continue
            qe, q2 = mp.mpf(qe), mp.mpf(q2)
            q = q2 + dB(z + 1, n - 1, bd, f) - dB(z, n, bp, f)
            r = q - qe
            rel.append(abs(r) / qe * 100)
            sq.append(r ** 2)
            if z + n >= 40:
                (odd_z if z % 2 else even_z).append(r)
        brel = []
        for z, n, b, bame, bulk in d["nuclides"]:
            b, bame = mp.mpf(b), mp.mpf(bame)
            brel.append(abs(b + dB(z, n, bulk, f) - bame) / bame * 100)
        mo, me = sum(odd_z) / len(odd_z), sum(even_z) / len(even_z)
        out[name] = {
            "qbeta_1009_median_pct": mp.nstr(median(rel), 12),
            "qbeta_1009_rms_MeV": mp.nstr(mp.sqrt(sum(sq) / len(sq)), 12),
            "mean_resid_oddZ_parent_A_ge_40_MeV": mp.nstr(mo, 12),
            "mean_resid_evenZ_parent_A_ge_40_MeV": mp.nstr(me, 12),
            "proton_staggering_gap_MeV": mp.nstr(mo - me, 12),
            "binding_2548_median_pct": mp.nstr(median(brel), 12),
            "_gap": abs(mo - me),
            "_bmed": median(brel),
            "n_transitions": len(rel),
        }
    base = out["baseline"]
    verdicts = {}
    for name in ("R1_seniority", "R2_madland_nix"):
        r = out[name]
        verdicts[name] = {
            "gap_shrinks": bool(r["_gap"] < base["_gap"]),
            "binding_median_not_worse": bool(r["_bmed"] <= base["_bmed"]),
        }
        verdicts[name]["passes"] = verdicts[name]["gap_shrinks"] and verdicts[name]["binding_median_not_worse"]
    predicted = {"R1_seniority": False, "R2_madland_nix": True}
    for v in out.values():
        v.pop("_gap"), v.pop("_bmed")
    witness = {
        "computation": "beta-species-pairing",
        "scriptFile": "beta_species_pairing_probe.py",
        "preregistration": "computations/probes/beta_species_pairing/PREREGISTRATION.md",
        "producer": str(PRODUCER.relative_to(ROOT)),
        "arm": "arm_4_combined_ln_shared_hf_pauli_y1",
        "q0Anchor": "proton",
        "fitted_parameters": 0,
        "selected": "none",
        "w_tet_MeV": d["w_tet"][:30],
        "readings": out,
        "verdicts": verdicts,
        "prediction_matched": {k: verdicts[k]["passes"] == predicted[k] for k in predicted},
        "scope": "a: tests these two readings on the production arm only; not a statement about pairing in general",
    }
    atomic_write_json(str(OUT), witness)
    print(json.dumps(witness, indent=1, default=_mpf_strict_json_default))
    return 0


if __name__ == "__main__":
    sys.exit(main())
