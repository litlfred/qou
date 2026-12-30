import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:wigner-coefficient-from-channel-split",
  lean: {
    ref: "qou:QOU.Nuclear.WignerEveryItem.wigner_coefficient_every_item",
  },
  title:
    "The isospin coefficient of the contact energy from the spin--isospin channel split",
  uses: [
    "prop:spin-isospin-edge-channel-split",
  ],
  cites: [
    "wigner1937",
  ],
  proofs: ["prf:wigner-coefficient-from-channel-split"],
  tags: [
    "wigner-su4",
    "spin-isospin",
    "symmetry-energy",
    "bond-network",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Nuclear.WignerEveryItem.wigner_coefficient_every_item (QOU/Nuclear/WignerCoefficientEveryItem.lean). New proofs: four equal rows force S = T = 0 (four_rows_spin_isospin in BraidKnotOctonion/FourEqualRows.lean, over every abelian group without torsion); at most four rows, and existence of the state with rows (m+T, m+T, m, m), S = 0 and isospin T (HasShape.rows, exists_state in BraidKnotOctonion/SpechtStates.lean); the su(4) Casimir operator (fourCasimir_eq). Contact counting stays a hypothesis (IsContact). Axioms propext, Classical.choice, Quot.sound at most. Issue #21304." },
    { kind: "status", date: "2026-12-23", body: "(Superseded 2026-12-28.) The leading-order count $N_{\\mathrm{even}} \\le 3A^2/16 + O(A)$ is replaced by the exact count and the energy for every shape: `even_count_exact`, `contact_energy_exact`, `defect_two_pairs`, `defect_nonneg`, `defect_eq_zero_iff` in `QOU/Nuclear/EvenPairCount.lean` (over a commutative ring, order only for the sign). The earlier text read the isospin part on the balanced shape; that shape has $S = T = 0$, so the reading is now made on the rows $(m+T, m+T, m, m)$. That this shape carries $(S, T) = (0, T)$ is the classical supermultiplet decomposition, not formalised here." },
    { kind: "caveat", date: "2026-12-23", body: "RT-3 pass 35 (owner card 2026-12-23, \"Fix all 43, one PR\"): the leading-term count is corrected. A spin–isospin shape has at most four rows, so $N_{\\mathrm{even}} \\le 3A^2/16 + O(A)$ (equality on the balanced shape), not $A^2/4 + O(A)$; hence $\\kappa_W = 2z\\Delta/3$, which is $\\tfrac{32}{3}(w_{pn} - w_{\\mathrm{like}})$ at $z = 12$, not $8(w_{pn} - w_{\\mathrm{like}})$. Item 4 and `kappa_W_from_edge_weights` now carry $3\\kappa_W = 2z\\Delta$. Downstream runs that used $\\kappa_W = 8(w_{pn} - w_{\\mathrm{like}})$ (computations/nuclear/RESULTS_wigner_kappa_w_three_arms.md, its preregistration, and surface_symmetry_skin_and_alpha_quartet_probe.py) are preregistered and are not edited. Owner card 2026-12-23, \"Fix both, report the miss\": the three arms were preregistered again at the corrected coefficient (computations/nuclear/PREREGISTRATION_wigner_kappa_w_corrected_coefficient.md) and run (RESULTS_wigner_kappa_w_corrected_coefficient.md). At $\\kappa_W = 5.1496$ MeV every arm is still far worse than the production symmetry term (best binding median 2.56 % against 0.754 %), so the 2026-12-11 conclusion stands." },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Owner cards 2026-12-11: \"Yes, derive κ_W then 3 arms (Recommended)\"; \"derive.  not fit\"; edge-weight reading \"Yes, that reading (Recommended)\". Bean qou-8d6i. Proved over a commutative ring in `QOU/Nuclear/WignerCoefficientFromChannelSplit.lean` (`even_projector_split`, `contact_energy`, `kappa_W_from_edge_weights`; 0 `sorry`, standard axioms, no division). The pair-sum identities (Dirac exchange identity; transposition class sum acts by content) are proved for every nucleon state in `QOU/Nuclear/NucleonPairSums.lean`. Contact counting is the owner's edge-weight reading applied to a whole nucleus. Results resting on it are Conditional on that reading.",
    },
  ],
});
