import { proof } from "../../schema/builders";

export default proof({
  label: "prf:crystal-reduction-readings",
  of: "prop:crystal-reduction-readings",
  title: "Proof of the two readings of reduction steps on the crystal",
  uses: ["prop:crystal-reduction-readings", "meqou-foundations:prop:hecke-simple-modules-restricted"],
});
