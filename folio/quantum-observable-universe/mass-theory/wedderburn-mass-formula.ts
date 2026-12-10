import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:wedderburn-mass-formula",
  uses: [
    "prop:three-parameters-wedderburn",
    "def:transfer-matrix-operator",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-10", body: "Neutral statement (owner card 2026-12-10, \"Split the mass formulas\"): the theorem is stated for any braid word with typed crossings; its reading on the atomic braid (constituent masses, scale alpha = m_e x 8G conditional on conj:binding-scale-catalan, the particle motivation of the weights) is rem:wedderburn-functional-atomic-reading. The functional W_alpha is the alpha-term of the Lean atomicMass, i.e. atomicMass p 0 0 inv; the Lean is unchanged and still carries the constituent-mass fields m_p, m_n, m_e of the reading." },
    { kind: "note", date: "2026-12-07", body: "The functional is a definition resting on (W) the weights -2[3]_q and h_A^2, which are choices; the proved content is the extremal-block correspondence of Phi_1, Phi_2, Phi_3 and the relation 2 beta_3 + beta_2 + 6 = 0. The Lean atomicMass is a definition with free beta_2, beta_3; the block correspondence is not formalised." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean reference `atomicMass` is a definition of $Z m_p + N m_n + Z m_e + \\alpha(\\Phi_1 + \\beta_2\\Phi_2 + \\beta_3\\Phi_3)$ with free coefficients $\\beta_2, \\beta_3$ and free invariants, not a theorem; the coefficients $-2[3]_q$ and $h_A^2$, the transfer-matrix formulas for $\\Phi_1, \\Phi_2, \\Phi_3$ and their correspondence with the extremal Wedderburn blocks are not formalised." },
    { kind: "note", date: "2026-11-21", body: "Lean names for the facts stated in the prose: `extremal_exhausts_iff_n_le_three` (extremal blocks exhaust the partition lattice iff n ≤ 3), `non_extremal_irreps_at_n_eq_four`, `adjacentChain_twice_lt_allPairs_twice`, and `QOU.Mass.WedderburnMassFormulaCoefficients.beta3_of_beta2` (2β₃ + β₂ + 6 = 0)." },
  ],
  title: "Three-invariant Wedderburn functional of a transfer chain",
  lean: { ref: "qou:QOU.WedderburnMass.atomicMass",
    validation: "not_checked",
  },
});
