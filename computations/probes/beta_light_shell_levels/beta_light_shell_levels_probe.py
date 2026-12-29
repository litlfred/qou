"""Light shell bands from the model's own levels, scored on composite beta-minus Q.
Preregistration: PREREGISTRATION.md beside this file. Same dump method as ../beta_species_pairing.

For particle number M <= 28 the production hand shell table is replaced by S_L1(M) * hbar*omega(A),
where S_L1 is the Strutinsky shell correction (Gaussian width 1.2, curvature order 6) of the
producer's own 30 subshell centroids at (1, C_K(q_0), D_Thomas(q_0)), computed inside the producer
copy in mpmath with closed-form Gaussian-Laguerre integrals. M > 28 keeps the hand table.
The producer file and its witness are not touched.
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
OUT = HERE / "beta-light-shell-levels.witness.json"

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


SL_DEF = '''    _gam = mp.mpf(6) / five
    _pk = [mp.mpf(35) / 16, -mp.mpf(35) / 8, mp.mpf(7) / 4, -one / six]

    def _ik_jk(t):
        e = mp.exp(-t * t)
        ik = [mp.sqrt(mp.pi) / two * mp.erfc(-t)]
        jk = [-e / two]
        for k in range(1, 4):
            ik.append((two * k - one) / two * ik[k - 1] - t ** (2 * k - 1) * e / two)
            jk.append(k * jk[k - 1] - t ** (2 * k) * e / two)
        return ik, jk

    _levels = sorted((e0, hi - lo) for lo, hi, e0 in subshell_centroids_30)

    def _nu(lam):
        nn = uu = zero
        for e_i, g_i in _levels:
            ik, jk = _ik_jk((lam - e_i) / _gam)
            nn += g_i * sum(p * a for p, a in zip(_pk, ik))
            uu += g_i * sum(p * (e_i * a + _gam * b) for p, a, b in zip(_pk, ik, jk))
        return nn / mp.sqrt(mp.pi), uu / mp.sqrt(mp.pi)

    _flat = [e_i for e_i, g_i in _levels for _ in range(g_i)]
    _SL = [zero]
    _lam = _levels[0][0]
    for m_v in range(1, 29):
        _lam = mp.findroot(lambda x: _nu(x)[0] - m_v, _lam)
        _SL.append(_nu(_lam)[1] - mp.fsum(_flat[:m_v]))
    if os.environ.get("BLS_PRINT"):
        print("S_L1", [mp.nstr(_SL[m], 6) for m in (2, 8, 20, 28)], flush=True)
    _on = os.environ["BLS_READING"] == "L"

    def _shl(m_v: int, a_v: int) -> mp.mpf:
        if _on and m_v <= 28:
            return _SL[m_v] * hw_bm_pref * mp.mpf(a_v) ** (-one / three)
        return sh_tbl_skew4[m_v]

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
    src = src.replace(pair, "(_shl(zi, ai) + _shl(ni, ai))")
    spec = "    arm_specs = ["
    assert src.count(spec) == 1
    src = src.replace(spec, SL_DEF + spec, 1)
    with tempfile.TemporaryDirectory() as td:
        mod = Path(td) / "producer_copy.py"
        mod.write_text(src)
        env = dict(os.environ, BSP_DUMP=str(path), BLS_READING=reading, BLS_PRINT="1")
        subprocess.run([sys.executable, "-u", str(mod)], check=True, env=env, cwd=str(ROOT))
    return json.loads(path.read_text())


def median(xs):
    s = sorted(xs)
    k = len(s)
    return s[k // 2] if k % 2 else (s[k // 2 - 1] + s[k // 2]) / 2




MAGIC = (8, 20, 28, 50, 82)
CUT = (28, 29)


def score(d: dict, exclude: bool) -> dict:
    rel, sq, pm, of = [], [], [], []
    for z, n, qe, q2, in1009, _bp, _bd in d["beta"]:
        qe, q2 = mp.mpf(qe), mp.mpf(q2)
        r = q2 - qe
        if z == 8 and 12 <= n <= 18:
            of.append(r)
        if not in1009:
            continue
        if exclude and ({z, z + 1, n, n - 1} & set(CUT)):
            continue
        rel.append(abs(r) / qe * 100)
        sq.append(r ** 2)
        if z + 1 in MAGIC or z in MAGIC:
            pm.append(abs(r))
    brel = [abs(mp.mpf(b) - mp.mpf(bame)) / mp.mpf(bame) * 100 for z, n, b, bame, _bulk in d["nuclides"]
            if not (exclude and ({z, n} & set(CUT)))]
    return {
        "qbeta_1009_median_pct": median(rel),
        "qbeta_1009_rms_MeV": mp.sqrt(sum(sq) / len(sq)),
        "n_transitions": len(rel),
        "proton_magic_mean_abs_resid_MeV": sum(pm) / len(pm),
        "n_proton_magic": len(pm),
        "oxygen_to_fluorine_mean_resid_MeV": sum(of) / len(of),
        "n_oxygen_to_fluorine": len(of),
        "binding_median_pct": median(brel),
        "n_nuclides": len(brel),
    }


def main() -> int:
    dumps = {}
    for reading in ("baseline", "L"):
        with tempfile.TemporaryDirectory() as td:
            dumps[reading] = dump_production_arm(Path(td) / "dump.json", reading)
    set_compute_dps()
    out = {name: {"main_excluding_28_29": score(d, True), "all": score(d, False)} for name, d in dumps.items()}
    b, r = out["baseline"]["main_excluding_28_29"], out["L"]["main_excluding_28_29"]
    verdict = {
        "q_median_lower": bool(r["qbeta_1009_median_pct"] < b["qbeta_1009_median_pct"]),
        "proton_magic_lower": bool(r["proton_magic_mean_abs_resid_MeV"] < b["proton_magic_mean_abs_resid_MeV"]),
        "binding_median_not_worse": bool(r["binding_median_pct"] <= b["binding_median_pct"]),
    }
    verdict["passes"] = all(verdict.values())
    of_drop = b["oxygen_to_fluorine_mean_resid_MeV"] - r["oxygen_to_fluorine_mean_resid_MeV"]
    predictions = {
        "P1_oxygen_to_fluorine_drops_2MeV": bool(of_drop >= 2),
        "P2_q_median_lower": verdict["q_median_lower"],
        "P3_binding_worse": not verdict["binding_median_not_worse"],
        "fail_predicted": not verdict["passes"],
    }
    fmtd = lambda v: {k: (mp.nstr(x, 12) if isinstance(x, mp.mpf) else x) for k, x in v.items()}
    witness = {
        "computation": "beta-light-shell-levels",
        "scriptFile": "beta_light_shell_levels_probe.py",
        "preregistration": "computations/probes/beta_light_shell_levels/PREREGISTRATION.md",
        "producer": str(PRODUCER.relative_to(ROOT)),
        "arm": "arm_4_combined_ln_shared_hf_pauli_y1",
        "q0Anchor": "proton",
        "fitted_parameters": 0,
        "selected": "the cut M <= 28 (chosen after seeing the residual; look-elsewhere hazard, see preregistration)",
        "readings": {k: {kk: fmtd(vv) for kk, vv in v.items()} for k, v in out.items()},
        "oxygen_to_fluorine_drop_MeV": mp.nstr(of_drop, 12),
        "verdict": verdict,
        "predictions_held": predictions,
        "scope": "a: tests this one light-band replacement of the production shell table only",
    }
    atomic_write_json(str(OUT), witness)
    print(json.dumps(witness, indent=1, default=_mpf_strict_json_default))
    return 0


if __name__ == "__main__":
    sys.exit(main())
