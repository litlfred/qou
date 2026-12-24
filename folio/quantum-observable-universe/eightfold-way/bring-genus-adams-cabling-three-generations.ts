import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:bring-genus-adams-cabling-three-generations",
  lean: {
    ref: "qou:QOU.EightfoldWay.Wall2AdamsCabling.bring_seifert_adams_primitive_generations_eq_three",
    validation: "leanok",
  },
  title:
    "Bring genus-$4$ Seifert ceiling, Chebyshev--Adams trace cabling semigroup $V_a \\circ V_b = V_{ab}$, Seifert satellite Alexander factorisation of $T(2, 9)$, and derivation of $N_{\\mathrm{gen}} = 3$ cabling-indecomposable generations",
  uses: [
    "def:aether-parameter",
    "rem:dictionary-flavor-layer",
    "prop:torus-link-t2n-genus",
  ],
  cites: [
    "bring1786",
    "klein1884ikosaeder",
    "seifert1935",
    "jones1987",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/eightfold_way/sm_wall2_three_gen_bring_adams_cabling_probe.py",
    witness:
      "computations/eightfold_way/sm-wall2-three-gen-bring-adams-cabling.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  proofs: ["prf:bring-genus-adams-cabling-three-generations"],
  tags: [
    "eightfold-way",
    "three-generations",
    "brings-surface",
    "cabling",
    "alexander-polynomial",
    "chebyshev-polynomials",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-17",
      body: "Machine-checked over `[CommRing R]`, `[CommRing R] [Nontrivial R]`, and `[CommRing R] [IsDomain R]` (`0` `sorry`, `0` custom axioms, `0` `[Field]`, `0` `Matrix`, `0` `classical`, `0` `ℝ`/`ℂ` imports) in `QOU/EightfoldWay/ThreeGenerationBringGenusAndAdamsCablingPrimitivity.lean`: `torusTwoStrand_one_component_iff_odd`, `odd_torus_bring_seifert_window_iff`, `adamsLucas_laurent`, `adamsLucasPoly_mul_add_sub`, `adamsLucasPoly_comp`, `adamsLucasPoly_three_and_nine_cabling`, `isAdamsCablingDecomposable_iff_not_prime`, `not_isMonicPolyDecomposable_of_prime`, `not_anyPolyDecomposable_of_prime_domain`, `bring_seifert_adams_primitive_generations_eq_three`, `torusAlexPoly_eval_neg_sq`, `torusAlexPoly_nine_satellite_cabling`, and `eisenstein_shifted_torusAlexPoly_3_5_7`, with zero-instance premise carrier `BringSeifertVsHolomorphicAutGenerationPremise`. Certified at 85 decimal places (`q0Anchor = 'proton'`, `0` float64, `0` fitted parameters) in `computations/eightfold_way/sm-wall2-three-gen-bring-adams-cabling.witness.json` (audit: `docs/audits/2026-12-17-sm-wall2-three-gen-bring-adams-cabling.md`).",
    },
  ],
});
