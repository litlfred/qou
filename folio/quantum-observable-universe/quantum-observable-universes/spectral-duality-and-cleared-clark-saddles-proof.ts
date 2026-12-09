import { proof } from "../../schema/builders";

export default proof({
  label: "prf:spectral-duality-and-cleared-clark-saddles",
  of: "thm:spectral-duality-and-cleared-clark-saddles",
  title:
    "Cofactor pole factorization, reciprocal chart homogenization, triangular Cayley--Clark jet induction, shift-displacement boundary induction, and ordered-ring parity alternation",
  uses: ["thm:spectral-duality-and-cleared-clark-saddles"],
  lean: {
    ref: "qou:QOU.Core.SpectralDualityAndClarkResolvent.spectral_duality_and_cleared_clark_saddles_package",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Machine-checked clause-by-clause in `QOU/Core/SpectralDualityAndClarkResolvent.lean` (`0` `sorry`, `0` `[Field]` binders, `0` `field_simp`, `0` `classical`, standard axioms only): Item 1 via `poleProd_eq_mul_lagrangeHat`, `cleared_resolvent_fraction_identity`, `clearedCauchyNumerator_eval_pole`, `derivative_poleProdPoly_eq_sum_lagrangeHatPoly`, and `clearedCauchyNumerator_eval_pole_ne_zero`; Item 2 via `spectral_chart_reciprocal_poleProd`, `spectral_chart_reciprocal_clearedCauchy`, `formalCauchyJet_atomic_cleared_resolvent`, and `multiAtom_cleared_cauchy_jet_bridge`; Item 3 via `clarkJet_satisfies_cleared_cayley`, `clarkJet_uniqueness_and_inverse_recovery`, and `preArchimedean_clark_filtration_continuity`; Item 4 via `toeplitz_reversal_eq_transpose`, `toeplitz_interior_shift_displacement_zero`, `toeplitz_uniquely_determined_by_first_row_and_col`, `qBalNat_recurrences_and_telescoping`, `endpoint_sign_alternation`, `adjacent_poles_strict_opposite_sign`, and `qLaplacian_cleared_cauchy_interlacing_saddles`.",
    },
  ],
});
