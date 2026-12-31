import { proposition } from "../../schema/builders";

/**
 * Lifts of base isometries to UT(Sigma_4) preserve orientation, so braid crossing signs
 * cannot see Bring's orientation, and hence cannot fix the hypercharge sign.
 */
export default proposition({
  label: "prop:braid-chirality-blind-to-hypercharge-sign",
  title: "Braid chirality on the unit tangent bundle cannot fix the hypercharge sign",
  uses: ["meqou-foundations:prop:unit-tangent-lift-blind-to-levi-sign", "prop:hypercharge-sign-is-bring-orientation"],
  lean: {
    ref: "qou:QOU.StandardModel.BraidChiralityBlind.no_equivariant_hypercharge_from_lift",
  },
  tags: ["appendix", "standard-model", "brings-surface"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-11-28",
      body:
        "Sorry-free (`BraidChiralityBlindToHyperchargeSign.lean`). Excludes the UT(Sigma_4) " +
        "crossing-sign route (geodesic alpha, q0 > 1; `BringUTContactChirality.lean`) as a " +
        "source of the hypercharge sign. A source seeing the base orientation directly is " +
        "not excluded. Bean qou-h0zz.",
    },
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "Statement scoped to the Lean: the lift orientation sign eps*eps is the definition liftSign in BraidChiralityBlindToHyperchargeSign.lean, not a proved Jacobian, so the statement now takes it as an explicit modelling input and the Jacobian computation sits in a labelled 'The input' remark. Proving the lift's derivative would remove the input. Review sm1 (vacuous).",
    },
    {
      kind: "note",
      date: "2026-12-15",
      body:
        "The lift sign is now a theorem, not a modelling input: fibre_factor (an isometry scaling the area form J by eps gives A J = eps . J A), fibre_factor_unique, lift_orientation_sign_of_area; the statement drops its input and the Lean ref moves to no_equivariant_hypercharge_from_lift. Bean qou-7t4v.",
    },
  ],
});
