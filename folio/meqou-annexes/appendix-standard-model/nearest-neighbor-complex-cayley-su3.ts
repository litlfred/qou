import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:nearest-neighbor-complex-cayley-su3",
  lean: {
    ref: "qou:QOU.StandardModel.StrongCPNearestNeighborSU3.strong_cp_nearest_neighbor_su3_package",
  },
  title:
    "Nearest-neighbor complex skew-Cayley $\\mathrm{SU}(3)$ unitarity, strictly real positive bi-unitary quark-mass determinant, and coexistence of $\\bar{\\theta}_{\\mathrm{tree}} = 0$ with non-zero Jarlskog CP violation",
  uses: ["meqou-geometry-and-mass:thm:nearest-neighbor-skew-cayley-su3", 
    "meqou-foundations:def:gauge-action-groupoid",
    "prop:even-strand-generation",
    "prop:strand-slot-separates-gen1",
  ],
  cites: [
    "ellis-gaillard1979",
    "vafa-witten1984",
    "jarlskog1985",
    "kobayashi-maskawa1973",
  ],
  proofs: ["prf:nearest-neighbor-complex-cayley-su3"],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/standard_model/sm_row36_thetabar_n47_probe.py",
    witness:
      "computations/standard_model/sm-row36-thetabar-n47.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  tags: [
    "appendix",
    "standard-model",
    "strong-cp",
    "su3",
    "cayley-transform",
    "ckm",
    "jarlskog-invariant",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Proved at Stage T2 (`pre-transcription-audit.py --check` stage `T2`, `0` `t3_hits`, `0` `t4_hits`, `0` `sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports, `0` `[Field]` binders, `0` `field_simp`, `0` `Matrix`, `0` `ModuleCat`, `0` `classical`, `outside boundary: 0`) in `QOU/StandardModel/StrongCPNearestNeighborSU3.lean`: `GaussPair`, `Mat3G`, `Mat3G.det3_mul`, `Mat3G.det3_conjTranspose`, `det3_one_plus_skewGen3_general`, `nearest_neighbor_cayley_det_real_and_equal`, `one_plus_skew_mul_cayleyNumer3`, `nearest_neighbor_cayley_su3_unitarity_and_unit_det`, `nearest_neighbor_cayley_unitary_all_rows`, `biunitary_quark_mass_det_real_positive`, `ckm_cp_nonzero_coexists_with_zero_strong_cp`, `jarlskog_plaquette_nonzero_with_real_positive_mass_det_int`, `StrongCPNearestNeighborSU3Class`, and `strong_cp_nearest_neighbor_su3_package`. Companion 85-dps witness: `computations/standard_model/strong-cp-su3-audit.witness.json` (bean `qou-w6s1`).",
    },
  ],
});
