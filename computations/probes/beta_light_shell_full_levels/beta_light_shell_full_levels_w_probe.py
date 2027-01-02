"""Light shell bands on the full deformed levels: is the producer's beta too small, or is first order the problem?
Preregistration: PREREGISTRATION.md and amendment PREREGISTRATION_A1.md beside this file (this is the A1 rerun,
with N_max 20 against 18, matched N <= 12 reference levels, and reading G). Same dump method as ../beta_species_pairing.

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
OUT = HERE / "beta-light-shell-full-levels-w.witness.json"

DUMP_HOOK = '''        _bulk = lambda zz, nn: classify_nuclear_phase(zz, nn) == "bulkFccHoneycomb"
        _dump = {
            "fo": ([[m_q, mp.nstr(b_q, 30), mp.nstr(_strut(m_q, b_q), 30)] for m_q, b_q in _fo_points()]
                   if os.environ["BLS_READING"] == "T" else []),
            "vb": [[k[0], k[1]] + list(v) for k, v in _VB.items()],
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

    _dbl = []
    for _n in range(13):
        for _l in range(_n % 2, _n + 1, 2):
            for _al in ((True, False) if _l > 0 else (True,)):
                _deg = 2 if _l == 0 else (2 * _l + 2 if _al else 2 * _l)
                _om = _deg // 2
                _e0 = half * twice_nilsson_centroid(one, c_kenyon_unit, d_nilsson_unit, (_n, _l, _al))
                for _r in range(_om):
                    if _om <= 1:
                        _qs = zero
                    else:
                        _qs = (mp.mpf(_n) + three / two) * rad_y20_pref * (
                            mp.mpf(3 * ((2 * _r + 1) ** 2) - 4 * (_om ** 2)) / mp.mpf(4 * (_om ** 2) - 1))
                    _dbl.append((_e0, _qs))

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
    _BG2 = [i / 50 for i in range(-20, 31)]
    _B4 = [i * 3 / 100 for i in range(-4, 5)]
    _BLOG = {}

    def _logb(z_v: int, n_v: int, beta: mp.mpf) -> mp.mpf:
        _BLOG[(z_v, n_v)] = beta
        return zero

    if _rd == "T":
        _ck = float(mp.nstr(c_kenyon_unit, 20))
        _dd = float(mp.nstr(d_nilsson_unit, 20))
        _ops = {par: _dho.operators(22, par) for par in (1, -1)}
        _offs = {par: _dho.shell_offsets(_ops[par]["states"], 22) for par in (1, -1)}
        _ms = list(range(1, 29))
        _tab = {"ck": _ck, "D": _dd, "grid": _BG, "full22": [], "full20": [], "ref0": [mp.nstr(_strut(m, zero), 30) for m in _ms], "eig_bound_max": 0.0}
        for bv in _BG:
            sv = _dho.volume_scale(bv, 0.0, 0.0, 1.0)
            lv = {20: [], 22: []}
            for par in (1, -1):
                h = _dho.hamiltonian(_ops[par], bv, 0.0, 0.0, 1.0, _ck, _dd, s_scale=sv)
                for nm in (20, 22):
                    last = nm if (-1) ** nm == par else nm - 1
                    k = _offs[par][last + 1]
                    ev = _np.linalg.eigvalsh(h[:k, :k])
                    _tab["eig_bound_max"] = max(_tab["eig_bound_max"], _dho.eig_bound(h[:k, :k], ev))
                    lv[nm].append(ev)
            for nm in (20, 22):
                de = _dho.shell_corrections(_np.sort(_np.concatenate(lv[nm])), _ms, 1.2, 6)
                _tab[f"full{nm}"].append([repr(float(de[m])) for m in _ms])
        _tab["b4grid"] = _B4
        _tab["b2grid2"] = _BG2
        for nm in (20, 22):
            _tab[f"g{nm}"] = []
        for b2v in _BG2:
            rows = {20: [], 22: []}
            for b4v in _B4:
                sv = _dho.volume_scale(b2v, 0.0, b4v, 1.0)
                lv = {20: [], 22: []}
                for par in (1, -1):
                    h = _dho.hamiltonian(_ops[par], b2v, 0.0, b4v, 1.0, _ck, _dd, s_scale=sv)
                    for nm in (20, 22):
                        last = nm if (-1) ** nm == par else nm - 1
                        k = _offs[par][last + 1]
                        ev = _np.linalg.eigvalsh(h[:k, :k])
                        _tab["eig_bound_max"] = max(_tab["eig_bound_max"], _dho.eig_bound(h[:k, :k], ev))
                        lv[nm].append(ev)
                for nm in (20, 22):
                    de = _dho.shell_corrections(_np.sort(_np.concatenate(lv[nm])), _ms, 1.2, 6)
                    rows[nm].append([repr(float(de[m])) for m in _ms])
            for nm in (20, 22):
                _tab[f"g{nm}"].append(rows[nm])
            print("2d row", b2v, flush=True)
        json.dump(_tab, open(os.environ["BLS_TABLE"], "w"))
        print("table written", flush=True)
    if _rd in ("F", "V", "W"):
        _tab = json.load(open(os.environ["BLS_TABLE"]))
        _f14 = [[-mp.mpf(x) for x in row] for row in _tab["full22"]]
        if _rd == "W":
            _g22 = [[[-mp.mpf(x) for x in r4] for r4 in r2] for r2 in _tab["g22"]]

    def _fo_points():
        pts = set()
        for (z_v, n_v), b_v in _BLOG.items():
            if 9 <= z_v <= 13 and b_v > mp.mpf("0.05") and n_v <= 28:
                pts.add((z_v, b_v))
                pts.add((n_v, b_v))
        for m_v in range(8, 29):
            bs = sorted(b_v for (z_v, n_v), b_v in _BLOG.items() if (z_v == m_v or n_v == m_v) and b_v > mp.mpf("0.05"))
            if bs:
                pts.add((m_v, bs[len(bs) // 2]))
        return sorted(pts)

    def _full(m_v: int, beta: mp.mpf) -> mp.mpf:
        x = (beta + mp.mpf(40) / 100) * 100
        i = min(max(int(mp.floor(x)), 0), len(_BG) - 2)
        t = x - i
        return (one - t) * _f14[i][m_v - 1] + t * _f14[i + 1][m_v - 1]

    _VB = {}

    def _vsel(z_v: int, n_v: int, a_v: int, k2: mp.mpf) -> mp.mpf:
        hw = hw_bm_pref * mp.mpf(a_v) ** (-one / three)
        best, bb = None, None
        for j, bv in enumerate(_BG):
            b_m = mp.mpf(bv) if bv else zero
            val = (_f14[j][z_v - 1] + _f14[j][n_v - 1]) * hw - k2 * b_m ** 2
            if best is None or val > best:
                best, bb = val, b_m
        _VB[(z_v, n_v)] = bb
        return best

    def _wsel(z_v: int, n_v: int, a_v: int, k2: mp.mpf, k4: mp.mpf) -> mp.mpf:
        hw = hw_bm_pref * mp.mpf(a_v) ** (-one / three)
        best, sel = None, None
        for i2, b2v in enumerate(_BG2):
            b2m = mp.mpf(i2 - 20) / 50
            for i4, b4v in enumerate(_B4):
                b4m = mp.mpf(3 * (i4 - 4)) / 100
                val = (_g22[i2][i4][z_v - 1] + _g22[i2][i4][n_v - 1]) * hw - k2 * b2m ** 2 - k4 * b4m ** 2
                if best is None or val > best:
                    best, sel = val, (mp.nstr(b2m, 4), mp.nstr(b4m, 4), i2, i4)
        _VB[(z_v, n_v)] = sel
        return best

    def _shl(m_v: int, a_v: int) -> mp.mpf:
        if _rd == "F" and 1 <= m_v <= 28:
            return _full(m_v, zero) * hw_bm_pref * mp.mpf(a_v) ** (-one / three)
        if _rd in ("L", "D") and m_v <= 28:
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
    tds = "tot_def_sh = max(sh_sph, sh_d + db_def) if use_hf_relax else (sh_d + db_def)"
    assert src.count(tds) == 1, "producer combination line changed; update the patch"
    src = src.replace(tds, tds + "\n            if _rd == 'W' and 1 <= zi <= 28 and 1 <= ni <= 28:\n                tot_def_sh = _wsel(zi, ni, ai, (y20_norm / two) * c2_bw, (y40_norm / two) * c4_bw)")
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
    dumps = {r: dump_production_arm(work / f"{r}.json", r, table) for r in ("T", "W")}
    tab = json.loads(table.read_text())
    set_compute_dps()
    grid = [mp.mpf(i) / 100 for i in range(-40, 61)]
    f20 = [[-mp.mpf(x) for x in row] for row in tab["full22"]]
    f18 = [[-mp.mpf(x) for x in row] for row in tab["full20"]]
    ref0 = [mp.mpf(x) for x in tab["ref0"]]
    i0 = grid.index(mp.mpf(0))
    v1 = max(abs(f20[i0][m - 1] - ref0[m - 1]) for m in range(1, 29))
    v2 = max(abs(a - b) for r20, r18 in zip(f20, f18) for a, b in zip(r20, r18))
    v2_05 = max(abs(a - b) for g, r20, r18 in zip(grid, f20, f18) if abs(g) <= mp.mpf("0.5") for a, b in zip(r20, r18))
    validity = {"V1_beta0_full_vs_matched_reference_max_hw": mp.nstr(v1, 6), "V1_pass": bool(v1 <= mp.mpf("1e-6")),
                "V2_nmax22_vs_20_max_hw": mp.nstr(v2, 6), "V2_pass": bool(v2 <= mp.mpf("1e-4")),
                "V2_report_only_abs_beta_le_0.5_hw": mp.nstr(v2_05, 6),
                "eig_bound_max": tab["eig_bound_max"]}
    valid = validity["V1_pass"] and validity["V2_pass"]

    def interp(m, beta):
        x = (beta + mp.mpf(40) / 100) * 100
        i = min(max(int(mp.floor(x)), 0), len(grid) - 2)
        u = x - i
        return (1 - u) * f20[i][m - 1] + u * f20[i + 1][m - 1]

    fo = {(m, mp.nstr(mp.mpf(b), 30)): mp.mpf(v) for m, b, v in dumps["T"]["fo"]}
    b2 = {(z, n): mp.mpf(b) for z, n, b in dumps["T"]["b2"]}
    sd = []
    for (z, n), b in b2.items():
        if 9 <= z <= 13 and b > mp.mpf("0.05") and n <= 28:
            d = sum(interp(m, b) - fo[(m, mp.nstr(b, 30))] for m in (z, n))
            sd.append((z, n, b, d))
    mean_d_hw = sum(x[3] for x in sd) / len(sd)
    mean_d_mev = sum(x[3] * 41 * mp.mpf(x[0] + x[1]) ** (-mp.mpf(1) / 3) for x in sd) / len(sd)
    per_m = {}
    for m in range(8, 29):
        bs = sorted(b for (z, n), b in b2.items() if (z == m or n == m) and b > mp.mpf("0.05"))
        col = [f20[i][m - 1] for i in range(len(grid))]
        ib = max(range(len(grid)), key=lambda i: col[i])
        med = bs[len(bs) // 2] if bs else None
        per_m[m] = {"beta_star": mp.nstr(grid[ib], 3), "minus_de_at_beta_star_hw": mp.nstr(col[ib], 6),
                    "minus_de_at_0_hw": mp.nstr(col[i0], 6),
                    "producer_median_beta": mp.nstr(med, 4) if med is not None else None,
                    "minus_de_at_median_hw": mp.nstr(interp(m, med), 6) if med is not None else None,
                    "first_order_at_median_hw": mp.nstr(fo[(m, mp.nstr(med, 30))], 6) if med is not None else None,
                    "gain_hw": mp.nstr(col[ib] - interp(m, med), 6) if med is not None else None,
                    "n_nuclides": len(bs)}
    cb = [mp.mpf(per_m[m]["gain_hw"]) >= mp.mpf("0.1")
          and abs(mp.mpf(per_m[m]["beta_star"])) - mp.mpf(per_m[m]["producer_median_beta"]) >= mp.mpf("0.1")
          for m in (10, 12)]
    separation = {"C_FO_mean_full_minus_first_sd_hw": mp.nstr(mean_d_hw, 6),
                  "C_FO_mean_full_minus_first_sd_MeV_at_41A^-1/3": mp.nstr(mean_d_mev, 6),
                  "n_sd": len(sd), "C_FO_supported": bool(mean_d_mev >= 1),
                  "C_beta_supported": bool(all(cb)), "C_beta_per_M_10_12": [bool(x) for x in cb]}
    out = {k: {"main_excluding_28_29": score(dumps[d], True), "all": score(dumps[d], False)}
           for k, d in (("baseline", "T"), ("W", "W"))}
    b = out["baseline"]["main_excluding_28_29"]
    verdicts = {}
    for name in ("W",):
        r = out[name]["main_excluding_28_29"]
        v = {"q_median_lower": bool(r["qbeta_1009_median_pct"] < b["qbeta_1009_median_pct"]),
             "proton_magic_lower": bool(r["proton_magic_mean_abs_resid_MeV"] < b["proton_magic_mean_abs_resid_MeV"]),
             "binding_median_not_worse": bool(r["binding_median_pct"] <= b["binding_median_pct"])}
        v["passes"] = all(v.values())
        verdicts[name] = v
    gW = out["W"]["main_excluding_28_29"]
    g22 = [[[mp.mpf(x) for x in r4] for r4 in r2] for r2 in tab["g22"]]
    g20 = [[[mp.mpf(x) for x in r4] for r4 in r2] for r2 in tab["g20"]]
    sel = {(e[0], e[1]): (mp.mpf(e[2]), mp.mpf(e[3]), int(e[4]), int(e[5])) for e in dumps["W"]["vb"]}
    pts = set()
    for _b2, _b4, i2, i4 in sel.values():
        for d2 in (-1, 0, 1):
            for d4 in (-1, 0, 1):
                if 0 <= i2 + d2 < len(g22) and 0 <= i4 + d4 < len(g22[0]):
                    pts.add((i2 + d2, i4 + d4))
    v2a2 = max(abs(g22[a][c][m] - g20[a][c][m]) for a, c in pts for m in range(28))
    v2all = max(abs(x - y) for r2a, r2b in zip(g22, g20) for ra, rb in zip(r2a, r2b) for x, y in zip(ra, rb))
    validity["V2_A2_selected_points_max_hw"] = mp.nstr(v2a2, 6)
    validity["V2_A2_pass"] = bool(v2a2 <= mp.mpf("1e-4"))
    validity["V2_report_only_whole_2d_grid_hw"] = mp.nstr(v2all, 6)
    valid = validity["V1_pass"] and validity["V2_A2_pass"]
    edge = sum(1 for v in sel.values() if v[2] in (0, len(g22) - 1) or v[3] in (0, len(g22[0]) - 1)) / len(sel)
    validity["report_only_edge_fraction"] = mp.nstr(edge, 4)
    wstar = {}
    for m in range(8, 29):
        bs = sorted(v[0] for (z, n), v in sel.items() if z == m or n == m)
        b4s = sorted(v[1] for (z, n), v in sel.items() if z == m or n == m)
        wstar[m] = {"median_beta2_star": mp.nstr(bs[len(bs) // 2], 4) if bs else None,
                    "median_beta4_star": mp.nstr(b4s[len(b4s) // 2], 4) if b4s else None, "n": len(bs)}
    predictions = {"W1_V1_V2A2_pass": valid,
                   "W2_W_fails": not verdicts["W"]["passes"],
                   "W3_W_q_median_below_V_12.462": bool(gW["qbeta_1009_median_pct"] < mp.mpf("12.4623"))}
    fmtd = lambda v: {k: (mp.nstr(x, 12) if isinstance(x, mp.mpf) else x) for k, x in v.items()}
    witness = {
        "computation": "beta-light-shell-full-levels-w",
        "scriptFile": "beta_light_shell_full_levels_w_probe.py",
        "preregistration": ["computations/probes/beta_light_shell_full_levels/PREREGISTRATION.md",
                            "computations/probes/beta_light_shell_full_levels/PREREGISTRATION_A1.md",
                            "computations/probes/beta_light_shell_full_levels/PREREGISTRATION_H.md",
                            "computations/probes/beta_light_shell_full_levels/PREREGISTRATION_V.md",
                            "computations/probes/beta_light_shell_full_levels/PREREGISTRATION_W.md"],
        "producer": str(PRODUCER.relative_to(ROOT)),
        "levels_library": "computations/nuclear/deformed_oscillator_dn2.py",
        "arm": "arm_4_combined_ln_shared_hf_pauli_y1",
        "q0Anchor": "proton",
        "fitted_parameters": 0,
        "selected": "the cut M <= 28 (inherited from reading L; look-elsewhere hazard)",
        "float64_declared": "full spectra binary64 with a-posteriori eigenvalue bound (library's declared deviation)",
        "valid": valid,
        "validity": validity,
        "separation": separation,
        "per_M": per_m,
        "beta_star_per_M": wstar,
        "readings": {k: {kk: fmtd(vv) for kk, vv in v.items()} for k, v in out.items()},
        "verdicts": verdicts,
        "predictions_held": predictions,
        "scope": "a: separates two causes for this one light-band reading and selects beta by minimising stiffness cost minus full-level shell gain (DeformedShellSelectionHypothesis); nothing wired",
    }
    atomic_write_json(str(OUT), witness)
    print(json.dumps({k: witness[k] for k in ("validity", "separation", "verdicts", "predictions_held")}, indent=1, default=_mpf_strict_json_default))
    return 0


if __name__ == "__main__":
    sys.exit(main())
