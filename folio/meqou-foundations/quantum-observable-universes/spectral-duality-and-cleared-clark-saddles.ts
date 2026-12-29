import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:spectral-duality-and-cleared-clark-saddles",
  lean: {
    ref: "qou:QOU.Core.SpectralDualityAndClarkResolvent.spectral_duality_and_cleared_clark_saddles_package",
    validation: "leanok",
  },
  title:
    "Cleared Cauchy--Clark resolvent numerators, $q$-projective chart reciprocal duality, pre-Archimedean Cayley--Clark and compressed Toeplitz pullbacks, and alternating-sign interval saddle selection",
  uses: [
    "def:aether-parameter",
    "prop:spectral-chart-correspondence",
    "prop:q-laplacian-spectral-tower",
    "def:q-resolvent",
  ],
  cites: [
    "cima-matheson-ross2006",
    "cima-ross-wogen2008",
    "cima-garcia-ross-wogen2010",
    "garcia-putinar2005",
  ],
  proofs: ["prf:spectral-duality-and-cleared-clark-saddles"],
  tags: [
    "resolvent",
    "spectral-duality",
    "cauchy-transform",
    "clark-measures",
    "truncated-toeplitz",
    "q-laplacian",
    "saddle-exactness",
    "projective-line",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Pole non-collision over any commutative ring, where it was over an integral domain. Owner 2026-12-23: 'If a proof is over a field, reprove COMMRING r'." },
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Machine-checked pre-fibre at Stage `T2` over `[CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports, `0` `[Field]` binders, `0` `field_simp`, `0` `Matrix`/`ModuleCat` imports, `0` `classical`) in `QOU/Core/SpectralDualityAndClarkResolvent.lean`: `poleProd_eq_mul_lagrangeHat`, `cleared_resolvent_fraction_identity`, `clearedCauchyNumerator_eval_pole`, `clearedCauchyNumerator_eval_pole_ne_zero`, `derivative_poleProdPoly_eq_sum_lagrangeHatPoly`, `endpoint_sign_alternation`, `adjacent_poles_strict_opposite_sign`, `spectral_chart_reciprocal_poleProd`, `spectral_chart_reciprocal_clearedCauchy`, `clarkJet_satisfies_cleared_cayley`, `clarkJet_uniqueness_and_inverse_recovery`, `preArchimedean_clark_filtration_continuity`, `toeplitz_reversal_eq_transpose`, `toeplitz_interior_shift_displacement_zero`, `toeplitz_uniquely_determined_by_first_row_and_col`, `formalCauchyJet_atomic_cleared_resolvent`, `multiAtom_cleared_cauchy_jet_bridge`, `qLaplacianPoles_strictMono`, `qLaplacian_cleared_cauchy_interlacing_saddles`, and `spectral_duality_and_cleared_clark_saddles_package` (closing `qou-sdx0` exact interval root selection and `qou-0pkv` non-tautological Cauchy--Clark residue evaluation).",
    },
  ],
});
