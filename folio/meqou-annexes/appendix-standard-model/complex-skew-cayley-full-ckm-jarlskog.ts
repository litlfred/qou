import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:complex-skew-cayley-full-ckm-jarlskog",
  lean: {
    ref: "qou:QOU.StandardModel.ComplexSkewCayleyJarlskog.complex_skew_cayley_jarlskog_package",
  },
  title:
    "Two-sector nearest-neighbor complex skew-Cayley $\\mathrm{SU}(3)$ CKM product, $|V_{ub}|$ phase interference, and strict maximization of Jarlskog CP violation at $\\varphi_1 = \\pi / 2$",
  uses: ["meqou-geometry-and-mass:thm:two-sector-skew-cayley-quartet-max", 
    "meqou-foundations:def:gauge-action-groupoid",
    "prop:even-strand-generation",
    "prop:strand-slot-separates-gen1",
    "prose:sm-params-ckm",
  ],
  cites: [
    "cabibbo1963",
    "kobayashi-maskawa1973",
    "wolfenstein1983",
    "fritzsch-xing1995",
    "fritzsch-xing2000",
  ],
  proofs: ["prf:complex-skew-cayley-full-ckm-jarlskog"],
  tags: [
    "appendix",
    "standard-model",
    "ckm",
    "cp-violation",
    "jarlskog-invariant",
    "su3",
    "cayley-transform",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Proved at Stage T2 (`pre-transcription-audit.py --check` stage `T2`, `0` `t3_hits`, `0` `t4_hits`, `0` `sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports, `0` `[Field]` binders, `0` `field_simp`, `0` `Matrix`, `0` `ModuleCat`, `0` `classical`) in `QOU/StandardModel/ComplexSkewCayleyJarlskog.lean`: `CkmGauss`, `CkmMat3`, `two_sector_ckm_unitarity_and_real_cube_det`, `ckm_v12_and_v13_exact_entries`, `ckm_v12_v13_phase_interference_and_quadrature`, `jarlskog_plaquette_subblock_equality`, `ckm_offdiag_and_jarlskog_linear_in_sin_phi1`, `jarlskog_strict_max_at_orthogonal_complex_structure`, `ComplexSkewCayleyJarlskogClass`, `complexSkewCayleyJarlskogClass_consistent_int`, and `complex_skew_cayley_jarlskog_package`.",
    },
  ],
});
