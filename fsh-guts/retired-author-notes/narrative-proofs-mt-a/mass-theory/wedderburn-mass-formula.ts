import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:wedderburn-mass-formula",
  uses: [
    "prop:three-parameters-wedderburn",
    "prop:atomic-mass-gb-nf",
    "def:atomic-braid",
    "conj:binding-scale-catalan",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Hidden hypotheses named (owner card, group B statement fixes): the mass formula is now stated as a definition resting on (W) the weights -2[3]_q and h_A^2 are choices, and (C) alpha = m_e x 8G is conditional on conj:binding-scale-catalan; the proved content is the extremal-block correspondence of Phi_1, Phi_2, Phi_3. The Lean atomicMass is a definition with free beta_2, beta_3, which matches the definitional reading; the block correspondence is not formalised." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean reference `atomicMass` is a definition of $Z m_p + N m_n + Z m_e + \\alpha(\\Phi_1 + \\beta_2\\Phi_2 + \\beta_3\\Phi_3)$ with free coefficients $\\beta_2, \\beta_3$ and free invariants, not a theorem; the coefficients $-2[3]_q$ and $h_A^2$, the transfer-matrix formulas for $\\Phi_1, \\Phi_2, \\Phi_3$ and their correspondence with the extremal Wedderburn blocks are not formalised." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): the quantum 3-integer   ([degree-2 weight](#prop:degree-two-baryon-weight)),*" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([degree-2 weight](#prop:degree-two-baryon-weight))" },
    { kind: "note", date: "2026-11-21", body: "Moved out of the prose by the voice-leak drain (qou-d4kh, W14b, 2026-11-21): Lean names for the facts stated in the prose: `extremal_exhausts_iff_n_le_three` (extremal blocks exhaust the partition lattice iff n ≤ 3), `non_extremal_irreps_at_n_eq_four`, `adjacentChain_twice_lt_allPairs_twice`, and `QOU.Mass.WedderburnMassFormulaCoefficients.beta3_of_beta2` (2β₃ + β₂ + 6 = 0)." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([degree-2 weight](#prop:degree-two-baryon-weight))" },
  ],
  title: "Three-invariant atomic mass formula",
  lean: { ref: "qou:QOU.WedderburnMass.atomicMass",
    validation: "not_checked",
  },
});
