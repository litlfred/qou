import { proof } from "../../schema/builders";

export default proof({
  label: "prf:meridian-holonomy-boost",
  of: "prop:meridian-holonomy-boost",
  title: "Proof of the boost identity and the rapidity addition laws",
  uses: ["prop:meridian-holonomy-boost"],
  lean: { ref: "qou:QOU.Knot.CuspShapeBarParity.holonomy_hyperbola" },
});
