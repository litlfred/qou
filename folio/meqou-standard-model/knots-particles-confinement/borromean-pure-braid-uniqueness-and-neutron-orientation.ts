import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:borromean-pure-braid-uniqueness-and-neutron-orientation",
  lean: {
    ref: "qou:QOU.StandardModel.BorromeanPureBraidUniquenessAndNeutronOrientationN26.coupled_n5_n26_orientation_and_beta_threshold",
    validation: "leanok",
  },
  title:
    "Exhaustive length-$\\le 6$ zero-linking pure-braid uniqueness of the four chiral Borromean cubes, reduced Burau trace defect, and Galois weight-sector neutron--proton sign lock",
  uses: [
    "meqou-foundations:def:aether-parameter",
    "def:borromean-baryon",
    "def:lepton",
  ],
  cites: [
    "rolfsen",
    "kassel2008",
    "jones1987",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/standard_model/ntable_tier2_n26_borromean_orientation_probe.py",
    witness:
      "computations/standard_model/ntable-tier2-n26-borromean-orientation.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  proofs: ["prf:borromean-pure-braid-uniqueness-and-neutron-orientation"],
  tags: [
    "borromean",
    "baryon",
    "braid-group",
    "burau-representation",
    "beta-decay",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-17",
      body: "Machine-checked over `[Group G]`, `[CommRing R]`, and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `[Field]`, `0` `Matrix`, `0` `classical`, `0` `ℝ`/`ℂ` imports) in `QOU/StandardModel/BorromeanPureBraidUniquenessAndNeutronOrientationN26.lean` (`mem_freelyReducedWordsOfLen_iff`, `zero_linking_pure_len_one_to_five_impossible`, `zero_linking_pure_len_six_iff`, `evalB3Word_eq_one_of_mem_artinIdentityWords6`, `borromean_garside_conjugate_inv`, `all_borromeanCubeWords6_conjugate`, `borromeanCubeWords6_burau_trace_and_det`, `borromeanCubeWords6_burau_ne_one_of_one_lt`, `borromeanPolyP_eq_neg_q6_mul_coreT`, `borromeanCoreT_pos_and_polyP_neg_on_patch_cone`, `coupled_n5_n26_orientation_and_beta_threshold`). Certified at 85 decimal places (`q0Anchor = 'proton'`, `0` float64, `0` fitted parameters, `selected = 'none'`) in `computations/standard_model/ntable-tier2-n26-borromean-orientation.witness.json`.",
    },
  ],
});
