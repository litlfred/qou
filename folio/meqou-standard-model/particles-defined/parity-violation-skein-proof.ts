import { proof } from "../../schema/builders";

export default proof({
  label: "prf:parity-violation-skein",
  title: "Proof of Parity non-conservation from the Skein relation at $q \\neq 1$",
  uses: ["prop:parity-violation-skein", "def:beta-decay-skein"],
});
