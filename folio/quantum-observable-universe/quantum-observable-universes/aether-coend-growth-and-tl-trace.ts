import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:aether-coend-growth-and-tl-trace",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.FibreRankTwoAndE0Closure.fibre_rank_two_and_e0_closure_package",
  },
  title:
    "Categorical exterior-unit $\\mathrm{SU}_q(2)$ trace pin, cubic Gelfand--Kirillov growth of the matrix-coefficient aether coend, and scale-chart separation of Convention U-1 from $E_0$",
  uses: [
    "def:quantum-observable-universe",
    "conj:fibre-rank-naturality",
    "conj:fibre-polynomial-growth",
    "prop:transcription-fibre-rank-two",
    "thm:aether-as-observer-colimit",
  ],
  cites: [
    "bichon2003",
    "walton-wang2016",
    "chirvasitu-walton-wang2019",
  ],
  proofs: ["prf:aether-coend-growth-and-tl-trace"],
  tags: [
    "fibre-functor",
    "growth",
    "temperley-lieb",
    "ocneanu-trace",
    "coend",
    "energy-scale",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Closes structural derivation-gap beans `qou-ihvf` and `qou-b7w0` at Stage T2 (`QOU/BraidsAndKnots/FibreRankTwoAndE0Closure.lean`, `0` `sorry`, `0` custom axioms, `0` `[Field]` binders, `0` `field_simp`, `0` `ℝ`/`ℂ` imports, `0` `Matrix`, `0` `ModuleCat`, `0` `classical`): (1) proves `exterior_qdim_one_polynomial_factorization`, `exterior_qdim_one_forces_qdim_two_ordered`, and `axiom5a_exterior_unit_pins_convention_D_and_h3_weights`, discharging `dim_q V = [2]_q`, `z · [2]_q = q^2`, and `y_{(1^3)} = 0` in `BraidKnotOctonion/FibreDimensionForcesTL.lean` unconditionally from Axiom 5a (`dim_q Λ^2 V = 1`) with zero classical fibre-rank or N46 hypothesis; (2) proves `six_mul_coendRank_eq_cubic_of_two`, `four_pow_le_coendRank_of_three_le`, `polyBounded_coendRank_iff_eq_two`, and `aether_coend_growth_discharges_rank_two`, equating polynomial growth of the truncated matrix-coefficient aether coend `C_{a,≤J}` to Named Choice N46 and `n = 2` (`GKdim τ(A) = 3`); and (3) proves `u1_class_unit_vs_backup_e0_cleared`, `u1_strictly_exceeds_backup_e0_and_tower_pos`, and `proton_scales_incompatible_pole_order_with_e0`.",
    },
  ],
});
