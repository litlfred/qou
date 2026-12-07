import { proof } from "../../schema/builders";

export default proof({
  label: "prf:b1-soft-sharpness-theorem",
  title: "Proof of non-vanishing of the depth-2 Borel regulator for non-real shape parameters",
  uses: ["prop:b1-soft-sharpness-theorem", "prop:depth-2-identification-bloch-suslin", "prop:borel-partial-resolution"],
  cites: ["borel1974", "borel1986", "suslin1991", "bloch2000", "milnor1982"],
});
