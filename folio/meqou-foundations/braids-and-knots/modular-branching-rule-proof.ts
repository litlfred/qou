import { proof } from "../../schema/builders";

export default proof({
  label: "prf:modular-branching-rule",
  of: "prop:modular-branching-rule",
  title: "Proof of the modular branching rule for the simple Hecke modules",
  uses: ["prop:modular-branching-rule", "prop:hecke-simple-modules-restricted", "prop:restricted-partitions-crystal", "prop:murphy-basis"],
});
