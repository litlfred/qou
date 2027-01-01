import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:unit-tangent-lift-blind-to-levi-sign",
  renamedFrom: ["prop:braid-chirality-blind-to-hypercharge-sign"],
  title: "Unit-tangent lifts preserve orientation and cannot distinguish a Levi grading from its negative",
  lean: {
    ref: "qou:QOU.StandardModel.BraidChiralityBlind.no_equivariant_hypercharge_from_lift",
  },
  uses: [],
  tags: ["brings-surface", "levi-grading", "orientation", "unit-tangent-bundle"],
  authorNotes: [
    { kind: "status", date: "2026-11-28", body: "Sorry-free (`BraidChiralityBlindToHyperchargeSign.lean`). Excludes the UT(Sigma_4) crossing-sign route (geodesic alpha, q0 > 1; `BringUTContactChirality.lean`) as a source of the Levi-grading sign. A source seeing the base orientation directly is not excluded." },
    { kind: "note", date: "2026-12-15", body: "The lift sign is proved from the area form: fibre_factor (A J = eps . J A), fibre_factor_unique, lift_orientation_sign_of_area, no_equivariant_hypercharge_from_lift." },
  ],
});
