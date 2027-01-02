import { proof } from "../../schema/builders";

export default proof({
  label: "prf:homfly-skein-of-the-annulus",
  of: "prop:homfly-skein-of-the-annulus",
  title: "Proof: The Homfly skein of the annulus is a polynomial algebra",
  uses: ["prop:homfly-skein-of-the-annulus"],
  lean: { ref: "qou:QOU.OrientedSkein.OS.annulus_polynomial_turns" },
});
