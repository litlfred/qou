import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ckm-web-port-cap-and-mode-sum",
  lean: {
    ref: "qou:QOU.Nuclear.CKMWebPortCapAndModeSum.ckm_discharges_three_strand_port_cap",
    validation: "leanok",
  },
  title:
    "Cautis--Kamnitzer--Morrison $\\mathfrak{sl}_3$ web port-cap discharge, $S_3/S_4$ permutation invariance, and division-free $\\mathrm{Li}_{-2}$ orbital mode sum",
  uses: [
    "meqou-foundations:prop:sl3-web-port-budget-and-polylog-moment",
    "meqou-foundations:def:aether-parameter",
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
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \", with no Lean\" (the numerical evaluation is not machine-checked)." },
    { kind: "note", date: "2026-12-11", body: "Owner card 2026-12-11, verbatim \"Extend the Dec 7 rule to all\": the q0-window theorems queued on 2026-12-07 are retired to fsh-guts (retired-lean/q0-windows-2026-12-11); the evaluation at the input q_0 stays in prose with no Lean." },
    { kind: "note", date: "2026-12-07", body: "Owner card 2026-12-07 (q0 window): the bounds 1760 < Li_{-2}(q^{-1}) < 1761 and 1954 < M_1(q) < 1955 on 1109978/10^6 <= q <= 1109979/10^6 are now the paragraph 'Evaluation at the input q_0', an evaluation with no Lean. Item 3 is backed by orbitalModeSum_finite_identity, polylogNegTwoSeries_identities and modeSumMultiplierM1_closed; modeSumMultiplierM1_proton_bracket is no longer cited by the block and is queued for the Recycle Bin with the other q0-only theorems." },
    {
      kind: "status",
      date: "2026-12-02",
      body:
        "Proved over `[CommRing R]`, `PowerSeries ℚ`, and strict ordered fields `[Field K] [LinearOrder K] [IsStrictOrderedRing K]` (`0` `sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports) in `QOU/Nuclear/CKMWebPortCapAndModeSum.lean`: `ckm_ket_vs_density_port_cap`, `siteIncidentSum_eq_two_mul_unorderedBondSum`, `mul_cap3Strand_le_three`, `ckm_discharges_three_strand_port_cap`, `qTwo_sq_sub_qThree`, `ckmCircleTrace_eq_qThree`, `ckmTadpoleTrace_eq_zero`, `ckmBigonGen_sq`, `ckm_elliptic_square_reduction`, `perm_cards_and_braid_ordering_count`, `sphericalCompleteWeb_perm_invariant`, `port_det_perm_invariant`, `mps_s3_s4_k3_k4_invariance`, `orbitalModeSum_finite_identity`, `polylogNegTwoSeries_identities`, and `modeSumMultiplierM1_closed`.",
    },
  ],
});
