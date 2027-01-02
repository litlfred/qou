import { proof } from "../../schema/builders";

export default proof({
  label: "prf:jones-polynomial-of-a-knot-near-one",
  of: "prop:jones-polynomial-of-a-knot-near-one",
  title: "Proof: The Jones polynomial of a knot is one modulo $(1-t)(1-t^3)$",
  uses: ["prop:jones-polynomial-of-a-knot-near-one", "rem:jones-invariant-base-change"],
  lean: { ref: "qou:QOU.LinkCarrier.existsUnique_jonesW" },
});
