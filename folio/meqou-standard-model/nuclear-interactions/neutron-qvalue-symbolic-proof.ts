import { proof } from "../../schema/builders";

export default proof({
  label: "prf:neutron-qvalue-symbolic",
  title: "Proof of the symbolic Q-value of free neutron decay",
  uses: ["prop:neutron-qvalue-symbolic", "def:typed-crossing-operator", "def:borromean-quark", "meqou-foundations:thm:jones-markov-trace", "rem:energy-scale-planck"],
});
