import { proof } from "../../schema/builders";

export default proof({
  label: "prf:straight-contacts-force-fcc",
  of: "prop:straight-contacts-force-fcc",
  title: "Proof: Contacts that run straight on put a packing on the FCC lattice",
  uses: ["prop:straight-contacts-force-fcc"],
});
