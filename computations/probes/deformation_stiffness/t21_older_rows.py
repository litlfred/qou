"""T21 (PREREGISTRATION.md Addendum 3): the older comparison calculations with the proved deformation cost.

Usage: t21_older_rows.py CALC VARIANT OUTDIR, with VARIANT in K, C, F. The producer's source is patched in memory and its witness goes to
OUTDIR, so no committed file is written. T21 only reports.

The edits match the producers as they were before 2027-01-02 14:29Z, when the owner chose variant F and it went into their source. To run this again, check out
the producers from ddddd93021ba.
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
NUC = COMP / "nuclear"
HALF2, HALF4 = "(y20_norm / two)", "(y40_norm / two)"
SH2 = "(sh_tbl_skew4[zi] + sh_tbl_skew4[ni])"
# (source file, edits for C, extra edits for F); an edit is (old, new, number of occurrences)
CALC = {
    "davies_nix": (NUC / "davies_nix_droplet_qalpha_slope_probe.py",
                   [("db_def = half * c2_stiff * (b2 ** 2)", "db_def = -(five / (four * mp.pi)) * c2_stiff * (b2 ** 2)", 1)], None),
    "shared_alpha": (NUC / "shared_alpha_octupole_and_gm_spin_qbeta_probe.py",
                     [(f"db_def = {HALF2}", "db_def = -y20_norm", 1), (f"db_def += {HALF4}", "db_def -= y40_norm", 1)],
                     [("e_sym_val + sh_d + db_def + b_oct_v",
                       "e_sym_val + max(shell_2harm_value(zi, ni, zero, sh_mode_b), sh_d + db_def) + b_oct_v", 1)]),
    "atlas": (NUC / "unified_2548_nuclide_topological_atlas_weld_probe.py",
              [(f"db_def = {HALF2}", "db_def = -y20_norm", 1), (f"db_def += {HALF4}", "db_def -= y40_norm", 1)],
              [("e_sym_val + sh_d + db_def + b_oct_v",
                f"e_sym_val + max({SH2} if (zi < 215 and ni < 215) else zero, sh_d + db_def) + b_oct_v", 1)]),
    "surface": (NUC / "surface_symmetry_skin_and_alpha_quartet_probe.py",
                [(f"db_def = {HALF2}", "db_def = -y20_norm", 1), (f"db_def += {HALF4}", "db_def -= y40_norm", 1),
                 (f"+ {HALF2} * (c2_p - c2_d)", "- y20_norm * (c2_p - c2_d)", 1), (f"+ {HALF4} * (c4_p - c4_d)", "- y40_norm * (c4_p - c4_d)", 1)],
                [("            + sh_d\n            + db_def\n",
                  "            + max(eval_shell_damped(zi, ni, zero, harmonic_mode), sh_d + db_def)\n", 1)]),
    "coupled": (COMP / "standard_model" / "coupled_qou_beyond_sm_predictive_probe.py",
                [(f"db_def = {HALF2}", "db_def = -y20_norm", 1), (f"db_def += {HALF4}", "db_def -= y40_norm", 1)],
                [("+ sh_d + db_def + b_oct_v", f"+ max({SH2} if (zi < 215 and ni < 215) else zero, sh_d + db_def) + b_oct_v", 1)]),
    "nilsson": (NUC / "nilsson_oddodd_qbeta_and_translead_qalpha_probe.py",
                [('"virial", True, sh_tbl_sym, mp.mpf(0))', '"virial", True, sh_tbl_sym, y20_norm)', 1),
                 ('"virial", True, sh_tbl_skew4, mp.mpf(0))', '"virial", True, sh_tbl_skew4, y20_norm)', 1)],
                [("b_sh = sh_d - bw_fac", "b_sh = (lambda v: max(sh0, v) if bw_fac > 0 else v)(sh_d - bw_fac", 1),
                 ("* c2_bw * (b2_eff ** 2)\n", "* c2_bw * (b2_eff ** 2))\n", 1)]),
    "isobaric": (NUC / "isobaric_qbeta_wigner_tfs_probe.py",
                 [('"parabola", "skew4_1h", mp.mpf(0)', '"parabola", "skew4_1h", y20_norm', 1),
                  ('"droplet_par_vol_wigner", "skew4_2h", mp.mpf(0)', '"droplet_par_vol_wigner", "skew4_2h", y20_norm', 1),
                  ("                if is_y1:\n                    stiff_mid", '                if is_y1 or arm_name.startswith(("arm_3_", "arm_7_")):\n                    stiff_mid', 1)],
                 [("b_sh = sh_d - bw_fac", "b_sh = (lambda v: max(shell_damped_value(zi, ni, mp.mpf(0), sh_mode), v) if bw_fac > 0 else v)(sh_d - bw_fac", 1),
                  ("* c2_bw * (b2_eff ** 2)\n", "* c2_bw * (b2_eff ** 2))\n", 1)]),
    "c1bp8": (NUC / "dn2m_stage8_species_d_scored_probe.py",
              [(f"db_def = {HALF2}", "db_def = -y20_norm", 1), (f"db_def += {HALF4}", "db_def -= y40_norm", 1)], None),
    "c1bp20": (NUC / "dn2m_stage20_ln_fixed_point_probe.py",
               [(f"db_def = {HALF2}", "db_def = -y20_norm", 1), (f"db_def += {HALF4}", "db_def -= y40_norm", 1)], None),
}


def main(calc: str, variant: str, outdir: str) -> int:
    path, c_edits, f_edits = CALC[calc]
    src = path.read_text(encoding="utf-8")
    edits = {"K": [], "C": c_edits, "F": c_edits + (f_edits or [])}[variant]
    for a, b, n in edits:
        assert src.count(a) == n, (a, src.count(a))
        src = src.replace(a, b)
    assert src.count("output_dir=HERE") == 1
    src = src.replace("output_dir=HERE", "output_dir=_OUT").replace('SUMMARY_MD = HERE / "', 'SUMMARY_MD = _OUT / "')
    src = src.replace('if __name__ == "__main__":', 'if __name__ == "never":')
    out = Path(outdir) / f"{calc}-{variant}"
    out.mkdir(parents=True, exist_ok=True)
    sys.path[:0] = [str(path.parent), str(NUC), str(COMP)]
    g = {"__name__": "t21_probe", "__file__": str(path), "_OUT": out}
    exec(compile(src, str(path), "exec"), g)
    return g["main"]()


if __name__ == "__main__":
    raise SystemExit(main(*sys.argv[1:4]))
