import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:maximal-torus-kms-csco-and-sl3-modular",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.MaximalTorusWeightCompletenessAndSl3ModularN46.csco_process_times_clock_complete_iff_rank_two",
    validation: "leanok",
  },
  title:
    "Intrinsic KMS modular clock $U_* = E^{-\\mathsf{T}} E$ Cayley--Hamilton span, joint Temperley--Lieb process-times-clock CSCO rank-two completeness, Reeb spinor neutral-vector obstruction at $n = 3$, and division-free $\\mathrm{SL}_3(\\mathbb{Z}[q, q^{-1}])$ companion independence",
  uses: [
    "def:aether-parameter",
    "def:bar-involution",
    "thm:borromean-character-fibre",
  ],
  cites: [
    "temperley-lieb1971",
    "woronowicz1987",
    "bichon2003",
    "bichon-derijdt-vaes2006",
    "etingof-gelaki-nikshych-ostrik2015-tensor-categories",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/standard_model/ntable_n46_torus_weight_sl3_modular_probe.py",
    witness:
      "computations/standard_model/ntable-n46-torus-weight-sl3-modular.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  proofs: ["prf:maximal-torus-kms-csco-and-sl3-modular"],
  tags: [
    "temperley-lieb",
    "fibre-functor",
    "kms-modular-operator",
    "quantum-automorphism",
    "csco-completeness",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-17",
      body: "Machine-checked over `[CommRing R]`, `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `[AddCommMonoid W]`, and `ℤ` (`0` `sorry`, `0` custom axioms, `0` `[Field]`, `0` `Matrix`, `0` `classical`, `0` `ℝ`/`ℂ` imports) in `QOU/BraidsAndKnots/MaximalTorusWeightCompletenessAndSl3ModularN46.lean`: `cayley_hamilton_sym2_clock_span_bound`, `universal_rank3_kms_clock_cubic_and_degree5_tensor_collapse`, `csco_process_times_clock_complete_iff_rank_two`, `vandermonde_kms_clock_triplet_det`, `gelfand_tsetlin_times_kms_clock_resolves_all_strands`, `reeb_neutral_vector_on_fundamental_strand`, `companionE_three_strand_tl_and_yang_baxter`, `companionModularM_spectrum_and_fixed_vector`, and `kms_hecke_alignment_forces_rank_two`. Certified at 85 decimal places (`q0Anchor = 'proton'`, `0` float64, `0` fitted parameters) in `computations/standard_model/ntable-n46-torus-weight-sl3-modular.witness.json`.",
    },
  ],
});
