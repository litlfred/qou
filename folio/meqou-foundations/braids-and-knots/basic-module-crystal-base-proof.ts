import { proof } from "../../schema/builders";

export default proof({
  label: "prf:basic-module-crystal-base",
  of: "prop:basic-module-crystal-base",
  title: "Proof that the restricted partitions are the crystal base of the basic module",
  uses: ["prop:basic-module-crystal-base", "prop:restricted-partitions-crystal"],
});
