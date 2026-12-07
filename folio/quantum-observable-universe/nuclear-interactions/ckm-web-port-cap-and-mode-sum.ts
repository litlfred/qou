import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ckm-web-port-cap-and-mode-sum",
  lean: {
    ref: "qou:QOU.Nuclear.CKMWebPortCapAndModeSumBlock.ckm_web_port_cap_and_mode_sum_full",
    validation: "leanok",
  },
  title:
    "Cautis--Kamnitzer--Morrison $\\mathfrak{sl}_3$ web port-cap discharge, $S_3/S_4$ permutation invariance, and division-free $\\mathrm{Li}_{-2}$ orbital mode sum",
  uses: [
    "def:aether-parameter",
  ],
  cites: [
    "cautis-kamnitzer-morrison2014",
    "morrison-peters-snyder2017",
    "bressler-nest-tsygan2002a",
  ],
  proofs: ["prf:ckm-web-port-cap-and-mode-sum"],
  tags: [
    "sl3-webs",
    "skew-howe-duality",
    "port-cap",
    "permutation-invariance",
    "polylogarithm",
    "nuclear-binding",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-02",
      body:
        "Proved over `[CommRing R]`, `PowerSeries ℚ`, and strict ordered fields `[Field K] [LinearOrder K] [IsStrictOrderedRing K]` (`0` `sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports) in `QOU/Nuclear/CKMWebPortCapAndModeSum.lean`: `ckm_ket_vs_density_port_cap`, `siteIncidentSum_eq_two_mul_unorderedBondSum`, `mul_cap3Strand_le_three`, `ckm_discharges_three_strand_port_cap`, `qTwo_sq_sub_qThree`, `ckmCircleTrace_eq_qThree`, `ckmTadpoleTrace_eq_zero`, `ckmBigonGen_sq`, `ckm_elliptic_square_reduction`, `perm_cards_and_braid_ordering_count`, `sphericalCompleteWeb_perm_invariant`, `port_det_perm_invariant`, `mps_s3_s4_k3_k4_invariance`, `orbitalModeSum_finite_identity`, `polylogNegTwoSeries_identities`, `modeSumMultiplierM1_closed`, and `modeSumMultiplierM1_proton_bracket`.",
    },
  ],
});
