import { proof } from "../../schema/builders";

export default proof({
  label: "prf:half-twist-dihedral-framing-and-pion-sphere-ladder",
  of: "thm:half-twist-dihedral-framing-and-pion-sphere-ladder",
  title:
    "Half-twist ribbon exponent cancellation, five-class boundary telescoping, three-scale Fermi cube elimination, and Kramers parity polynomial expansion",
  uses: [
    "thm:half-twist-dihedral-framing-and-pion-sphere-ladder",
    "conj:pauli-ladder-fermi-spacing",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.HalfTwistDihedralFramingAndPionSphereLadder.halfTwist_dihedral_framing_and_pionSphere_ladder_package",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body: "Machine-checked item-by-item in `QOU/Nuclear/HalfTwistDihedralFramingAndPionSphereLadder.lean` (`0` `sorry`, `0` `[Field]` binders, `0` `classical`, `0` array-operator imports, Stage `T2`, standard axioms `[propext, Classical.choice, Quot.sound]` only): Item 1 via `tfcg_cleared_two_q`, `tfcg_cleared_poly_denom`, `tfcg_five_dihedral_classes_explicit`, and `tfcg_classical_limit_at_q_half_one`; Item 2 via `tfcg_five_class_boundary_excess`; Item 3 via `k2_k1_fccGrid_three_scale_unification`; Item 4 via `pauliLadder_parity_excess_identities`, `k2_fermiSpacing_even_even_identity`, and `octahedralCell_cancels_in_isobaric_qbeta`.",
    },
  ],
});
