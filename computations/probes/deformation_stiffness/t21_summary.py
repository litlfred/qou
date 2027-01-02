"""Collect the T21 witnesses (t21_older_rows.py) into t21-older-rows.json: the row figures for variants K, C, F. Usage: t21_summary.py OUTDIR."""
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[2] / "tools" / "qou-substrate" / "python"))
from qou_substrate.witness import atomic_write_json  # noqa: E402

AB, DN = "ablation_arms/", "zero_fit_hamiltonian_arms/"
WKB = "wkb_6_emitter_prolate_BCS_median_abs_dex"
CB = "neutral_atomic_comparison_boundary/profiles/tfsd_roberts_dirac_schwinger/"
ROWS = [
    ("Davies-Nix, binding, Q_beta and Q_alpha, prolate arm", "davies_nix", DN + "arm_3_full_w5n1_davies_nix_droplet_ms_prolate",
     ["binding_median_pct", "binding_mean_pct", "qbeta_median_pct", "qalpha_all_median_abs_rel_err_pct",
      "qalpha_heavy_A_ge_150_median_abs_rel_err_pct", "Q_alpha_208Pb_MeV"]),
    ("Davies-Nix, lower-energy shape", "davies_nix", DN + "arm_5_lowest_energy_shape",
     ["binding_median_pct", "binding_mean_pct", "qbeta_median_pct", "qalpha_all_median_abs_rel_err_pct",
      "qalpha_heavy_A_ge_150_median_abs_rel_err_pct", "Q_alpha_208Pb_MeV"]),
    ("Nilsson attenuation, skewness 4", "nilsson", AB + "arm_3_nilsson_gm_strutinsky_skew4",
     ["binding_2542_median_pct", "binding_2542_mean_pct", "qbeta_1009_median_pct", "qalpha_heavy_A_ge_150_median_pct", WKB, "Q_alpha_208Pb_derived_MeV"]),
    ("Nilsson attenuation, symmetric shell", "nilsson", AB + "arm_2_gallagher_moszkowski_sym_shell", ["qbeta_1009_median_pct"]),
    ("Shared A-4, single Yukawa", "shared_alpha", AB + "arm_4_shared_a4_y1_coulomb_octupole_hexadecapole",
     ["binding_2542_median_pct", "binding_2542_mean_pct", "qbeta_1009_median_pct", "qalpha_1051_median_pct", "qalpha_heavy_A_ge_150_median_pct",
      WKB, "Q_alpha_208Pb_derived_MeV"]),
    ("Shared A-4, double Yukawa", "shared_alpha", AB + "arm_3_shared_a4_octupole_y30_hexadecapole_y40",
     ["qalpha_1051_median_pct", WKB, "Q_alpha_208Pb_derived_MeV"]),
    ("Signed Lande-Nordheim, composite Q_beta", "shared_alpha", AB + "arm_7_gm_signed_lande_nordheim_spin_projected",
     ["binding_2542_median_pct", "qbeta_1009_median_pct"]),
    ("3D Lande-Nordheim, six emitters", "shared_alpha", "table_34a_6_emitter_3d_benchmarks", ["derived_3D_arm6_vs_gs_median_pct"]),
    ("Atlas weld, binding and composite Q_beta", "atlas", AB + "arm_1_unified_topological_weld_y1",
     ["binding_2548_median_pct", "binding_2548_mean_pct", "rest_mass_2548_median_pct", "qbeta_1013_unified_median_pct", "qbeta_1009_canonical_median_pct"]),
    ("Hellmann-Feynman Nilsson, parabola arm", "isobaric", AB + "arm_3_shared_a_hf_nilsson_ln_parabola_no_wigner", ["qbeta_1009_median_pct"]),
    ("Hellmann-Feynman Nilsson, single-Yukawa arm", "isobaric", AB + "arm_10_single_yukawa_shared_a_hf_sym_virial_su4_ln_tfs_y20_bw",
     ["qbeta_1009_median_pct", "binding_2542_median_pct"]),
    ("Two-harmonic damping", "isobaric", AB + "arm_7_shared_a_hf_2harm_strutinsky_vol_wigner_ln_tfs", [WKB]),
    ("Second harmonic + K4 quartet", "surface", AB + "arm_4_strutinsky_2h_table_and_k4_quartet",
     ["qalpha_1051_median_pct", "qalpha_band_A150_to_179_median_pct", "qalpha_band_A180_to_209_median_pct", "qalpha_mid_544_A150_to_209_median_pct",
      "Q_alpha_208Pb_derived_MeV"]),
    ("Hartree-Thomas-Fermi-Scott, Q_beta", "coupled", CB + "qbeta_1009", ["median_rel_err_pct"]),
    ("Hartree-Thomas-Fermi-Scott, Q_alpha", "coupled", CB + "qalpha_1051_and_wkb6/w8a1_arm3_davies_nix_octupole_hexadecapole",
     ["qalpha_1051_median_pct", "qalpha_heavy_actinide_A_ge_220_median_pct", "wkb_6_emitter_median_abs_dex"]),
    ("c1bP, binding and Q_alpha", "c1bp8", "arms/c1bP_thomas", ["binding_2548_median_pct", "qalpha_1051_median_pct"]),
    ("c1bP, two-mass Q_beta", "c1bp20", "arms/c1bP_thomas", ["qbeta_1009_two_mass_median_pct"]),
]


def main(outdir: str) -> None:
    data = {}
    for c in sorted({r[1] for r in ROWS}):
        for v in "KCF":
            hits = list((Path(outdir) / f"{c}-{v}").glob("*.witness.json"))
            if hits:
                data[c, v] = json.loads(hits[0].read_text(encoding="utf-8"), parse_float=str)["data"]
    out = []
    for name, c, path, keys in ROWS:
        figures = {}
        for k in keys:
            figures[k] = {}
            for v in "KCF":
                if (c, v) in data:
                    d = data[c, v]
                    for part in path.split("/"):
                        d = d[part]
                    figures[k][v] = str(d[k])[:10]
        out.append({"row": name, "calculation": c, "figures": figures})
    atomic_write_json(HERE / "t21-older-rows.json", out, indent=1, ensure_ascii=True)
    for r in out:
        for k, f in r["figures"].items():
            print(f"{r['row']:<56}{k:<46}", *[f"{f.get(v, '-'):>10}" for v in "KCF"])


if __name__ == "__main__":
    main(sys.argv[1])
