import { proof } from "../../schema/builders";

export default proof({
  label: "prf:nearest-neighbor-complex-cayley-su3",
  of: "thm:nearest-neighbor-complex-cayley-su3",
  title:
    "Cofactor expansion over $R[i]$, adjugate-cleared skew-Cayley polynomial multiplication, determinant multiplicativity, and off-diagonal phase factorization",
  uses: [
    "thm:nearest-neighbor-complex-cayley-su3",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.StrongCPNearestNeighborSU3.strong_cp_nearest_neighbor_su3_package",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Machine-checked item-by-item at Stage T2 in `QOU/StandardModel/StrongCPNearestNeighborSU3.lean` (`0` `sorry`, `0` `[Field]` binders, `0` `field_simp`, `0` `Matrix`, `0` `ModuleCat`, `0` `classical`, standard axioms `[propext, Classical.choice, Quot.sound]`, `outside boundary: 0`): Item 1 via `det3_one_plus_skewGen3_general` and `nearest_neighbor_cayley_det_real_and_equal`; Item 2 via `nearest_neighbor_cayley_su3_unitarity_and_unit_det`; Item 3 via `Mat3G.det3_mul`, `Mat3G.det3_conjTranspose`, `biunitary_quark_mass_det_exact`, and `biunitary_quark_mass_det_real_positive`; Item 4 via `ckmCleared3_det_real_cube` and `ckm_cp_nonzero_coexists_with_zero_strong_cp`.",
    },
  ],
});
