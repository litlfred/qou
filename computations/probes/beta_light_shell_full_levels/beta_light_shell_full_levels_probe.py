"""Light shell bands on the full deformed levels: is the producer's beta too small, or is first order the problem?
Preregistration: PREREGISTRATION.md beside this file. Same dump method as ../beta_species_pairing.

Pass "T" (shell entries as production) builds, inside a copy of the producer, the Strutinsky tables of the
full deformed oscillator (computations/nuclear/deformed_oscillator_dn2.py, Delta N = 0, +-2 mixing, gamma = 0,
beta4 = 0, the producer's own C_K and D_Thomas) and of the first-order producer doublets, on a beta grid, and
logs the producer's b2_eff per nuclide. Pass "F" replaces, for M <= 28, the spherical entry by S_L1(M) * hw(A)
and the deformed entry by -delta_e_full(M; b2_eff) * hw(A). The producer file and its witness are not touched.
The full spectra are binary64 with the library's a-posteriori eigenvalue bound (its declared deviation).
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
OUT = HERE / "beta-light-shell-full-levels.witness.json"

DUMP_HOOK = '''        _bulk = lambda zz, nn: classify_nuclear_phase(zz, nn) == "bulkFccHoneycomb"
        _dump = {
            "b2": [[k[0], k[1], mp.nstr(v, 30)] for k, v in _BLOG.items()],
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

    _dbl = [(e0, qs) for e0, qs, _om, _fl in unit_doublets_98]

    def _strut(m_v: int, beta: mp.mpf) -> mp.mpf:
        if m_v == 0:
            return zero
        lv = sorted(e0 + beta * qs for e0, qs in _dbl)

        def nu(lam):
            nn = uu = zero
            for e_i in lv:
                ik, jk = _ik_jk((lam - e_i) / _gam)
                nn += two * sum(p * a for p, a in zip(_pk, ik))
                uu += two * sum(p * (e_i * a + _gam * b) for p, a, b in zip(_pk, ik, jk))
            return nn / mp.sqrt(mp.pi), uu / mp.sqrt(mp.pi)

        lam = mp.findroot(lambda x: nu(x)[0] - m_v, lv[(m_v - 1) // 2])
        flat = [e for e in lv for _ in range(2)]
        return nu(lam)[1] - mp.fsum(flat[:m_v])

    _SL = [_strut(m_v, zero) for m_v in range(29)]
    if os.environ.get("BLS_PRINT"):
        print("S_L1", [mp.nstr(_SL[m], 6) for m in (2, 8, 20, 28)], flush=True)
    _rd = os.environ["BLS_READING"]

    import sys as _sys
    _sys.path.insert(0, str(HERE))
    import numpy as _np
    import deformed_oscillator_dn2 as _dho
    _BG = [i / 100 for i in range(-40, 61)]
    _BLOG = {}

    def _logb(z_v: int, n_v: int, beta: mp.mpf) -> mp.mpf:
        _BLOG[(z_v, n_v)] = beta
        return zero

    if _rd == "T":
        _ck = float(mp.nstr(c_kenyon_unit, 20))
        _dd = float(mp.nstr(d_nilsson_unit, 20))
        _ops = {par: _dho.operators(16, par) for par in (1, -1)}
        _offs = {par: _dho.shell_offsets(_ops[par]["states"], 16) for par in (1, -1)}
        _ms = list(range(1, 29))
        _tab = {"ck": _ck, "D": _dd, "grid": _BG, "full14": [], "full16": [], "first": [], "eig_bound_max": 0.0}
        for bv in _BG:
            sv = _dho.volume_scale(bv, 0.0, 0.0, 1.0)
            lv = {14: [], 16: []}
            for par in (1, -1):
                h = _dho.hamiltonian(_ops[par], bv, 0.0, 0.0, 1.0, _ck, _dd, s_scale=sv)
                for nm in (14, 16):
                    last = nm if (-1) ** nm == par else nm - 1
                    k = _offs[par][last + 1]
                    ev = _np.linalg.eigvalsh(h[:k, :k])
                    _tab["eig_bound_max"] = max(_tab["eig_bound_max"], _dho.eig_bound(h[:k, :k], ev))
                    lv[nm].append(ev)
            for nm in (14, 16):
                de = _dho.shell_corrections(_np.sort(_np.concatenate(lv[nm])), _ms, 1.2, 6)
                _tab[f"full{nm}"].append([repr(float(de[m])) for m in _ms])
            _tab["first"].append([mp.nstr(_strut(m, mp.mpf(bv) if bv else zero), 30) for m in _ms])
        json.dump(_tab, open(os.environ["BLS_TABLE"], "w"))
        print("table written", flush=True)
    if _rd == "F":
        _tab = json.load(open(os.environ["BLS_TABLE"]))
        _f14 = [[-mp.mpf(x) for x in row] for row in _tab["full14"]]

    def _full(m_v: int, beta: mp.mpf) -> mp.mpf:
        x = (beta + mp.mpf(40) / 100) * 100
        i = min(max(int(mp.floor(x)), 0), len(_BG) - 2)
        t = x - i
        return (one - t) * _f14[i][m_v - 1] + t * _f14[i + 1][m_v - 1]

    def _shl(m_v: int, a_v: int) -> mp.mpf:
        if _rd in ("L", "D", "F") and m_v <= 28:
            return _SL[m_v] * hw_bm_pref * mp.mpf(a_v) ** (-one / three)
        return sh_tbl_skew4[m_v]

    def _shd(m_v: int, a_v: int, beta: mp.mpf, th2: mp.mpf) -> mp.mpf:
        if _rd == "D" and m_v <= 28:
            return _strut(m_v, beta) * hw_bm_pref * mp.mpf(a_v) ** (-one / three)
        if _rd == "F" and 1 <= m_v <= 28:
            return _full(m_v, beta) * hw_bm_pref * mp.mpf(a_v) ** (-one / three)
        return _shl(m_v, a_v) * mp.exp(-th2)

'''


def dump_production_arm(path: Path, reading: str, table: Path) -> dict:
    src = PRODUCER.read_text()
    src = src.replace("HERE = Path(__file__).resolve().parent", f'HERE = Path("{PRODUCER.parent}")', 1)
    for arm in ("arm_0_", "arm_1_", "arm_2_", "arm_3_", "arm_5_"):
        i = src.index(f'("{arm}', src.index("arm_specs"))
        src = src[:i] + "# " + src[i:]
    anchor = "        abs_dex_bcs: list[mp.mpf] = []"
    assert src.count(anchor) == 1, "producer layout changed; update the dump hook"
    src = src.replace(anchor, DUMP_HOOK + anchor, 1)
    sph = "sh_sph = (sh_tbl_skew4[zi] + sh_tbl_skew4[ni])"
    dfm = "sh_d = ((sh_tbl_skew4[zi] + sh_tbl_skew4[ni]) * mp.exp(-th2_sq))"
    assert src.count(sph) == 1 and src.count(dfm) == 1, "producer shell lines changed; update the patch"
    src = src.replace(sph, "sh_sph = (_shl(zi, ai) + _shl(ni, ai))")
    src = src.replace(dfm, "sh_d = (_logb(zi, ni, b2_eff) + _shd(zi, ai, b2_eff, th2_sq) + _shd(ni, ai, b2_eff, th2_sq))")
    spec = "    arm_specs = ["
    assert src.count(spec) == 1
    src = src.replace(spec, SL_DEF + spec, 1)
    with tempfile.TemporaryDirectory() as td:
        mod = Path(td) / "producer_copy.py"
        mod.write_text(src)
        env = dict(os.environ, BSP_DUMP=str(path), BLS_READING=reading, BLS_PRINT="1", BLS_TABLE=str(table))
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
    work = Path(tempfile.mkdtemp())
    table = work / "table.json"
    dumps = {r: dump_production_arm(work / f"{r}.json", r, table) for r in ("T", "F")}
    tab = json.loads(table.read_text())
    set_compute_dps()
    grid = [mp.mpf(i) / 100 for i in range(-40, 61)]
    f14 = [[-mp.mpf(x) for x in row] for row in tab["full14"]]
    f16 = [[-mp.mpf(x) for x in row] for row in tab["full16"]]
    fo = [[mp.mpf(x) for x in row] for row in tab["first"]]
    i0 = grid.index(mp.mpf(0))
    sl1 = {2: "0.146916", 8: "0.294501", 20: "0.363113", 28: "0.0323154"}
    v1 = max(abs(f14[i0][m - 1] - fo[i0][m - 1]) for m in range(1, 29))
    v2 = max(abs(a - b) for r14, r16 in zip(f14, f16) for a, b in zip(r14, r16))
    validity = {"V1_beta0_full_vs_first_max_hw": mp.nstr(v1, 6), "V1_pass": bool(v1 < mp.mpf("1e-6")),
                "V2_nmax14_vs_16_max_hw": mp.nstr(v2, 6), "V2_pass": bool(v2 < mp.mpf("1e-4")),
                "eig_bound_max": tab["eig_bound_max"]}

    def interp(t, m, beta):
        x = (beta + mp.mpf(40) / 100) * 100
        i = min(max(int(mp.floor(x)), 0), len(grid) - 2)
        u = x - i
        return (1 - u) * t[i][m - 1] + u * t[i + 1][m - 1]

    hw_pref = None
    b2 = {(z, n): mp.mpf(b) for z, n, b in dumps["T"]["b2"]}
    # C-FO: full minus first-order shell binding at the producer's beta, sd nuclides Z = 9-13, in MeV.
    # hbar*omega(A) uses the producer's prefactor, recovered from S_L1 and the L-reading dumps is not needed:
    # the comparison is reported in hbar*omega units and in MeV with hw = 41 A^(-1/3) only for orientation.
    sd = []
    for (z, n), b in b2.items():
        if 9 <= z <= 13 and b > mp.mpf("0.05") and n <= 28:
            d = sum(interp(f14, m, b) - interp(fo, m, b) for m in (z, n))
            sd.append((z, n, b, d))
    mean_d_hw = sum(x[3] for x in sd) / len(sd)
    mean_d_mev = sum(x[3] * 41 * mp.mpf(x[0] + x[1]) ** (-mp.mpf(1) / 3) for x in sd) / len(sd)
    # C-beta: per M, beta* and gain over the producer's median beta for that M.
    per_m = {}
    for m in range(8, 29):
        bs = sorted(b for (z, n), b in b2.items() if (z == m or n == m) and b > mp.mpf("0.05"))
        col = [f14[i][m - 1] for i in range(len(grid))]
        ib = max(range(len(grid)), key=lambda i: col[i])
        med = bs[len(bs) // 2] if bs else None
        per_m[m] = {"beta_star": mp.nstr(grid[ib], 3), "minus_de_at_beta_star_hw": mp.nstr(col[ib], 6),
                    "minus_de_at_0_hw": mp.nstr(col[i0], 6),
                    "producer_median_beta": mp.nstr(med, 4) if med is not None else None,
                    "minus_de_at_median_hw": mp.nstr(interp(f14, m, med), 6) if med is not None else None,
                    "first_order_at_median_hw": mp.nstr(interp(fo, m, med), 6) if med is not None else None,
                    "gain_hw": mp.nstr(col[ib] - interp(f14, m, med), 6) if med is not None else None,
                    "n_nuclides": len(bs)}
    cb = []
    for m in (10, 12):
        r = per_m[m]
        cb.append(mp.mpf(r["gain_hw"]) >= mp.mpf("0.1")
                  and abs(mp.mpf(r["beta_star"])) - mp.mpf(r["producer_median_beta"]) >= mp.mpf("0.1"))
    separation = {"C_FO_mean_full_minus_first_sd_hw": mp.nstr(mean_d_hw, 6),
                  "C_FO_mean_full_minus_first_sd_MeV_at_41A^-1/3": mp.nstr(mean_d_mev, 6),
                  "n_sd": len(sd), "C_FO_supported": bool(mean_d_mev >= 1),
                  "C_beta_supported": bool(all(cb)), "C_beta_per_M_10_12": [bool(x) for x in cb]}
    out = {"baseline": {"main_excluding_28_29": score(dumps["T"], True), "all": score(dumps["T"], False)},
           "F": {"main_excluding_28_29": score(dumps["F"], True), "all": score(dumps["F"], False)}}
    b, r = out["baseline"]["main_excluding_28_29"], out["F"]["main_excluding_28_29"]
    verdict = {
        "q_median_lower": bool(r["qbeta_1009_median_pct"] < b["qbeta_1009_median_pct"]),
        "proton_magic_lower": bool(r["proton_magic_mean_abs_resid_MeV"] < b["proton_magic_mean_abs_resid_MeV"]),
        "binding_median_not_worse": bool(r["binding_median_pct"] <= b["binding_median_pct"]),
    }
    verdict["passes"] = all(verdict.values())
    predictions = {"P1_C_FO_not_supported": not separation["C_FO_supported"],
                   "P2_C_beta_supported": separation["C_beta_supported"],
                   "P3_F_fails": not verdict["passes"]}
    fmtd = lambda v: {k: (mp.nstr(x, 12) if isinstance(x, mp.mpf) else x) for k, x in v.items()}
    witness = {
        "computation": "beta-light-shell-full-levels",
        "scriptFile": "beta_light_shell_full_levels_probe.py",
        "preregistration": "computations/probes/beta_light_shell_full_levels/PREREGISTRATION.md",
        "producer": str(PRODUCER.relative_to(ROOT)),
        "levels_library": "computations/nuclear/deformed_oscillator_dn2.py",
        "arm": "arm_4_combined_ln_shared_hf_pauli_y1",
        "q0Anchor": "proton",
        "fitted_parameters": 0,
        "selected": "the cut M <= 28 (inherited from reading L; look-elsewhere hazard)",
        "float64_declared": "full spectra binary64 with a-posteriori eigenvalue bound (library's declared deviation)",
        "validity": validity,
        "separation": separation,
        "per_M": per_m,
        "readings": {k: {kk: fmtd(vv) for kk, vv in v.items()} for k, v in out.items()},
        "verdict": verdict,
        "predictions_held": predictions,
        "scope": "a: separates two causes for this one light-band reading; nothing wired",
    }
    atomic_write_json(str(OUT), witness)
    print(json.dumps({k: witness[k] for k in ("validity", "separation", "verdict", "predictions_held")}, indent=1, default=_mpf_strict_json_default))
    return 0


if __name__ == "__main__":
    sys.exit(main())
