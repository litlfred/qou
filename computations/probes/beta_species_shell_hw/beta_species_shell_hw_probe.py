"""Species oscillator frequency in the shell term, scored on composite beta-minus Q.
Preregistration: PREREGISTRATION.md beside this file. Same dump method as ../beta_species_pairing.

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
OUT = HERE / "beta-species-shell-hw.witness.json"

DUMP_HOOK = '''        _bulk = lambda zz, nn: classify_nuclear_phase(zz, nn) == "bulkFccHoneycomb"
        _dump = {
                "beta": [[za, na, mp.nstr(qe, 60), mp.nstr(eval_q_beta_two_mass_sub(za, na), 60),
                      bool(in_1009), _bulk(za, na), _bulk(za + 1, na - 1)]
                     for za, na, aa, _lbl, qe, in_1009 in beta_1013],
            "nuclides": [[zi, ni, mp.nstr(bmap[(zi, ni)], 60), mp.nstr(b_ame, 60), _bulk(zi, ni)]
                         for zi, ni, _ai, _lbl, b_ame, _m, _in in nuclides_2548],
        }
        json.dump(_dump, open(os.environ["BSP_DUMP"], "w"))
        sys.exit(0)
'''


SF_DEF = '''    _shx = {"baseline": mp.mpf(0), "S1": one / three, "S2": two / three}[os.environ["BSS_READING"]]

    def _sf(nt: int, at: int) -> mp.mpf:
        return (two * mp.mpf(nt) / mp.mpf(at)) ** _shx

'''


def dump_production_arm(path: Path, reading: str) -> dict:
    src = PRODUCER.read_text()
    src = src.replace("HERE = Path(__file__).resolve().parent", f'HERE = Path("{PRODUCER.parent}")', 1)
    for arm in ("arm_0_", "arm_1_", "arm_2_", "arm_3_", "arm_5_"):
        i = src.index(f'("{arm}', src.index("arm_specs"))
        src = src[:i] + "# " + src[i:]
    anchor = "        abs_dex_bcs: list[mp.mpf] = []"
    assert src.count(anchor) == 1, "producer layout changed; update the dump hook"
    src = src.replace(anchor, DUMP_HOOK + anchor, 1)
    pair = "(sh_tbl_skew4[zi] + sh_tbl_skew4[ni])"
    assert src.count(pair) == 2, "producer shell lines changed; update the patch"
    src = src.replace(pair, "(sh_tbl_skew4[zi] * _sf(zi, ai) + sh_tbl_skew4[ni] * _sf(ni, ai))")
    spec = "    arm_specs = ["
    assert src.count(spec) == 1
    src = src.replace(spec, SF_DEF + spec, 1)
    with tempfile.TemporaryDirectory() as td:
        mod = Path(td) / "producer_copy.py"
        mod.write_text(src)
        env = dict(os.environ, BSP_DUMP=str(path), BSS_READING=reading)
        subprocess.run([sys.executable, "-u", str(mod)], check=True, env=env, cwd=str(ROOT))
    return json.loads(path.read_text())


def median(xs):
    s = sorted(xs)
    k = len(s)
    return s[k // 2] if k % 2 else (s[k // 2 - 1] + s[k // 2]) / 2


MAGIC = (8, 20, 28, 50, 82)


def main() -> int:
    dumps = {}
    for reading in ("baseline", "S1", "S2"):
        with tempfile.TemporaryDirectory() as td:
            dumps[reading] = dump_production_arm(Path(td) / "dump.json", reading)
    set_compute_dps()
    out = {}
    for name, d in dumps.items():
        rel, sq, pm, nm = [], [], [], []
        for z, n, qe, q2, in1009, _bp, _bd in d["beta"]:
            if not in1009:
                continue
            qe, q2 = mp.mpf(qe), mp.mpf(q2)
            r = q2 - qe
            rel.append(abs(r) / qe * 100)
            sq.append(r ** 2)
            if z + 1 in MAGIC or z in MAGIC:
                pm.append(abs(r))
            if n - 1 in MAGIC or n in MAGIC:
                nm.append(abs(r))
        brel = [abs(mp.mpf(b) - mp.mpf(bame)) / mp.mpf(bame) * 100 for _z, _n, b, bame, _bulk in d["nuclides"]]
        out[name] = {
            "qbeta_1009_median_pct": median(rel),
            "qbeta_1009_rms_MeV": mp.sqrt(sum(sq) / len(sq)),
            "proton_magic_mean_abs_resid_MeV": sum(pm) / len(pm),
            "n_proton_magic": len(pm),
            "neutron_magic_mean_abs_resid_MeV": sum(nm) / len(nm),
            "n_neutron_magic": len(nm),
            "binding_2548_median_pct": median(brel),
            "n_transitions": len(rel),
        }
    base = out["baseline"]
    verdicts = {}
    for name in ("S1", "S2"):
        r = out[name]
        v = {
            "q_median_lower": bool(r["qbeta_1009_median_pct"] < base["qbeta_1009_median_pct"]),
            "proton_magic_lower": bool(r["proton_magic_mean_abs_resid_MeV"] < base["proton_magic_mean_abs_resid_MeV"]),
            "binding_median_not_worse": bool(r["binding_2548_median_pct"] <= base["binding_2548_median_pct"]),
        }
        v["passes"] = all(v.values())
        verdicts[name] = v
    predicted = {"S1": False, "S2": False}
    readings = {k: {kk: (mp.nstr(vv, 12) if isinstance(vv, mp.mpf) else vv) for kk, vv in v.items()} for k, v in out.items()}
    witness = {
        "computation": "beta-species-shell-hw",
        "scriptFile": "beta_species_shell_hw_probe.py",
        "preregistration": "computations/probes/beta_species_shell_hw/PREREGISTRATION.md",
        "producer": str(PRODUCER.relative_to(ROOT)),
        "arm": "arm_4_combined_ln_shared_hf_pauli_y1",
        "q0Anchor": "proton",
        "fitted_parameters": 0,
        "selected": "none",
        "readings": readings,
        "verdicts": verdicts,
        "prediction_matched": {k: verdicts[k]["passes"] == predicted[k] for k in predicted},
        "scope": "a: tests these two species scalings of the production shell table only",
    }
    atomic_write_json(str(OUT), witness)
    print(json.dumps(witness, indent=1, default=_mpf_strict_json_default))
    return 0


if __name__ == "__main__":
    sys.exit(main())
