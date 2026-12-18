import { proof } from "../../schema/builders";

export default proof({
  label: "prf:garside-amphichirality-and-strong-cp-vanishing",
  of: "thm:garside-amphichirality-and-strong-cp-vanishing",
  title:
    "Garside half-twist generator flip in $B_3$, explicit $6$-basis multiplication and mirror equivariance in $H_3(R, q)$, three-step Chebyshev induction, and ordered-ring binomial positivity",
  uses: [
    "thm:garside-amphichirality-and-strong-cp-vanishing",
    "prop:sl-n-color-framing",
  ],
  lean: {
    ref: "qou:QOU.EightfoldWay.GarsideAmphichiralityAndTreeLevelStrongCpVanishing.ocneanuTraceLevelNCleared_gluonZPow_bar_even",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-17",
      body: "Machine-checked clause-by-clause in `QOU/EightfoldWay/GarsideAmphichiralityAndTreeLevelStrongCpVanishing.lean`: Clause 1 via `ArtinBraid3Presentation.amphichiralConjW_mirrorHom_and_anti_zpow` and `braid3Eq_amphichiral_gluonWordZPow`; Clause 2 via `ocneanuTraceCleared_conj`, `ocneanuTraceCleared_mirrorIso`, `ocneanuTraceLevelNCleared_gluonZPow_bar_even`, and `level2_and_level3_gluonZPow_bar_odd_zero`; Clause 3 via `gluonUnit_and_inv_cubic_annihilator` and `level2_and_level3_gluonZPow_chebyshev_closed_form`; Clause 4 via `single_chiral_t29_bar_odd_positive_vs_balanced_singlet_zero`, `single_chiral_t29_bar_odd_closed_forms` and `balanced_mirror_pair_bar_odd_zero`.",
    },
  ],
});
