import { proof } from "../../schema/builders";

export default proof({
  label: "prf:borromean-point-reflection-fcc",
  of: "prop:borromean-point-reflection-fcc",
  title: "Proof: The point reflection of the Borromean rings puts nucleon contacts on the FCC lattice",
  uses: ["prop:borromean-point-reflection-fcc", "prop:straight-contacts-force-fcc"],
});
