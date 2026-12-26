import { proof } from "../../schema/builders";

export default proof({
  label: "prf:sign-trivial-functional-exponent-sum",
  of: "prop:sign-trivial-functional-exponent-sum",
  title: "Proof of the trivial-minus-sign functional on the three-strand Hecke algebra depends on a braid word only through its exponent sum",
  lean: { ref: "qou:QOU.AlphaEM.TauExp.tau_bar" },
  uses: ["prop:sign-trivial-functional-exponent-sum"],
});
