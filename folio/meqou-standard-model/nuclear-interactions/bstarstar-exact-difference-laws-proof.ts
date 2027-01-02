import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bstarstar-exact-difference-laws",
  of: "thm:bstarstar-exact-difference-laws",
  title:
    "Charge-exchange cancellation, fixed-$A$ isobar subtraction, modulo-$2$ $\\alpha$-chain parity analysis, and finite-band ring telescoping",
  uses: ["thm:bstarstar-exact-difference-laws"],
  lean: {
    ref: "qou:QOU.Nuclear.UnifiedHamiltonianDifferenceLaws.unified_bstarstar_difference_laws_package",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Machine-checked item-by-item at Stage T2 in `QOU/Nuclear/UnifiedHamiltonianDifferenceLaws.lean` (`0` `sorry`, `0` `[Field]` binders, `0` `field_simp`, `0` `Matrix`, `0` `ModuleCat`, `0` `classical`): Item 1 via `mirror_pair_isolates_yukawa_coulomb` and `mirror_doublet_cleared_site_coulomb`; Item 2 via `even_succ_beq`, `isobaric_beta_cancels_bulk`, `isobaric_beta_oddA_cancels_pairing`, and `isobaric_beta_evenA_staggering`; Item 3 via `alpha_step_parity_invariance_and_oddA_cancellation`, `alpha_evenA_pairing_envelope_bound`, and `alpha_magic_shell_cliff_jump`; Item 4 via `OrthogonalNuclearFunctional.addMassNumberChannel`, `massNumberChannel_preserves_mirror_and_beta`, and `zeroMeanBandSum_cleared`.",
    },
  ],
});
