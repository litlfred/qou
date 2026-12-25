import { proof } from "../../schema/builders";

export default proof({
  label: "prf:knot-holonomy-self-dual-routes",
  of: "prop:knot-holonomy-self-dual-routes",
  title: "Proof that self-dual knot holonomies fail the gate",
  uses: ["prop:knot-holonomy-self-dual-routes"],
  lean: { ref: "qou:QOU.Eightfold.AmphichiralHolonomyIsSelfDual.amphichiral_holonomy_not_flavour_triple" },
});
