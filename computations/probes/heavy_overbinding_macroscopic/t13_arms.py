"""T13 of PREREGISTRATION.md (Addendum 10): D18 deformed-well shell energy at arm_4's shape. Usage: t13_arms.py D0|R|F

Runs the production source with the shell term replaced as the addendum fixes (read-only otherwise),
dumps arm_4's per-nuclide binding to t13-<arm>-raw.json. The producer's witness is never written.
"""
import json, sys
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
from pathlib import Path
import mpmath as mp
HERE = Path(__file__).resolve().parent
NUC = HERE.parents[1] / "nuclear"
PROD = NUC / "lipkin_nogami_shared_core_qbeta_qalpha_probe.py"
arm = sys.argv[1]
STAR = arm[-1] in "sm"  # s: T16b well beta* (Addendum 13); m: T18 beta_min with arm_4 stiffness (deformation_stiffness/)
_SF = {"s": HERE / "t16-beta-star.json", "m": HERE.parent / "deformation_stiffness" / "t18-beta-min.json"}
BSTAR = {tuple(map(int, k.split(","))): v for k, v in json.loads(_SF[arm[-1]].read_text())["beta_star"].items()} if STAR else {}
base = arm[:-1] if STAR else arm
T = {}
for c in range(4):
    for A, byb in json.loads((HERE / f"t13-dE-{c}.json").read_text()).items():
        T[int(A)] = {float(b): {int(n): v for n, v in d.items()} for b, d in byb.items()}
GRID = sorted(next(iter(T.values())).keys())
STATS = {"fallback": 0, "R_small_denominator": 0, "used": 0}

def dE(z, n, b):
    A = z + n
    if A not in T or z not in T[A][0.0] or n not in T[A][0.0]:
        return None
    b = min(max(float(b), GRID[0]), GRID[-1])
    i = max(j for j in range(len(GRID)) if GRID[j] <= b)
    if i == len(GRID) - 1:
        return T[A][GRID[i]][z] + T[A][GRID[i]][n]
    t = (b - GRID[i]) / (GRID[i + 1] - GRID[i])
    e0 = T[A][GRID[i]][z] + T[A][GRID[i]][n]
    e1 = T[A][GRID[i + 1]][z] + T[A][GRID[i + 1]][n]
    return (1 - t) * e0 + t * e1

def ratio(z, n, b):
    e0, eb = dE(z, n, 0.0), dE(z, n, b)
    if e0 is None:
        return None
    if abs(e0) < 0.5:
        STATS["R_small_denominator"] += 1
        return 1.0
    return eb / e0

def SHD(z, n, b2, sph, damp):
    if STAR:
        b2 = BSTAR.get((z, n), b2)
    if base == "D0":
        return sph * damp
    if base == "R":
        r = ratio(z, n, b2)
        if r is None:
            STATS["fallback"] += 1
            return sph * damp
        STATS["used"] += 1
        return sph * mp.mpf(r)
    e = dE(z, n, b2)
    if e is None:
        STATS["fallback"] += 1
        return sph * damp
    STATS["used"] += 1
    return -mp.mpf(e)

def DSHQ(za, na, b2_i, b2_f, sh_i, sh_f, exp_mid):
    if STAR:
        b2_i, b2_f = BSTAR.get((za, na), b2_i), BSTAR.get((za + 1, na - 1), b2_f)
    if base == "D0":
        return (sh_f - sh_i) * exp_mid
    if base == "R":
        ri, rf = ratio(za, na, b2_i), ratio(za + 1, na - 1, b2_f)
        if ri is None or rf is None:
            return (sh_f - sh_i) * exp_mid
        return (sh_f - sh_i) * mp.mpf((ri + rf) / 2)
    ei, ef = dE(za, na, b2_i), dE(za + 1, na - 1, b2_f)
    if ei is None or ef is None:
        return (sh_f - sh_i) * exp_mid
    return -mp.mpf(ef - ei)

src = PROD.read_text(encoding="utf-8")
edits = [
    ("            sh_d = ((sh_tbl_skew4[zi] + sh_tbl_skew4[ni]) * mp.exp(-th2_sq)) if (zi < 215 and ni < 215) else zero\n",
     "            sh_d = _SHD(zi, ni, b2_eff, ((sh_tbl_skew4[zi] + sh_tbl_skew4[ni]) if (zi < 215 and ni < 215) else zero), mp.exp(-th2_sq)) if arm_name.startswith('arm_4') else (((sh_tbl_skew4[zi] + sh_tbl_skew4[ni]) * mp.exp(-th2_sq)) if (zi < 215 and ni < 215) else zero)\n"),
    ("                (sh_raw_f - sh_raw_i) * exp_mid\n",
     "                (_DSHQ(za, na, b2_i, b2_f, sh_raw_i, sh_raw_f, exp_mid) if arm_name.startswith('arm_4') else (sh_raw_f - sh_raw_i) * exp_mid)\n"),
    ("        arms_out[arm_name] = {\n",
     "        if arm_name.startswith('arm_4'):\n            _H['bmap'] = dict(bmap)\n        arms_out[arm_name] = {\n"),
    ("    out_path = wb.save()", "    _H['arms'] = clean_arms_out\n    out_path = '(not saved)'"),
    ('if __name__ == "__main__":\n    raise SystemExit(main())', ""),
    ("            wkb = froman_prolate_wkb_half_life(\n", "            wkb = _wkb_or_nan(\n"),
]
for a, b in edits:
    assert src.count(a) == 1, a
    src = src.replace(a, b, 1)

def _wkb_or_nan(*a):
    from radial_star_qalpha_and_prolate_wkb_probe import froman_prolate_wkb_half_life as _f
    try:
        return _f(*a)
    except TypeError:
        return {"T_half_prolate_s": mp.nan}

sys.path[:0] = [str(NUC), str(NUC.parent)]
g = {"__name__": "t13_probe", "__file__": str(PROD), "_H": {}, "_wkb_or_nan": _wkb_or_nan, "_SHD": SHD, "_DSHQ": DSHQ}
exec(compile(src, str(PROD), "exec"), g)
g["main"]()
H = g["_H"]
a4 = H["arms"]["arm_4_combined_ln_shared_hf_pauli_y1"]
out = {"arm": arm, "stats": STATS, "binding_2548_median_pct": a4["binding_2548_median_pct"][:12],
       "qalpha_1051_median_pct": a4["qalpha_1051_median_pct"][:12],
       "qbeta_1009_canonical_median_pct": a4["qbeta_1009_canonical_median_pct"][:12],
       "bmap": {f"{z},{n}": float(b) for (z, n), b in H["bmap"].items()}}
(HERE / f"t13-{arm}-raw.json").write_text(json.dumps(out, default=_mpf_strict_json_default))
print({k: v for k, v in out.items() if k != "bmap"})
