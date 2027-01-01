import { proof } from "../../schema/builders";

export default proof({
  label: "prf:aether-coend-growth-and-tl-trace",
  of: "thm:aether-coend-growth-and-tl-trace",
  title:
    "Laurent factorization of $[N]_q [N - 1]_q - [2]_q$, inductive Peter--Weyl sum of squares, and cleared $(q - 1)$ pole-order comparison",
  uses: ["thm:aether-coend-growth-and-tl-trace"],
  lean: {
    ref: "qou:QOU.BraidsAndKnots.FibreRankTwoAndE0Closure.fibre_rank_two_and_e0_closure_package",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Machine-checked item-by-item at Stage T2 in `QOU/BraidsAndKnots/FibreRankTwoAndE0Closure.lean` (`0` `sorry`, `0` `[Field]`, `0` `field_simp`, `0` `Matrix`, `0` `ModuleCat`, `0` `classical`, standard axioms only): Item 1 via `exterior_qdim_one_polynomial_factorization`, `ordered_q_unit_bounds`, `exterior_qdim_one_forces_qdim_two_ordered`, and `axiom5a_exterior_unit_pins_convention_D_and_h3_weights`; Item 2 via `six_mul_coendRank_eq_cubic_of_two`, `coendRank_le_cube_of_two`, `rank_le_coendRank`, `polyBounded_coendRank_iff_eq_two`, and `aether_coend_growth_discharges_rank_two`; Item 3 via `u1_strictly_exceeds_backup_e0_and_tower_pos` and `proton_scales_incompatible_pole_order_with_e0`.",
    },
  ],
});
