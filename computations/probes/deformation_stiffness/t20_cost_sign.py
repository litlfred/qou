"""T20 (PREREGISTRATION.md Addendum 2): today's arm_4 with the proved deformation cost in its binding table.

Runs the production source read-only, with arm_4 repeated for K0, Q and QH. The producer's witness is never written.
It needs the production source from before the switch of 2027-01-02 (commit 20b53583b8); arm QH is production since then.
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[2] / "tools" / "qou-substrate" / "python"))
from qou_substrate.witness import atomic_write_json  # noqa: E402

NUC = HERE.parents[1] / "nuclear"
PROD = NUC / "lipkin_nogami_shared_core_qbeta_qalpha_probe.py"
FACTORS = {"K0": (1, 1), "Q": (-2, 1), "QH": (-2, -2)}  # multiples of the production quadrupole and hexadecapole parts
KEYS = ("binding_2548_median_pct", "binding_2548_mean_pct", "rest_mass_2548_median_pct", "qalpha_1051_median_pct",
        "qbeta_1009_two_mass_subtraction_median_pct", "qbeta_1009_canonical_median_pct", "wkb_6_emitter_median_abs_dex",
        "Q_alpha_208Pb_neutral_MeV")


class Done(Exception):
    pass


def stop(arms):
    if len(arms) == len(FACTORS):
        raise Done


src = PROD.read_text(encoding="utf-8")
lo, hi = src.index("    arm_specs = [\n"), src.index("    arms_out: dict[str, Any] = {}\n")
src = src[:lo] + "    arm_specs = [(k, True, True, True, 'y1') for k in _F]\n\n" + src[hi:]
for a, b in [
    ("    arms_out: dict[str, Any] = {}\n", "    arms_out = _H['arms'] = {}\n"),
    ("        light_src = light_map_y1", "        _stop(arms_out)\n        _H.setdefault('bmap', {})[arm_name] = bmap\n        light_src = light_map_y1"),
    ("            db_def = (y20_norm / two)", "            db_def = mp.mpf(_F[arm_name][0]) * (y20_norm / two)"),
    ("            db_def += (y40_norm / two)", "            db_def += mp.mpf(_F[arm_name][1]) * (y40_norm / two)"),
    ("            b_oct_v = octupole_binding_zn(zi, ni)\n", "            b_oct_v = octupole_binding_zn(zi, ni)\n"
     "            _c = _H.setdefault('floor', {}).setdefault(arm_name, [0, 0])\n            _c[0] += sh_sph > sh_d + db_def\n            _c[1] += 1\n"),
]:
    assert src.count(a) == 1, a
    src = src.replace(a, b)
# One extra entry, so that the run stops as soon as the last arm is complete.
src = src.replace("for k in _F]\n", "for k in [*_F, 'end']]\n", 1)
if "raise SystemExit(main())" in src:
    src = src.replace('if __name__ == "__main__":', 'if __name__ == "never":')

sys.path[:0] = [str(NUC), str(NUC.parent)]
state: dict = {}
g = {"__name__": "t20_probe", "__file__": str(PROD), "_H": state, "_F": FACTORS, "_stop": stop}
exec(compile(src, str(PROD), "exec"), g)
try:
    g["main"]()
except Done:
    pass
out = {}
for k, f in FACTORS.items():
    a = state["arms"][k]
    drop = [float(state["bmap"][k][n] - state["bmap"]["K0"][n]) for n in state["bmap"]["K0"]]
    out[k] = {"factors_of_production_parts": list(f), **{m: str(a[m])[:12] for m in KEYS},
              "bulk_on_spherical_floor": int(state["floor"][k][0]), "bulk_nuclei": state["floor"][k][1],
              "max_binding_change_MeV": round(max(drop), 6), "min_binding_change_MeV": round(min(drop), 6)}
atomic_write_json(HERE / "t20-cost-sign.json", out, indent=1, ensure_ascii=True)
print(out)
