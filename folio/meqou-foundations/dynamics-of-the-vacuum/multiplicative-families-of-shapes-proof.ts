import { proof } from "../../schema/builders";

export default proof({
  label: "prf:multiplicative-families-of-shapes",
  of: "prop:multiplicative-families-of-shapes",
  title: "Proof: The families of shapes that multiply and count the strand once are the symmetric and the exterior one",
  uses: ["prop:multiplicative-families-of-shapes"],
  lean: { ref: "qou:QOU.MTower.StrandColourFamily.colour_family_cases" },
});
